.class public Leternal/future/silkrift/ApplicationStub;
.super Landroid/app/Application;
.source "ApplicationStub.java"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 8
    :try_start_0
    invoke-static {}, Leternal/future/silkrift/Core;->init()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 12
    invoke-static {}, Leternal/future/silkrift/Core;->StealthCrashBypass_Install()V

    .line 13
    invoke-static {}, Leternal/future/silkrift/MapsGhost;->init()V

    .line 14
    invoke-static {}, Leternal/future/silkrift/IORedirects;->RedirectAPK()V

    .line 15
    const-string v1, "original.apk"

    invoke-static {v1}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 16
    const-string v1, "libsilkrift.so"

    invoke-static {v1}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 17
    invoke-static {}, Leternal/future/silkrift/Core;->createAppContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Leternal/future/silkrift/IORedirects;->repPath:Ljava/lang/String;

    invoke-static {v1, v2}, Leternal/future/silkrift/APKKiller;->init(Landroid/content/Context;Ljava/lang/String;)V

    .line 18
    return-void

    .line 9
    :catch_0
    move-exception v0

    .line 10
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method
