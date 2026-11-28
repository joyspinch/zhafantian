#!/usr/bin/env python3
"""把代码里的 键→中文 同步进 lang/zh-Hans.json（源语言底本）。
   1. 静态调用：common/platform/tools/loc.py extract --write-pack（含本作的 Lx.D / Lx.F）
   2. 动态键（数据表）：编译运行 tests/langdump.zan，合并它输出的 JSON
用法：python3 -I tools/lang-sync.py      （在 zhafantian/ 下运行）"""
import json, os, subprocess, sys
here = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(here)
common = os.environ.get("COMMON", "../common")
zan = os.environ.get("ZAN_HOME", os.path.expanduser("~/Desktop/zan-lang"))
calls = "Loc.TOr,Loc.FOr,Loc.T,Loc.F,Tr.T,Tr.F,Lx.D,Lx.F,Lx.Fn5"
r = subprocess.run([sys.executable, "-I", f"{common}/platform/tools/loc.py", "extract", "src", "--calls", calls,
                    "--pack", "lang/zh-Hans.json", "--write-pack", "--out", "build/loc-candidates.tsv"])
if r.returncode != 0:
    sys.exit(r.returncode)
subprocess.run([f"{zan}/build/zanc", "tests/langdump.zan", "src/game", f"{common}/platform/src", "--auto-stdlib",
                "--package-project", zan, "-o", "build/langdump"], check=True, capture_output=True)
dyn = json.loads(subprocess.run(["build/langdump"], check=True, capture_output=True, text=True).stdout)
pack = json.load(open("lang/zh-Hans.json", encoding="utf-8-sig"))
added = 0
for k, v in dyn.items():
    if k in pack and pack[k] != v:
        print(f"conflict {k}: {pack[k]!r} vs {v!r}"); sys.exit(1)
    if k not in pack:
        pack[k] = v; added += 1
json.dump(pack, open("lang/zh-Hans.json", "w", encoding="utf-8"), ensure_ascii=False, indent=2, sort_keys=True)
open("lang/zh-Hans.json", "a").write("\n")
print(f"dynamic keys: {len(dyn)} (+{added} new); zh-Hans total {len(pack)}")
