using UnpackTerrariaTextAsset.Core;

namespace UnpackTerrariaTextAsset;

class Program
{
    static void Main(string[] args)
    {
        var arguments = ParseArguments(Environment.GetCommandLineArgs());

        if (arguments.TryGetValue("-export", out var target))
        {
            HandleExport(target);
        }

        if (arguments.TryGetValue("-import", out var arg))
        {
            HandleImport(arg);
        }

        if (arguments.TryGetValue("-localize", out arg))
        {
            HandleLocalize(arg);
        }

        if (arguments.TryGetValue("-extractzh", out arg))
        {
            HandleExtractZh(arg);
        }

        if (arguments.TryGetValue("-diff", out arg))
        {
            HandleDiff(arg);
        }

        if (arguments.TryGetValue("-replacefonts", out arg))
        {
            HandleReplaceFonts(arg);
        }

        if (arguments.TryGetValue("-build", out arg))
        {
            HandleBuild(arg);
        }
    }

    private static void HandleExport(string targetPath)
    {
        if (!File.Exists(targetPath))
        {
            Console.WriteLine("目标文件不存在！");
            return;
        }

        var unpack = new UnpackBundle();
        unpack.OpenFiles(targetPath);
        unpack.BatchExport();
        Console.WriteLine("导出完成！");
    }

    private static void HandleImport(string args)
    {
        var parts = args.Split(' ');
        if (parts.Length < 2)
        {
            Console.WriteLine("-import 参数格式错误！");
            Console.WriteLine("正确用法: -import <data.unity3d路径> <输出文件路径>");
            return;
        }

        var bundlePath = parts[0];
        var outputPath = parts[1];

        if (!File.Exists(bundlePath))
        {
            Console.WriteLine($"未找到文件: {bundlePath}");
            return;
        }

        ProcessAndSaveBundle(bundlePath, outputPath, unpack =>
        {
            unpack.BatchImport();
        });
    }

    private static void HandleLocalize(string args)
    {
        var parts = args.Split(' ');
        if (parts.Length < 3)
        {
            Console.WriteLine("-localize 参数格式错误！");
            Console.WriteLine("正确用法: -localize <data.unity3d路径> <本地化文件夹路径> <输出文件路径>");
            return;
        }

        var bundlePath = parts[0];
        var localizationFolder = parts[1];
        var outputPath = parts[2];

        if (!File.Exists(bundlePath))
        {
            Console.WriteLine($"未找到文件: {bundlePath}");
            return;
        }

        if (!Directory.Exists(localizationFolder))
        {
            Console.WriteLine($"未找到本地化文件夹: {localizationFolder}");
            return;
        }

        // 传入三个路径：原汉化文件夹（用于 en-US/zh-Hans）、害人汉化子文件夹（用于 de-DE）、
        // 官方汉化子文件夹（用于 es-ES）
        ProcessAndSaveBundle(bundlePath, outputPath, unpack =>
        {
            unpack.BatchLocalizationReplace(
                localizationFolder,
                Path.Combine(localizationFolder, "害人汉化"),
                Path.Combine(localizationFolder, "官方汉化")
            );
        });

        Console.WriteLine($"本地化完成！输出文件: {outputPath}");
    }

    private static void HandleExtractZh(string args)
    {
        var parts = args.Split(' ');
        if (parts.Length < 2)
        {
            Console.WriteLine("-extractzh 参数格式错误！");
            Console.WriteLine("正确用法: -extractzh <原版data.unity3d路径> <输出文件夹路径> [语言前缀，默认 zh-Hans；传 * 抽取全部语言资源]");
            return;
        }

        var bundlePath = parts[0];
        var outputDir = parts[1];
        var langPrefix = (parts.Length >= 3 && !string.IsNullOrWhiteSpace(parts[2])) ? parts[2] : "zh-Hans";

        if (!File.Exists(bundlePath))
        {
            Console.WriteLine($"未找到文件: {bundlePath}");
            return;
        }

        var unpack = new UnpackBundle();
        unpack.OpenFiles(bundlePath);
        unpack.ExtractOriginalLanguage(outputDir, langPrefix);
        Console.WriteLine($"原始语言资源 ({langPrefix}) 抽取完成！输出目录: {outputDir}");
    }

    private static void HandleDiff(string args)
    {
        var parts = args.Split(' ');
        if (parts.Length < 2)
        {
            Console.WriteLine("-diff 参数格式错误！");
            Console.WriteLine("正确用法: -diff <data.unity3d路径> <本地化文件夹路径>");
            return;
        }

        var bundlePath = parts[0];
        var localizationFolder = parts[1];

        if (!File.Exists(bundlePath))
        {
            Console.WriteLine($"未找到文件: {bundlePath}");
            return;
        }

        var unpack = new UnpackBundle();
        unpack.OpenFiles(bundlePath);
        unpack.DiffAndSyncLocalization(localizationFolder);
        Console.WriteLine("差异同步完成！");
    }

    private static void HandleReplaceFonts(string args)
    {
        var parts = args.Split(' ');
        if (parts.Length < 3)
        {
            Console.WriteLine("-replacefonts 参数格式错误！");
            Console.WriteLine("正确用法: -replacefonts <data.unity3d路径> <font_work文件夹路径> <输出文件路径>");
            return;
        }

        var bundlePath = parts[0];
        var fontWorkFolder = parts[1];
        var outputPath = parts[2];

        if (!File.Exists(bundlePath))
        {
            Console.WriteLine($"未找到文件: {bundlePath}");
            return;
        }

        if (!Directory.Exists(fontWorkFolder))
        {
            Console.WriteLine($"未找到 font_work 文件夹: {fontWorkFolder}");
            return;
        }

        ProcessAndSaveBundle(bundlePath, outputPath, unpack =>
        {
            unpack.BatchReplaceFonts(fontWorkFolder);
        });

        Console.WriteLine($"字体替换完成！输出文件: {outputPath}");
    }

    private static void HandleBuild(string args)
    {
        var parts = args.Split(' ');
        if (parts.Length < 4)
        {
            Console.WriteLine("-build 参数格式错误！");
            Console.WriteLine("正确用法: -build <data.unity3d路径> <本地化文件夹路径> <font_work文件夹路径> <输出文件路径>");
            return;
        }

        var bundlePath = parts[0];
        var localizationFolder = parts[1];
        var fontWorkFolder = parts[2];
        var outputPath = parts[3];

        // 可选第 5 个参数：nocompress
        //   输出「不压缩」的 AssetBundle。本地构建专用：
        //   未压缩 bundle 可直接被 Unity mmap 零拷贝加载（APK 内以 Stored 方式存放时），启动更快；
        //   代价是文件更大。云端 CI 不传该参数，行为保持 LZ4 不变。
        var compression = AssetsTools.NET.AssetBundleCompressionType.LZ4;
        if (parts.Length >= 5)
        {
            var opt = parts[4].Trim().ToLowerInvariant();
            if (opt is "nocompress" or "none" or "0")
            {
                compression = AssetsTools.NET.AssetBundleCompressionType.None;
                Console.WriteLine("[选项] nocompress：输出未压缩 AssetBundle（不再做 LZ4 压缩）");
            }
            else
            {
                Console.WriteLine($"[警告] 未知的第 5 个参数 \"{parts[4]}\"，仍按 LZ4 压缩输出");
            }
        }

        if (!File.Exists(bundlePath))
        {
            Console.WriteLine($"未找到文件: {bundlePath}");
            return;
        }

        if (!Directory.Exists(localizationFolder))
        {
            Console.WriteLine($"未找到本地化文件夹: {localizationFolder}");
            return;
        }

        if (!Directory.Exists(fontWorkFolder))
        {
            Console.WriteLine($"未找到 font_work 文件夹: {fontWorkFolder}");
            return;
        }

        // 传入三个路径：原汉化文件夹（用于 en-US/zh-Hans）、害人汉化子文件夹（用于 de-DE）、
        // 官方汉化子文件夹（用于 es-ES）
        ProcessAndSaveBundle(bundlePath, outputPath, unpack =>
        {
            // 第0步：差异自愈——先拿 bundle 里原版官方中文与 Localization/*.json 做深度递归"只补不删"同步，
            //        把自制汉化缺失的官方新增条目原地补进 Localization/{Category}.json，
            //        并对 Localization/害人汉化/ 下的同名 category 底件也独立做同样补缺。
            //        自制汉化已有译名永远最高优先、不被覆盖。
            Console.WriteLine("第0步：差异同步（用原版官方中文补齐 Localization + Localization/害人汉化 缺失条目）");
            unpack.DiffAndSyncLocalization(
                localizationFolder,
                Path.Combine(localizationFolder, "害人汉化")
            );

            unpack.BatchLocalizationReplace(
                localizationFolder,
                Path.Combine(localizationFolder, "害人汉化"),
                Path.Combine(localizationFolder, "官方汉化")
            );
            unpack.BatchReplaceFonts(fontWorkFolder);
        }, compression);

        Console.WriteLine($"差异同步、本地化和字体替换完成！输出文件: {outputPath}");
    }

    private static void ProcessAndSaveBundle(string bundlePath, string outputPath, Action<UnpackBundle> processAction,
        AssetsTools.NET.AssetBundleCompressionType compression = AssetsTools.NET.AssetBundleCompressionType.LZ4)
    {
        var unpack = new UnpackBundle();
        unpack.OpenFiles(bundlePath);
        processAction(unpack);
        unpack.SaveAndCompressBundle(outputPath, compression);
    }

    public static Dictionary<string, string> ParseArguments(string[] args)
    {
        string? currentOption = null;
        var currentValue = "";
        var dictionary = new Dictionary<string, string>();

        for (int i = 0; i < args.Length; i++)
        {
            if (args[i].Length == 0)
                continue;

            if (args[i][0] == '-' || args[i][0] == '+')
            {
                if (currentOption != null)
                {
                    dictionary.Add(currentOption.ToLowerInvariant(), currentValue);
                }
                currentOption = args[i];
                currentValue = "";
            }
            else
            {
                if (currentValue.Length > 0)
                {
                    currentValue += " ";
                }
                currentValue += args[i];
            }
        }

        if (currentOption != null)
        {
            dictionary.Add(currentOption.ToLowerInvariant(), currentValue);
        }

        return dictionary;
    }
}