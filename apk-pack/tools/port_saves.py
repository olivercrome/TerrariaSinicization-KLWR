# -*- coding: utf-8 -*-
"""把旧壳 UnityPlayerActivity 里的存档功能方法移植到 1.4.6 原版类上。

用法: python port_saves.py <工具根目录>
产出两个补丁文件：
  smali-patch-146-std/smali/com/unity3d/player/UnityPlayerActivity.smali       （仅存档功能）
  smali-patch-146-slogan/smali/com/unity3d/player/UnityPlayerActivity.smali    （存档 + 标语）
"""
import io, os, sys

ROOT = r"D:\GitHub\TerrariaSinicization-KLWR\apk-pack"
PRISTINE = os.path.join(ROOT, r"work\_pristine146\smali\com\unity3d\player\UnityPlayerActivity.smali")
OLD = os.path.join(ROOT, r"_deprecated\smali-patch-slogan\smali\com\unity3d\player\UnityPlayerActivity.smali")
CLS = "Lcom/unity3d/player/UnityPlayerActivity;"

METHODS = ["copyAsset", "copyAssetDir", "copyPlayerFiles", "copyWorldFiles",
           "deployInitialSaves", "generateUniqueFileName", "handleImportIntent",
           "importPlayerFile", "importWorldFile", "shouldCopyAssets", "updateLastUpdateTime"]

SLOGAN_METHOD = """\
.method private showSlogan()V
    .locals 3

    iget-boolean v2, p0, Lcom/unity3d/player/UnityPlayerActivity;->sloganShown:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/unity3d/player/UnityPlayerActivity;->sloganShown:Z

    const-string v0, "\\u5192\\u9669\\u8005\\uff0c\\u5f00\\u542f\\u4f60\\u7684\\u6cf0\\u62c9\\u5f81\\u9014\\u5427\\uff01"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method"""


def extract_methods(path):
    lines = io.open(path, encoding="utf-8", newline="").read().split("\n")
    out = {}
    for name in METHODS:
        start = None
        for i, ln in enumerate(lines):
            if ln.startswith(".method private %s(" % name):
                start = i
                break
        if start is None:
            raise SystemExit("找不到方法: " + name)
        end = start
        for i in range(start, len(lines)):
            if lines[i].strip() == ".end method":
                end = i
                break
        out[name] = lines[start:end + 1]
    return out


def find_method_span(lines, signature_prefix):
    start = None
    for i, ln in enumerate(lines):
        if ln.startswith(signature_prefix):
            start = i
            break
    if start is None:
        raise SystemExit("找不到方法: " + signature_prefix)
    end = start
    for i in range(start, len(lines)):
        if lines[i].strip() == ".end method":
            end = i
            break
    return start, end


def insert_before_return(lines, start, end, block):
    """在方法体最后一个 return-void 之前插入 block。"""
    idx = None
    for i in range(end, start, -1):
        if lines[i].strip() == "return-void":
            idx = i
            break
    if idx is None:
        raise SystemExit("方法里没有 return-void")
    new = []
    for b in block:
        new.append(b)
    return lines[:idx] + new + [""] + lines[idx:]


def build(with_slogan):
    lines = io.open(PRISTINE, encoding="utf-8", newline="").read().split("\n")
    methods = extract_methods(OLD)

    # 1) 插入 11 个存档方法（放在构造函数之前）
    ctor = None
    for i, ln in enumerate(lines):
        if ln.startswith(".method public constructor <init>()V"):
            ctor = i
            break
    block = []
    for name in METHODS:
        block += methods[name] + [""]
    lines = lines[:ctor] + block + lines[ctor:]

    # 2) onCreate 末尾挂载：部署预置存档 + 处理打开意图
    s, e = find_method_span(lines, ".method protected onCreate(Landroid/os/Bundle;)V")
    hook = [
        "    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->deployInitialSaves()V",
        "",
        "    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;",
        "",
        "    move-result-object v0",
        "",
        "    invoke-direct {p0, v0}, Lcom/unity3d/player/UnityPlayerActivity;->handleImportIntent(Landroid/content/Intent;)V",
    ]
    lines = insert_before_return(lines, s, e, hook)

    # 3) onNewIntent 末尾挂载：处理打开意图
    s, e = find_method_span(lines, ".method protected onNewIntent(Landroid/content/Intent;)V")
    hook = [
        "    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->handleImportIntent(Landroid/content/Intent;)V",
    ]
    lines = insert_before_return(lines, s, e, hook)

    # 4) 可选：标语
    if with_slogan:
        fi = None
        for i, ln in enumerate(lines):
            if ln.startswith(".field public mUnityPlayer:"):
                fi = i
                break
        lines = lines[:fi + 1] + [".field private sloganShown:Z", ""] + lines[fi + 1:]
        # 追加 showSlogan 方法
        lines = lines + ["", SLOGAN_METHOD]
        s, e = find_method_span(lines, ".method protected onResume()V")
        lines = insert_before_return(lines, s, e, [
            "    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->showSlogan()V",
        ])

    return "\n".join(lines)


def main():
    for with_slogan, sub in ((False, "smali-patch-146-std"), (True, "smali-patch-146-slogan")):
        text = build(with_slogan)
        out = os.path.join(ROOT, sub, "smali", "com", "unity3d", "player", "UnityPlayerActivity.smali")
        os.makedirs(os.path.dirname(out), exist_ok=True)
        io.open(out, "w", encoding="utf-8", newline="\n").write(text)
        print(sub, "->", len(text.split("\n")), "行")


if __name__ == "__main__":
    main()
