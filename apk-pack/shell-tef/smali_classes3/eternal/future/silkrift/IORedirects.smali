.class public Leternal/future/silkrift/IORedirects;
.super Ljava/lang/Object;
.source "IORedirects.java"


# static fields
.field public static apkPath:Ljava/lang/String;

.field public static repPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 13
    :try_start_0
    sget-object v1, Leternal/future/silkrift/Core;->initialize:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Leternal/future/silkrift/Core;->init()V

    .line 14
    :cond_0
    invoke-static {}, Leternal/future/silkrift/Core;->createAppContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Leternal/future/silkrift/IORedirects;->apkPath:Ljava/lang/String;

    .line 15
    const-string v1, "assets/silkrift/original.apk"

    const-string v2, "original"

    const-string v3, ".apk"

    invoke-static {v1, v2, v3}, Leternal/future/silkrift/Core;->extractAssetToPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Leternal/future/silkrift/IORedirects;->repPath:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    return-void

    .line 16
    :catch_0
    move-exception v0

    .line 17
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static RedirectAPK()V
    .locals 2

    const/4 v1, 0x0

    .line 22
    const/4 v0, 0x1

    invoke-static {v1, v1, v0}, Leternal/future/silkrift/IORedirects;->init(ZZZ)V

    .line 23
    invoke-static {}, Leternal/future/silkrift/Core;->createAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Leternal/future/silkrift/IORedirects;->repPath:Ljava/lang/String;

    invoke-static {v0, v1}, Leternal/future/silkrift/IORedirects;->add_entry(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    return-void
.end method

.method public static native add_directory(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static native add_entry(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static native init(ZZZ)V
.end method
