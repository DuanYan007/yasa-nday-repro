#!/usr/bin/env python3
"""Print a compact, screenshot-friendly evidence block for one YASA run.

Usage: python3 -I scripts/show_evidence.py <run_dir> <sink_file_suffix> <sink_line> [entry_function] [--sarif-only]
Shows: target commit, exact command, scan overview, and the SARIF result whose sink is at
<file ending with suffix>:<line> (optionally restricted to one entrypoint function).
--sarif-only skips the header/command/overview block.
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main() -> None:
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    run = Path(sys.argv[1])
    args = [a for a in sys.argv[2:] if a != "--sarif-only"]
    sarif_only = "--sarif-only" in sys.argv
    suffix, line = args[0], int(args[1])
    want_entry = args[2] if len(args) > 2 else None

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
        print(f"     --ruleConfigFile resource/example-rule-config/{Path(meta['rule']).name} \\")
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
        steps = x["codeFlows"][0]["threadFlows"][0]["locations"]
        matches.append((len(steps), uri, region, si, ep, steps))
    if matches:
        _, uri, region, si, ep, steps = min(matches, key=lambda m: m[0])   # shortest flow reads best
        print(f"SARIF result  {rel(uri)}:{region['startLine']}:{region['startColumn']}")
        print(f"  sink      : {si.get('sinkRule')}  ->  {', '.join(si.get('sinkAttribute') or [])}")
        print(f"  snippet   : {(region.get('snippet') or {}).get('text', '')}")
        print(f"  entrypoint: {ep.get('functionName')}  ({ep.get('attribute')})")
        for st in steps:
            ph = st["location"]["physicalLocation"]
            r = ph.get("region", {})
            print(f"    {st['location']['message']['text']:7s} {rel(ph['artifactLocation']['uri'])}:{r.get('startLine')}:{r.get('startColumn')}")
    else:
        print("  (no SARIF result at the given location)")
    print("=" * 78)


if __name__ == "__main__":
    main()
