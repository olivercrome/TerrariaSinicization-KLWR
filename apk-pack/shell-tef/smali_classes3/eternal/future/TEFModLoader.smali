.class public Leternal/future/TEFModLoader;
.super Landroid/app/Activity;
.source "TEFModLoader.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final REQUEST_CODE:I = 0x3e9


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Leternal/future/TEFModLoader;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Leternal/future/TEFModLoader;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private checkPermission()V
    .locals 8

    const/16 v7, 0x3e9

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 127
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_1

    .line 128
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 129
    invoke-direct {p0}, Leternal/future/TEFModLoader;->startGame()V

    .line 147
    :goto_0
    return-void

    .line 131
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 132
    .local v0, "intent":Landroid/content/Intent;
    const-string v3, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    const-string v3, "package:%s"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {p0}, Leternal/future/TEFModLoader;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 134
    invoke-virtual {p0, v0, v7}, Leternal/future/TEFModLoader;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 137
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 138
    .local v1, "readPermission":Ljava/lang/String;
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 140
    .local v2, "writePermission":Ljava/lang/String;
    invoke-virtual {p0, v1}, Leternal/future/TEFModLoader;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_2

    .line 141
    invoke-virtual {p0, v2}, Leternal/future/TEFModLoader;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_2

    .line 142
    invoke-direct {p0}, Leternal/future/TEFModLoader;->startGame()V

    goto :goto_0

    .line 144
    :cond_2
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v1, v3, v6

    aput-object v2, v3, v5

    invoke-virtual {p0, v3, v7}, Leternal/future/TEFModLoader;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0
.end method

.method private startGame()V
    .locals 5

    .line 81
    sget v2, Leternal/future/State;->Mode:I

    if-nez v2, :cond_3

    .line 82
    sget-object v2, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 83
    sget-object v2, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-static {v2}, Leternal/future/utility/FileUtils;->deleteDirectory(Ljava/io/File;)V

    .line 85
    :cond_0
    sget-object v2, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 86
    sget-object v2, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-static {v2}, Leternal/future/utility/FileUtils;->deleteDirectory(Ljava/io/File;)V

    .line 89
    :cond_1
    sget-object v2, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 90
    sget-object v2, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 92
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "Documents/TEFModLoader/Modx"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v2, Leternal/future/State;->Modx_external:Ljava/io/File;

    .line 93
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "Documents/TEFModLoader/EFMod"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v2, Leternal/future/State;->EFMod_external:Ljava/io/File;

    .line 94
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "Documents/TEFModLoader/Data"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Leternal/future/State;->EFMod_c:Ljava/lang/String;

    .line 96
    sget-object v2, Leternal/future/State;->EFMod_external:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 97
    sget-object v2, Leternal/future/State;->EFMod_external:Ljava/io/File;

    sget-object v3, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-static {v2, v3}, Leternal/future/utility/FileUtils;->moveContent(Ljava/io/File;Ljava/io/File;)V

    .line 100
    :cond_2
    sget-object v2, Leternal/future/State;->Modx_external:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 101
    sget-object v2, Leternal/future/State;->Modx_external:Ljava/io/File;

    sget-object v3, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-static {v2, v3}, Leternal/future/utility/FileUtils;->moveContent(Ljava/io/File;Ljava/io/File;)V

    .line 106
    :cond_3
    sget-boolean v2, Leternal/future/State;->Bypass:Z

    if-eqz v2, :cond_4

    .line 108
    :try_start_0
    invoke-static {}, Leternal/future/silkrift/Core;->init()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    invoke-static {}, Leternal/future/silkrift/Core;->StealthCrashBypass_Install()V

    .line 113
    invoke-static {}, Leternal/future/silkrift/MapsGhost;->init()V

    .line 114
    invoke-static {}, Leternal/future/silkrift/IORedirects;->RedirectAPK()V

    .line 115
    const-string v2, "original.apk"

    invoke-static {v2}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 116
    const-string v2, "libsilkrift.so"

    invoke-static {v2}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 117
    const-string v2, "TEFModLoader"

    invoke-static {v2}, Leternal/future/silkrift/MapsGhost;->add_entry(Ljava/lang/String;)V

    .line 118
    invoke-static {}, Leternal/future/silkrift/Core;->createAppContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Leternal/future/silkrift/IORedirects;->repPath:Ljava/lang/String;

    invoke-static {v2, v3}, Leternal/future/silkrift/APKKiller;->init(Landroid/content/Context;Ljava/lang/String;)V

    .line 121
    :cond_4
    new-instance v1, Landroid/content/Intent;

    sget-object v2, Leternal/future/State;->gameActivity:Ljava/lang/Class;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 122
    .local v1, "gameActivity":Landroid/content/Intent;
    invoke-virtual {p0, v1}, Leternal/future/TEFModLoader;->startActivity(Landroid/content/Intent;)V

    .line 123
    invoke-static {}, Leternal/future/Loader;->initialize()V

    .line 124
    return-void

    .line 109
    .end local v1    # "gameActivity":Landroid/content/Intent;
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    :try_start_0
    const-string v6, "config.json"

    invoke-static {p0, v6}, Leternal/future/utility/AssetManager;->readTextOfAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 33
    .local v4, "jsonString":Ljava/lang/String;
    sget-boolean v6, Leternal/future/TEFModLoader;->$assertionsDisabled:Z

    if-nez v6, :cond_0

    if-nez v4, :cond_0

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 39
    .end local v4    # "jsonString":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 40
    .local v3, "e":Ljava/lang/Exception;
    :goto_0
    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v6

    .line 34
    .end local v3    # "e":Ljava/lang/Exception;
    .restart local v4    # "jsonString":Ljava/lang/String;
    :cond_0
    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    .local v5, "obj":Lorg/json/JSONObject;
    const-string v6, "mode"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    sput v6, Leternal/future/State;->Mode:I

    .line 36
    const-string v6, "activity"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sput-object v6, Leternal/future/State;->gameActivity:Ljava/lang/Class;

    .line 37
    const-string v6, "manager"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Leternal/future/State;->ManagerPackName:Ljava/lang/String;

    .line 38
    const-string v6, "bypass"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Leternal/future/State;->Bypass:Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 43
    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Leternal/future/TEFModLoader;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "TEFModLoader/Modx"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v6, Leternal/future/State;->Modx:Ljava/io/File;

    .line 44
    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Leternal/future/TEFModLoader;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "TEFModLoader/EFMod"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v6, Leternal/future/State;->EFMod:Ljava/io/File;

    .line 47
    sget v6, Leternal/future/State;->Mode:I

    if-nez v6, :cond_1

    .line 48
    invoke-direct {p0}, Leternal/future/TEFModLoader;->checkPermission()V

    .line 77
    :goto_1
    return-void

    .line 51
    :cond_1
    sget-object v6, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 52
    sget-object v6, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-static {v6}, Leternal/future/utility/FileUtils;->deleteDirectory(Ljava/io/File;)V

    .line 54
    :cond_2
    sget-object v6, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 55
    sget-object v6, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-static {v6}, Leternal/future/utility/FileUtils;->deleteDirectory(Ljava/io/File;)V

    .line 58
    :cond_3
    sget-object v6, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 59
    sget-object v6, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 61
    new-instance v6, Ljava/io/File;

    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Leternal/future/TEFModLoader;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    const-string v8, ""

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    .line 63
    .local v2, "android_data":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Leternal/future/State;->ManagerPackName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/files/EFMod"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Leternal/future/State;->EFMod_c:Ljava/lang/String;

    .line 64
    new-instance v0, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Leternal/future/State;->ManagerPackName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/files/TEFModLoader_I/EFMod"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    .local v0, "EFMod":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Leternal/future/State;->ManagerPackName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/files/TEFModLoader_I/Modx"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    .local v1, "Modx_x":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 68
    sget-object v6, Leternal/future/State;->Modx:Ljava/io/File;

    invoke-static {v1, v6}, Leternal/future/utility/FileUtils;->moveContent(Ljava/io/File;Ljava/io/File;)V

    .line 71
    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 72
    sget-object v6, Leternal/future/State;->EFMod:Ljava/io/File;

    invoke-static {v0, v6}, Leternal/future/utility/FileUtils;->moveContent(Ljava/io/File;Ljava/io/File;)V

    .line 75
    :cond_5
    invoke-direct {p0}, Leternal/future/TEFModLoader;->startGame()V

    goto/16 :goto_1

    .line 39
    .end local v0    # "EFMod":Ljava/io/File;
    .end local v1    # "Modx_x":Ljava/io/File;
    .end local v2    # "android_data":Ljava/lang/String;
    .end local v4    # "jsonString":Ljava/lang/String;
    .end local v5    # "obj":Lorg/json/JSONObject;
    :catch_1
    move-exception v3

    goto/16 :goto_0
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 4
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .line 151
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 152
    const/16 v2, 0x3e9

    if-ne p1, v2, :cond_1

    .line 153
    const/4 v0, 0x1

    .line 154
    .local v0, "allPermissionsGranted":Z
    array-length v3, p3

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v3, :cond_0

    aget v1, p3, v2

    .line 155
    .local v1, "result":I
    if-eqz v1, :cond_2

    .line 156
    const/4 v0, 0x0

    .line 160
    .end local v1    # "result":I
    :cond_0
    if-nez v0, :cond_1

    .line 161
    invoke-direct {p0}, Leternal/future/TEFModLoader;->startGame()V

    .line 164
    .end local v0    # "allPermissionsGranted":Z
    :cond_1
    return-void

    .line 154
    .restart local v0    # "allPermissionsGranted":Z
    .restart local v1    # "result":I
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
