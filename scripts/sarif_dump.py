#!/usr/bin/env python3
"""Flatten a YASA SARIF report into a TSV: file, line, col, flow (line:col -> ...), message.

Usage: python3 -I scripts/sarif_dump.py <report.sarif>
"""
import json
import sys


def region(loc):
    p = loc["location"]["physicalLocation"]
    r = p.get("region", {})
    return f"{p['artifactLocation']['uri']}:{r.get('startLine')}:{r.get('startColumn', '')}"


def main() -> None:
    if len(sys.argv) != 2:
        sys.exit("usage: sarif_dump.py <report.sarif>")
    sarif = json.load(open(sys.argv[1], encoding="utf-8"))
    print("file\tline\tcol\tflow_len\tflow\tmessage")
    seen = set()
    for run in sarif.get("runs", []):
        for res in run.get("results", []):
            phys = res["locations"][0]["physicalLocation"]
            reg = phys.get("region", {})
            uri = phys["artifactLocation"]["uri"]
            flow = [region(s) for cf in res.get("codeFlows", []) for tf in cf.get("threadFlows", []) for s in tf.get("locations", [])]
            line = reg.get("startLine", "")
            # Keep the sink line and the first source-side lines; dedupe identical flows.
            key = (uri, line, tuple(flow[:3]), len(flow))
            if key in seen:
                continue
            seen.add(key)
            msg = (res.get("message") or {}).get("text", "").replace("\t", " ").replace("\n", " ")[:80]
            print(f"{uri}\t{line}\t{reg.get('startColumn', '')}\t{len(flow)}\t{' -> '.join(flow)}\t{msg}")


if __name__ == "__main__":
    main()
