# Terraria 汉化项目

为 Terraria 移动版提供完整的汉化解决方案！只需修改 `Localization` 文件夹中的翻译文件，即可自定义你的汉化效果。

## ✨ 功能特性

- 📝 **自定义汉化** - 只需修改 `Localization` 文件夹中的 JSON 文件，轻松实现个性化翻译
- 🔤 **字体替换** - 支持自定义中文字体，解决字体显示问题
- 🌐 **多语言植入** - 把不同汉化作为**独立语言槽**一起塞进 `data.unity3d`（自制汉化 → 英/简中、害人汉化 → 德语、官方汉化 → 西班牙语），玩家在游戏内语言菜单里即可切换对比
- 🚀 **一键构建** - GitHub Actions 自动生成汉化资源包
- 📦 **资源导出/导入** - 完整的 Unity AssetBundle 处理工具链

## 📦 成品包类型（纯净 / TEF / TEK）

打包脚本 `apk-pack\Pack-APK.ps1` 支持三种形态，**模组壳互相独立，不可同包**：

| 形态 | 开关 | 装什么 | 依赖 |
|---|---|---|---|
| **纯净版** | （不加壳开关） | 汉化 + 我们自己的四个功能 | 无 |
| **TEF 版**（旧启动器） | `-WithTefShell` | 再加 `eternal.future.TEFModLoader` 那 13 个壳类 + 启动器 Activity + `assets/config.json` | 无（壳自带） |
| **TEK 版**（新内核 `tefkernel`） | `-WithTekShell` | 再加 `tefloader.dex`（`classesN.dex`）+ `appComponentFactory` + `TEFManager-Patch` 两条 meta-data + `queries` 里的 `tefkernel.fileprovider` | **必须配合 TEFManager App 安装** |

> ⚠ **TEK 包为什么要配 TEFManager**：内核 `libtefkernel.android.*.so` **不在游戏包里**。
> `tefloader` 启动时通过 `content://eternal.future.tefkernel.fileprovider` 从 TEFManager 取内核、
> 拷到 cache 再 `System.load`。没有 TEFManager 就取不到内核。

四个 APK 层功能（都在 `classes.dex` 的 `UnityPlayerActivity` 里，与模组壳无关）：

1. **装/更新后首启铺预置存档** —— 比对 `PackageInfo.lastUpdateTime`，角色存档仅在 `Players` 目录不存在时铺，世界存档无条件覆盖
2. **存档「打开方式」** —— `.wld` / `.plr` 可选用本应用打开并导入（只这两类，不含通配）
3. **存档注入器** —— MT 文件注入器（`MTDataFilesProvider`，独立 `classes2.dex`）
4. **启动标语** —— 仅带标语的包，`onResume` 弹一次

> 🔗 **模组壳出处**：TEF 与 TEK 均来自开源项目
> [eternalfuture-e38299/TEFModLoader](https://github.com/eternalfuture-e38299/TEFModLoader)（旧，已停更）与
> [eternalfuture-e38299/TEFManager](https://github.com/eternalfuture-e38299/TEFManager)（新，AGPL-3.0）。
> 本仓库 `apk-pack\shell-tef\`、`shell-tek\` 里的壳素材是从上述项目产物中提取/按 `utils/Patcher.kt` 复刻的，
> 仅用于离线出包；接入细节与验证方式见 `备份与资料\文档\安装包功能说明-1.4.6.md` 第九节。

## 🚀 快速开始

### 方法一：使用 GitHub Actions 自动构建（推荐）

1. **Fork 本项目**到你的 GitHub 账号
2. **修改** **`Localization`** **文件夹**中的翻译文件
3. **推送到 GitHub**，Actions 会自动运行
4. **下载成果**：在 Actions 运行完成后，从 "Artifacts" 中下载 `localized-data-unity3d`

## 📂 项目结构

```
UnpackTerrariaTextAsset/
├── UnpackTerrariaTextAsset/       # 主项目 - 资源包处理工具
├── font_work/                      # 字体制作工作区
│   └── XnaFontRebuilder/           # 字体格式转换工具
├── Localization/                    # ⭐ 汉化翻译文件（修改这里！）
│   ├── Base.json
│   ├── Game.json
│   ├── Items.json
│   ├── NPCs.json
│   ├── ...
│   ├── 害人汉化/                     # 第三方汉化 -> 作为【德语 de/de-DE】植入
│   └── 官方汉化/                     # 官方汉化 -> 作为【西班牙语 es/es-ES】植入
├── apk-pack/                        # ⭐ 打包工具链（出 APK：汉化 + 存档功能 + 模组壳）
├── Resources/                       # 原始游戏资源
│   └── data.unity3d
└── .github/workflows/               # GitHub Actions 工作流
    ├── build-biaozhun.yml           # 发布版 -> data_biaozhun.unity3d（push 自动 + 回写官方更新）
    ├── build-zititihuan.yml         # 自用版 -> data_zititihuan.unity3d（push 自动 + 回写官方更新）
    └── build-siyong.yml             # 私用版 -> data_siyong.unity3d（仅手动触发）
```

> **字体配置说明**（`font_work/`）
>
> | 配置 | 用途 | 死亡/鼠标文字字符集 | 包名 | 触发方式 |
> |---|---|---|---|---|
> | `config-BIAOZHUN.json` | 发布版 | 7000 基础字库 + 顺次补足 | `data_biaozhun.unity3d` | push 自动 / 手动 |
> | `config-ZITITIHUAN.json` | 自用版 | 7000 基础字库 + 顺次补足到 13000 | `data_zititihuan.unity3d` | push 自动 / 手动 |
> | `config-SIYONG.json` | 私用版 | 7000 基础字库 + **14000 字字库** | `data_siyong.unity3d` | **仅手动** |
>
> 字表由 `font_work/build_and_update.py` 生成并写入对应的 `*.bmfc` 的 `chars=` 行；
> `FontXnaBuilder.ps1` 打包时会**保留 bmfc 里已有的 `chars=`**（不被二进制字表覆盖），
> 仅按 config 的 `sourceFont` 更新字体 —— 因此**切换字体只需改 config，无需手改 bmfc**。
>
> 两个 push 自动的工作流共用 `concurrency` 组串行执行，避免同时回写 `Localization/` 时冲突。

## 📝 如何自定义汉化

1. **编辑翻译文件**：修改 `Localization` 文件夹中的 JSON 文件
2. **提交更改**：将修改推送到 GitHub
3. **等待构建**：GitHub Actions 会自动处理
4. **下载使用**：从 Actions 下载生成的 `data.unity3d`

## 📥 下载汉化资源

### 通过 GitHub Actions（推荐）

每次推送到仓库后，Actions 会自动运行并生成资源包：

1. 进入仓库的 **Actions** 标签页
2. 选择最新的工作流运行（`Build BIAOZHUN` / `Build ZITITIHUAN` / `Build SIYONG`）
3. 在页面底部的 **Artifacts** 区域找到对应产物：
   - `data-biaozhun-unity3d`（发布版）
   - `data-zititihuan-unity3d`（自用版）
   - `data-siyong-unity3d`（私用版，需手动触发）
4. 点击下载即可获得汉化后的 `data.unity3d`

> 💡 每次构建还会额外生成并上传一个 `original-zh-Hans-json` 压缩包，里面是**解包原始 data.unity3d 得到的官方原始中文 (zh-Hans) 语言文件**（JSON），可随包一起在 Artifacts 下载区拿取。

> 🔁 **官方 zh-Hans 自动更新 Localization / 害人汉化**：每次打包时，`-build` 步骤都会在
> `Localization/*.json` 与 `Localization/害人汉化/*.json` 里，把**原版官方中文(zh-Hans)有、而这里缺失的
> key** 以「只补不删、绝不覆盖已有自制译名」的方式**就地补缺**（补进去的是**官方原文占位**，非自制译名）；
> 随后工作流会把这份更新 `git commit && push` 回当前分支（使用自带 `GITHUB_TOKEN`，官方机制可避免由此再次
> 触发自身循环）。你 `git pull` 拉取后即可看到新增条目，再把官方原文继续制成你自己的译名提交即可。

> 🌐 **多语言槽植入**：`Localization/害人汉化/` 与 `Localization/官方汉化/` 会作为**独立可切换语言**一起写进
> `data.unity3d` —— 前者覆盖**德语 de/de-DE**，后者覆盖**西班牙语 es/es-ES**（内容为「手机版官方中文 + 官方
> Terraria Wiki 语言包修正」，方便玩家与自制汉化对照）。注意 `官方汉化/` **不参与**上面的官方差异自动补缺
> （它本身就是官方中文的镜像），要更新请重跑 `Localization/官方汉化/build_official_locale.py`。
>
>   该脚本把 `output/original-en-US/`（构建时顺带抽出的**原版英文资源**）当作 **key 存在性的权威基准**：
>   游戏按 key 查表，只有 en-US 里真实存在的 key 才会落地。因此官方中文**漏译**的条目（例如
>   `ItemTooltip.OldStyleParkourBook`）也会用 wiki 译文**补上**，而不会因为「官方中文里没有」被静默丢掉；
>   反过来，手机版确实不读的 key 绝不会被塞进语言包。同理，同一 category 分散在不同文件／不同端时
>   （如 `BuffDescription` 在 PC 版属 `Items.json`，手机版属 `Game.json`），脚本会**逐文件按各自 en-US
>   key 集合判定**，各自落地、互不干扰。

<br />

## 📱 修改 Terraria 安装包

按照以下步骤将汉化资源应用到 Terraria 游戏中：

### 步骤 1：准备汉化文件

下载 `localized-data-unity3d.zip` 文件后解压，将文件重命名为 `data.unity3d`

![步骤 1](./Images/Docs_1.png)
![步骤 2](./Images/Docs_2.png)

### 步骤 2：打开安装包

使用 MT 管理器找到你要修改的 Terraria 安装包，打开目录 `/assets/bin/Data/`，你会看到原有的 `data.unity3d`

![步骤 3](./Images/Docs_3.png)

### 步骤 3：替换文件

将下载的 `data.unity3d` 添加并替换掉原本安装包中的 `data.unity3d`

**重要提示**：替换时压缩级别必须选择 **"仅存储"**（不压缩）

![步骤 4](./Images/Docs_4.png)

### 步骤 4：重新签名

最后对修改后的安装包进行重新签名，汉化 Terraria 就完成了！

<br />

## 🤝 参与汉化，提交 PR

欢迎为这个汉化项目做出贡献！如果你想改进翻译或添加新内容，请按照以下步骤提交 Pull Request：

### 步骤 1：Fork 项目

1. 点击本项目右上角的 **Fork** 按钮
2. 将项目 Fork 到你的 GitHub 账号下

### 步骤 2：克隆并修改

```bash
# 克隆你的 Fork 仓库
git clone https://github.com/你的用户名/UnpackTerrariaTextAsset.git

# 进入项目目录
cd UnpackTerrariaTextAsset

# 创建一个新分支（可选但推荐）
git checkout -b improve-translation
```

### 步骤 3：修改翻译文件

编辑 `Localization` 文件夹中的 JSON 文件，改进或添加翻译内容。

### 步骤 4：提交更改

```bash
# 查看修改的文件
git status

# 添加修改的文件
git add Localization/

# 提交更改
git commit -m "改进翻译：简要说明你的修改"

# 推送到你的 Fork
git push origin improve-translation
```

### 步骤 5：创建 Pull Request

1. 回到你的 Fork 仓库页面
2. 点击 **Compare & pull request** 按钮
3. 填写 PR 标题和描述，说明你做了哪些改进
4. 点击 **Create pull request** 提交

### 注意事项

- 请保持翻译风格一致
- 确保 JSON 文件格式正确（可以使用在线 JSON 验证工具检查）
- 一次 PR 可以包含多个文件的修改，但请确保修改内容相关
- 提交前请先测试你的修改

感谢你的贡献！🎉

<br />

## 📚 详细文档

- **[UnpackTerrariaTextAsset](./UnpackTerrariaTextAsset/README.md)** - 资源处理工具完整文档
- **[font\_work](./font_work/README.md)** - 字体制作工具文档
- **[XnaFontRebuilder](./font_work/XnaFontRebuilder/README.md)** - 字体格式转换工具

## 🛠️ 系统要求

- .NET 8.0 SDK/运行时（本地构建需要）
- Windows 操作系统
- GitHub 账号（使用 Actions 需要）

## 📄 许可证

本项目仅供学习和研究使用。

***

**⭐ 如果这个项目对你有帮助，请给个 Star！**
