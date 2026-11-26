.class public Leternal/future/silkrift/AppComponentFactoryStub;
.super Landroid/app/AppComponentFactory;
.source "AppComponentFactoryStub.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 10
    :try_start_0
    invoke-static {}, Leternal/future/silkrift/Core;->init()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    invoke-static {}, Leternal/future/silkrift/Core;->StealthCrashBypass_Install()V

    .line 15
    invoke-static {}, Leternal/future/silkrift/MapsGhost;->init()V

    .line 16
    invoke-static {}, Leternal/future/silkrift/IORedirects;->RedirectAPK()V

    .line 17
    const-string v1, "original.apk"

    invoke-static {v1}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 18
    const-string v1, "libsilkrift.so"

    invoke-static {v1}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 19
    invoke-static {}, Leternal/future/silkrift/Core;->createAppContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Leternal/future/silkrift/IORedirects;->repPath:Ljava/lang/String;

    invoke-static {v1, v2}, Leternal/future/silkrift/APKKiller;->init(Landroid/content/Context;Ljava/lang/String;)V

    .line 20
    return-void

    .line 11
    :catch_0
    move-exception v0

    .line 12
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/app/AppComponentFactory;-><init>()V

    return-void
.end method
