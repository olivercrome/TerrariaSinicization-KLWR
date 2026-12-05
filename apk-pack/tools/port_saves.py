# -*- coding: utf-8 -*-
r"""把存档功能移植到「当前版本原版」的 UnityPlayerActivity 上。

改动要点（2026-12 版）：
  - 存档注入改为「目录存在就跳过」，玩家/世界同一规则
  - 删掉 shouldCopyAssets / updateLastUpdateTime（不再比安装时间戳、不再写 SharedPreferences）
  - 仍保留：预置存档复制、存档「打开方式」导入

用法：python port_saves.py
输入：apk-pack\work\_pristine1621\smali\com\unity3d\player\UnityPlayerActivity.smali（当前版本原版解包）
输出：smali-patch-1621\...（存档）与 smali-patch-1621-slogan\...（存档 + 标语）
"""
import io, os

ROOT = r"D:\GitHub\TerrariaSinicization-KLWR\apk-pack"
PRISTINE = os.path.join(ROOT, r"work\_pristine1621\smali\com\unity3d\player\UnityPlayerActivity.smali")
OLD = os.path.join(ROOT, r"_deprecated\smali-patch-slogan\smali\com\unity3d\player\UnityPlayerActivity.smali")

# 从旧壳里沿用（逻辑不变）
METHODS = ["copyAsset", "copyAssetDir", "copyPlayerFiles", "copyWorldFiles",
           "generateUniqueFileName", "handleImportIntent", "importPlayerFile", "importWorldFile"]

DEPLOY = """\
.method private deployInitialSaves()V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->copyPlayerFiles()V

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->copyWorldFiles()V

    return-void
.end method"""

COPY_WORLD = """\
.method private copyWorldFiles()V
    .locals 5

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Android/data/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Worlds"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v4, "Worlds"

    invoke-direct {p0, v4, v3}, Lcom/unity3d/player/UnityPlayerActivity;->copyAssetDir(Ljava/lang/String;Ljava/io/File;)V

    :cond_0
    return-void
.end method"""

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


def find_method_span(lines, prefix):
    start = None
    for i, ln in enumerate(lines):
        if ln.startswith(prefix):
            start = i
            break
    if start is None:
        raise SystemExit("找不到方法: " + prefix)
    end = start
    for i in range(start, len(lines)):
        if lines[i].strip() == ".end method":
            end = i
            break
    return start, end


def insert_before_return(lines, start, end, block):
    idx = None
    for i in range(end, start, -1):
        if lines[i].strip() == "return-void":
            idx = i
            break
    if idx is None:
        raise SystemExit("方法里没有 return-void")
    return lines[:idx] + block + [""] + lines[idx:]


def build(with_slogan):
    lines = io.open(PRISTINE, encoding="utf-8", newline="").read().split("\n")
    methods = extract_methods(OLD)

    # 1) 插入存档方法（构造函数之前），并用新逻辑覆盖两个方法
    ctor = next(i for i, ln in enumerate(lines) if ln.startswith(".method public constructor <init>()V"))
    block = []
    for name in METHODS:
        block += methods[name] + [""]
    block += DEPLOY.split("\n") + [""]
    lines = lines[:ctor] + block + lines[ctor:]

    # 2) 世界存档也改成「存在则跳过」
    s, e = find_method_span(lines, ".method private copyWorldFiles()V")
    lines = lines[:s] + COPY_WORLD.split("\n") + lines[e + 1:]

    # 3) onCreate 挂载：部署存档 + 处理打开意图
    s, e = find_method_span(lines, ".method protected onCreate(Landroid/os/Bundle;)V")
    lines = insert_before_return(lines, s, e, [
        "    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->deployInitialSaves()V",
        "",
        "    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;",
        "",
        "    move-result-object v0",
        "",
        "    invoke-direct {p0, v0}, Lcom/unity3d/player/UnityPlayerActivity;->handleImportIntent(Landroid/content/Intent;)V",
    ])

    # 4) onNewIntent 挂载
    s, e = find_method_span(lines, ".method protected onNewIntent(Landroid/content/Intent;)V")
    lines = insert_before_return(lines, s, e, [
        "    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->handleImportIntent(Landroid/content/Intent;)V",
    ])

    # 5) 可选标语
    if with_slogan:
        fi = next(i for i, ln in enumerate(lines) if ln.startswith(".field public mUnityPlayer:"))
        lines = lines[:fi + 1] + [".field private sloganShown:Z", ""] + lines[fi + 1:]
        lines = lines + ["", SLOGAN_METHOD]
        s, e = find_method_span(lines, ".method protected onResume()V")
        lines = insert_before_return(lines, s, e, [
            "    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->showSlogan()V",
        ])

    return "\n".join(lines)


def main():
    # MT 文件注入器类：必须随补丁一起拷进去，否则清单声明了 provider 却找不到类（启动即崩）
    mt_src = os.path.join(ROOT, r"smali-patch-mt\smali_classes2")
    for with_slogan, sub in ((False, "smali-patch-1621"), (True, "smali-patch-1621-slogan")):
        text = build(with_slogan)
        out = os.path.join(ROOT, sub, "smali", "com", "unity3d", "player", "UnityPlayerActivity.smali")
        os.makedirs(os.path.dirname(out), exist_ok=True)
        io.open(out, "w", encoding="utf-8", newline="\n").write(text)

        if os.path.isdir(mt_src):
            mt_dst = os.path.join(ROOT, sub, "smali_classes2")
            for dirpath, _, files in os.walk(mt_src):
                rel = os.path.relpath(dirpath, mt_src)
                target = os.path.join(mt_dst, rel) if rel != "." else mt_dst
                os.makedirs(target, exist_ok=True)
                for fn in files:
                    if fn.endswith(".smali"):
                        with io.open(os.path.join(dirpath, fn), encoding="utf-8") as fh:
                            content = fh.read()
                        io.open(os.path.join(target, fn), "w", encoding="utf-8", newline="\n").write(content)

        print(sub, "->", len(text.split("\n")), "行")


if __name__ == "__main__":
    main()
