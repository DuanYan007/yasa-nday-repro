#!/usr/bin/env python3
"""Print a compact, screenshot-friendly evidence block for one YASA run.

Usage: python3 -I scripts/show_evidence.py <run_dir> <sink_file_suffix> <sink_line> [entry_function]
                                         [--via <file_suffix>:<line>] [--sarif-only]
Shows: target commit, exact command, scan overview, and the SARIF result whose sink is at
<file ending with suffix>:<line> (optionally restricted to one entrypoint function).
--via <file>:<line>  only results whose flow has a step at that location (e.g. helper.py:1001),
                     and prints "(via ...)" after the entrypoint line.
--sarif-only skips the header/command/overview block.
--http  only results whose entrypoint attribute is HTTP (Python Flask handlers are reported twice,
        once as the collected HTTP route and once as a no-caller `fullCallGraphMade` entry; the
        shortest flow is usually the latter, so --http pins the route-collected one).
--attr <name>  like --http for any other entrypoint attribute (e.g. MCPTool).
Flows longer than LONG_FLOW steps are condensed: the first HEAD steps, every step where the flow
enters a new file and the call site just before it, the steps around --via, and the last TAIL steps
are printed; each omitted run is marked with its size and line range. The full flow is in the SARIF.
"""
import json
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# SHOW_EVIDENCE_LONG_FLOW lowers the threshold for screenshots whose flow would not fit the window.
LONG_FLOW, HEAD, TAIL = int(os.environ.get("SHOW_EVIDENCE_LONG_FLOW", "28")), 6, 6


def main() -> None:
    argv = sys.argv[1:]
    if len(argv) < 3:
        sys.exit(__doc__)
    sarif_only = "--sarif-only" in argv
    argv = [a for a in argv if a != "--sarif-only"]
    http_only = "--http" in argv
    argv = [a for a in argv if a != "--http"]
    via = None
    if "--via" in argv:
        i = argv.index("--via")
        via = argv[i + 1]
        del argv[i:i + 2]
    attr = None
    if "--attr" in argv:
        # --attr <name>: only results whose entrypoint attribute is <name> (e.g. MCPTool, the same
        # shortcut as --http for entries that are not HTTP routes).
        i = argv.index("--attr")
        attr = argv[i + 1]
        del argv[i:i + 2]
    run = Path(argv[0])
    suffix, line = argv[1], int(argv[2])
    want_entry = argv[3] if len(argv) > 3 else None
    via_file, via_line = None, None
    if via:
        via_file, _, via_line = via.rpartition(":")
        via_line = int(via_line) if via_line else None

    meta = dict(l.split("=", 1) for l in (run / "meta.txt").read_text().splitlines() if "=" in l)
    if not sarif_only:
        subdir = meta.get("subdir", ".")
        scan = meta["url"].replace("https://github.com/", "") + "@" + meta["ref"][:12]
        print("=" * 78)
        print(f"YASA-Engine v0.3.3  |  target {scan}  |  path {subdir}")
        print("-" * 78)
        print(f"$ git clone {meta['url']} && git checkout {meta['ref']}")
        print("$ node -r tsx/cjs src/main.ts \\")
        print(f"     --language {meta['language']} \\")
        print(f"     --sourcePath <{meta['id']}>/{subdir} \\")
        print(f"     --checkerPackIds {meta['pack']} \\")
        # Paths are shown relative to the engine directory (where the command runs).
        rule = meta["rule"]
        if "/example-rule-config/" in rule:
            shown = f"resource/example-rule-config/{Path(rule).name}"
        else:
            shown = "../" + Path(rule).relative_to(ROOT).as_posix()
        print(f"     --ruleConfigFile {shown} \\")
        mode = meta.get("entrypointMode", "BOTH")
        if mode != "BOTH":
            print(f"     --entrypointMode {mode} \\")
        print("     --report ./report --workerCount 8")
        print("-" * 78)
        for l in (run / "yasa.log").read_text(errors="replace").splitlines():
            if l.startswith(("Language", "Files analyzed", "Lines of code", "Total time", "Valid entrypoints", "Findings")):
                print(l)
        print("-" * 78)

    sarif = json.load(open(run / "report" / "report.sarif", encoding="utf-8"))
    rel = lambda u: "/".join(u.replace("file:///", "").split("/")[-3:])
    matches = []
    for x in sarif["runs"][0]["results"]:
        phys = x["locations"][0]["physicalLocation"]
        uri, region = phys["artifactLocation"]["uri"], phys["region"]
        if not uri.endswith(suffix) or region.get("startLine") != line:
            continue
        ep, si = x.get("entrypoint") or {}, x.get("sinkInfo") or {}
        if want_entry and ep.get("functionName") != want_entry:
            continue
        if http_only and ep.get("attribute") != "HTTP":
            continue
        if attr and ep.get("attribute") != attr:
            continue
        steps = x["codeFlows"][0]["threadFlows"][0]["locations"]
        if via:
            at = [i for i, st in enumerate(steps)
                  if st["location"]["physicalLocation"]["artifactLocation"]["uri"].endswith(via_file)
                  and st["location"]["physicalLocation"]["region"].get("startLine") == via_line]
            if not at:
                continue
            matches.append((len(steps), uri, region, si, ep, steps, at))
        else:
            matches.append((len(steps), uri, region, si, ep, steps, []))
    if matches:
        _, uri, region, si, ep, steps, at = min(matches, key=lambda m: m[0])   # shortest flow reads best
        print(f"SARIF result  {rel(uri)}:{region['startLine']}:{region['startColumn']}")
        print(f"  sink      : {si.get('sinkRule')}  ->  {', '.join(si.get('sinkAttribute') or [])}")
        print(f"  snippet   : {(region.get('snippet') or {}).get('text', '')}")
        note = f"  (via {via})" if via else ""
        print(f"  entrypoint: {ep.get('functionName')}  ({ep.get('attribute')}){note}")
        name = lambda st: Path(st["location"]["physicalLocation"]["artifactLocation"]["uri"]).name
        where = lambda st: st["location"]["physicalLocation"]["region"].get("startLine")
        keep = set(range(len(steps))) if len(steps) <= LONG_FLOW else condensed(steps, name, at)
        i = 0
        while i < len(steps):
            if i in keep:
                st = steps[i]
                ph = st["location"]["physicalLocation"]
                r = ph.get("region", {})
                print(f"    {st['location']['message']['text']:7s} {rel(ph['artifactLocation']['uri'])}:{r.get('startLine')}:{r.get('startColumn')}")
                i += 1
                continue
            j = i
            while j < len(steps) and j not in keep:
                j += 1
            same = len({name(steps[k]) for k in range(i, j)}) == 1
            rng = f"{where(steps[i])}–{where(steps[j - 1])}" if same else "mixed"
            what = name(steps[i]) if same else "several files"
            print(f"            …  ({j - i} steps in {what}: {rng} omitted)")
            i = j
    else:
        print("  (no SARIF result at the given location)")
    print("=" * 78)


def condensed(steps, name, at):
    """Indices to print for a long flow: head, file entries + their call sites, --via neighbourhood, tail."""
    n = len(steps)
    keep = set(range(HEAD)) | set(range(n - TAIL, n))
    for i in range(1, n):
        if name(steps[i]) != name(steps[i - 1]):   # entering a new file, and the call that led there
            keep.update((i, i - 1))
    for i in at:
        keep.update(k for k in (i - 1, i, i + 1) if 0 <= k < n)
    return keep


if __name__ == "__main__":
    main()
