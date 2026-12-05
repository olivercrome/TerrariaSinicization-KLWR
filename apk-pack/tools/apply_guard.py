# -*- coding: utf-8 -*-
"""落库守卫：按 Y 标记改文本时，先比对「基线快照」，把中途被改过的 key 标出来。

用法：
  python apply_guard.py --plan plan.json          # plan: {"ItemTooltip.Xxx": "新文本", ...}
  python apply_guard.py --list-protected          # 只列中途改动过的 key
"""
import io
import json
import os
import re
import sys

K = r"D:\GitHub\TerrariaSinicization-KLWR"
SNAP = r"D:\GitHub\备份与资料\文档\审查数据\基线-20261205-1618"
LOC = os.path.join(K, "Localization")


def parse(t):
    t = t.lstrip("\ufeff")
    try:
        return json.loads(t)
    except Exception:
        return json.loads(re.sub(r",(\s*[}\]])", r"\1", t))


def flat(o, pre=""):
    if isinstance(o, dict):
        for k, v in o.items():
            kk = (pre + "." + k) if pre else k
            if isinstance(v, dict):
                yield from flat(v, kk)
            else:
                yield kk, v


def load(d):
    out = {}
    for f in sorted(os.listdir(d)):
        if f.endswith(".json"):
            for k, v in flat(parse(io.open(os.path.join(d, f), encoding="utf-8").read())):
                out[k] = v
    return out


base = load(SNAP)
cur = load(LOC)
protected = sorted(k for k in cur if base.get(k) != cur[k])

# 本轮审核期间（基线之前）已经改过的 key，也一并保护
round_file = os.path.join(SNAP, "_本轮已改key.json")
round_keys = set()
if os.path.exists(round_file):
    r = json.load(io.open(round_file, encoding="utf-8"))
    round_keys = set(r.get("real", []))

if "--list-protected" in sys.argv:
    print("自基线以来被改动过的 key：%d 个" % len(protected))
    for k in protected:
        print("  " + k)
    print("\n本轮审核期间已改过（需确认才动）的 key：%d 个" % len(round_keys))
    for k in sorted(round_keys):
        print("  " + k)
    sys.exit(0)

plan_path = None
if "--plan" in sys.argv:
    plan_path = sys.argv[sys.argv.index("--plan") + 1]

if not plan_path:
    print("用法: --list-protected 或 --plan <json>")
    sys.exit(1)

plan = json.load(io.open(plan_path, encoding="utf-8"))
blocked, ready = [], []
for key, newv in plan.items():
    if key not in cur:
        blocked.append((key, "库里没有这个 key"))
        continue
    if key in protected:
        blocked.append((key, "基线之后被改过（基线=%r 现在=%r）" % (str(base.get(key))[:40], str(cur[key])[:40])))
        continue
    if key in round_keys:
        blocked.append((key, "本轮审核期间已改过，需你确认"))
        continue
    if cur[key] == newv:
        ready.append((key, "已一致，跳过"))
        continue
    ready.append((key, "待改"))

print("可以改：%d 个" % sum(1 for _, s in ready if s == "待改"))
for k, s in ready:
    print("  %-46s %s" % (k, s))
print("\n需要你确认：%d 个" % len(blocked))
for k, s in blocked:
    print("  %-46s %s" % (k, s))
