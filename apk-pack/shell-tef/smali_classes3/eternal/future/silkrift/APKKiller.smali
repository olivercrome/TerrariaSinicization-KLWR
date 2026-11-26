.class public Leternal/future/silkrift/APKKiller;
.super Ljava/lang/Object;
.source "APKKiller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leternal/future/silkrift/APKKiller$PackageManagerInvocationHandler;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field public static final TAG:Ljava/lang/String; = "APKKiller"

.field public static volatile apkPath:Ljava/lang/String;

.field public static volatile fakeApplicationInfo:Z

.field public static volatile fakeSignature:[B

.field public static volatile originalPkgMgr:Ljava/lang/Object;

.field public static volatile packageName:Ljava/lang/String;

.field public static volatile proxy:Ljava/lang/Object;

.field public static volatile targetPackageInfo:Landroid/content/pm/PackageInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x1

    .line 14
    const-class v0, Leternal/future/silkrift/APKKiller;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    sput-boolean v0, Leternal/future/silkrift/APKKiller;->$assertionsDisabled:Z

    .line 22
    sput-boolean v1, Leternal/future/silkrift/APKKiller;->fakeApplicationInfo:Z

    return-void

    .line 14
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findFieldRecursively(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 6
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 551
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    move-object v0, p0

    .line 552
    .local v0, "current":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v0, :cond_0

    .line 554
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 555
    .local v2, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 556
    return-object v2

    .line 557
    .end local v2    # "field":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v1

    .line 558
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 559
    goto :goto_0

    .line 561
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    :cond_0
    sget-boolean v3, Leternal/future/silkrift/APKKiller;->$assertionsDisabled:Z

    if-nez v3, :cond_1

    if-nez p0, :cond_1

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 562
    :cond_1
    new-instance v3, Ljava/lang/NoSuchFieldException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " not found in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static getActivityThread()Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v4, 0x0

    .line 378
    const-string v2, "APKKiller"

    const-string v3, "Getting ActivityThread instance"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 380
    .local v0, "activityThreadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v2, "currentActivityThread"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 381
    .local v1, "currentActivityThreadMethod":Ljava/lang/reflect/Method;
    const/4 v2, 0x0

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public static getApkPath()Ljava/lang/String;
    .locals 1

    .line 103
    sget-object v0, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    return-object v0
.end method

.method public static getApkSignatureBytes(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "apkPath"    # Ljava/lang/String;

    const/4 v4, 0x0

    .line 184
    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    .line 210
    :cond_0
    :goto_0
    return-object v4

    .line 189
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 190
    .local v2, "pm":Landroid/content/pm/PackageManager;
    const/16 v5, 0x40

    invoke-virtual {v2, p1, v5}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 195
    .local v1, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v1, :cond_0

    .line 196
    iget-object v5, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v5, :cond_2

    iget-object v5, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v5, v5

    if-lez v5, :cond_2

    .line 197
    iget-object v5, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    goto :goto_0

    .line 200
    :cond_2
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v5, v6, :cond_0

    iget-object v5, v1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v5, :cond_0

    .line 201
    iget-object v5, v1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v5}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v3

    .line 202
    .local v3, "signatures":[Landroid/content/pm/Signature;
    if-eqz v3, :cond_0

    array-length v5, v3

    if-lez v5, :cond_0

    .line 203
    const/4 v5, 0x0

    aget-object v5, v3, v5

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    goto :goto_0

    .line 207
    .end local v1    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    .end local v3    # "signatures":[Landroid/content/pm/Signature;
    :catch_0
    move-exception v0

    .line 208
    .local v0, "e":Ljava/lang/Exception;
    const-string v5, "APKKiller"

    const-string v6, "Failed to get APK signature"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 547
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0, p1}, Leternal/future/silkrift/APKKiller;->findFieldRecursively(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    return-object v0
.end method

.method public static getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 404
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Leternal/future/silkrift/APKKiller;->findFieldRecursively(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 405
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 406
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static declared-synchronized getOriginalPkgMgr()Ljava/lang/Object;
    .locals 2

    .line 107
    const-class v0, Leternal/future/silkrift/APKKiller;

    monitor-enter v0

    :try_start_0
    sget-object v1, Leternal/future/silkrift/APKKiller;->originalPkgMgr:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getPackageName()Ljava/lang/String;
    .locals 1

    .line 99
    sget-object v0, Leternal/future/silkrift/APKKiller;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "targetApkPath"    # Ljava/lang/String;

    .line 115
    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    .line 116
    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Context and APK path cannot be null"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 120
    :cond_1
    :try_start_0
    const-string v2, "APKKiller"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Initializing APKKiller with path: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Leternal/future/silkrift/APKKiller;->packageName:Ljava/lang/String;

    .line 122
    sput-object p1, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    .line 124
    invoke-static {p0, p1}, Leternal/future/silkrift/APKKiller;->loadTargetPackageInfo(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v2

    sput-object v2, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    .line 125
    sget-object v2, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    if-nez v2, :cond_2

    .line 126
    const-string v2, "APKKiller"

    const-string v3, "Failed to load target package info"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    :cond_2
    const-string v2, "APKKiller"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Loaded target package info: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-static {}, Leternal/future/silkrift/APKKiller;->getActivityThread()Ljava/lang/Object;

    move-result-object v0

    .line 131
    .local v0, "activityThread":Ljava/lang/Object;
    if-nez v0, :cond_3

    .line 132
    const-string v2, "APKKiller"

    const-string v3, "Failed to get ActivityThread instance"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :cond_3
    invoke-static {p0, p1}, Leternal/future/silkrift/APKKiller;->getApkSignatureBytes(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    sput-object v2, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    .line 136
    sget-object v2, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    if-nez v2, :cond_4

    .line 137
    const-string v2, "APKKiller"

    const-string v3, "Failed to get signature from target APK"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_4
    const-string v2, "APKKiller"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Obtained signature from target APK, length: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    sget-boolean v2, Leternal/future/silkrift/APKKiller;->$assertionsDisabled:Z

    if-nez v2, :cond_5

    if-nez v0, :cond_5

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    .end local v0    # "activityThread":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 150
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "APKKiller"

    const-string v3, "Initialization failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "APKKiller initialization failed"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 142
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v0    # "activityThread":Ljava/lang/Object;
    :cond_5
    :try_start_1
    invoke-static {v0}, Leternal/future/silkrift/APKKiller;->patchApplicationInfo(Ljava/lang/Object;)V

    .line 143
    invoke-static {v0}, Leternal/future/silkrift/APKKiller;->patchLoadedApk(Ljava/lang/Object;)V

    .line 144
    invoke-static {v0}, Leternal/future/silkrift/APKKiller;->patchAppBindData(Ljava/lang/Object;)V

    .line 145
    invoke-static {v0}, Leternal/future/silkrift/APKKiller;->patchApplication(Ljava/lang/Object;)V

    .line 146
    invoke-static {p0}, Leternal/future/silkrift/APKKiller;->patchPackageManager(Landroid/content/Context;)V

    .line 148
    const-string v2, "APKKiller"

    const-string v3, "APKKiller initialization completed successfully"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 153
    return-void
.end method

.method public static loadTargetPackageInfo(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "apkPath"    # Ljava/lang/String;

    .line 157
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 158
    .local v3, "pm":Landroid/content/pm/PackageManager;
    const/16 v1, 0x4c0

    .line 162
    .local v1, "flags":I
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v4, v5, :cond_0

    .line 163
    const/high16 v4, 0x8000000

    or-int/2addr v1, v4

    .line 166
    :cond_0
    invoke-virtual {v3, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 167
    .local v2, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v2, :cond_1

    .line 168
    sget-boolean v4, Leternal/future/silkrift/APKKiller;->$assertionsDisabled:Z

    if-nez v4, :cond_2

    iget-object v4, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v4, :cond_2

    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4}, Ljava/lang/AssertionError;-><init>()V

    throw v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    .end local v1    # "flags":I
    .end local v2    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v3    # "pm":Landroid/content/pm/PackageManager;
    :catch_0
    move-exception v0

    .line 178
    .local v0, "e":Ljava/lang/Exception;
    const-string v4, "APKKiller"

    const-string v5, "Failed to load target package info"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    const/4 v2, 0x0

    :goto_0
    return-object v2

    .line 169
    .restart local v1    # "flags":I
    .restart local v2    # "packageInfo":Landroid/content/pm/PackageInfo;
    .restart local v3    # "pm":Landroid/content/pm/PackageManager;
    :cond_2
    :try_start_1
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object p1, v4, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 170
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object p1, v4, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    .line 172
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    iput-object v5, v4, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 173
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    iput-object v5, v4, Landroid/content/pm/ApplicationInfo;->splitPublicSourceDirs:[Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method public static patchAppBindData(Ljava/lang/Object;)V
    .locals 9
    .param p0, "activityThread"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 480
    const-string v7, "APKKiller"

    const-string v8, "Patching AppBindData"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 482
    .local v0, "activityThreadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "mBoundApplication"

    invoke-static {v0, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 483
    .local v6, "mBoundApplicationField":Ljava/lang/reflect/Field;
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 485
    .local v5, "mBoundApplication":Ljava/lang/Object;
    if-eqz v5, :cond_0

    .line 486
    const-string v7, "android.app.ActivityThread$AppBindData"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 487
    .local v1, "appBindDataClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "info"

    invoke-static {v1, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 488
    .local v3, "infoField":Ljava/lang/reflect/Field;
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 490
    .local v4, "loadedApk":Ljava/lang/Object;
    if-eqz v4, :cond_0

    .line 491
    const-string v7, "mApplicationInfo"

    invoke-static {v4, v7}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 492
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v2, :cond_0

    .line 493
    sget-object v7, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    invoke-static {v2, v7}, Leternal/future/silkrift/APKKiller;->safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 494
    invoke-static {v2}, Leternal/future/silkrift/APKKiller;->patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V

    .line 498
    .end local v1    # "appBindDataClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "infoField":Ljava/lang/reflect/Field;
    .end local v4    # "loadedApk":Ljava/lang/Object;
    :cond_0
    return-void
.end method

.method public static patchApplication(Ljava/lang/Object;)V
    .locals 9
    .param p0, "activityThread"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 501
    const-string v7, "APKKiller"

    const-string v8, "Patching Application"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 503
    .local v0, "activityThreadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "mInitialApplication"

    invoke-static {v0, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 504
    .local v5, "mInitialApplicationField":Ljava/lang/reflect/Field;
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 506
    .local v2, "application":Ljava/lang/Object;
    if-eqz v2, :cond_0

    .line 507
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 508
    .local v3, "applicationClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "mLoadedApk"

    invoke-static {v3, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 509
    .local v6, "mLoadedApkField":Ljava/lang/reflect/Field;
    invoke-virtual {v6, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 511
    .local v4, "loadedApk":Ljava/lang/Object;
    if-eqz v4, :cond_0

    .line 512
    const-string v7, "mApplicationInfo"

    invoke-static {v4, v7}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 513
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v1, :cond_0

    .line 514
    sget-object v7, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    invoke-static {v1, v7}, Leternal/future/silkrift/APKKiller;->safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 515
    invoke-static {v1}, Leternal/future/silkrift/APKKiller;->patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V

    .line 519
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "applicationClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "loadedApk":Ljava/lang/Object;
    .end local v6    # "mLoadedApkField":Ljava/lang/reflect/Field;
    :cond_0
    return-void
.end method

.method public static patchApplicationInfo(Ljava/lang/Object;)V
    .locals 8
    .param p0, "activityThread"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 435
    const-string v6, "APKKiller"

    const-string v7, "Patching ApplicationInfo"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 437
    .local v0, "activityThreadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v6, "mBoundApplication"

    invoke-static {v0, v6}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 438
    .local v5, "mBoundApplicationField":Ljava/lang/reflect/Field;
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 440
    .local v4, "mBoundApplication":Ljava/lang/Object;
    if-eqz v4, :cond_0

    .line 441
    const-string v6, "android.app.ActivityThread$AppBindData"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 442
    .local v1, "appBindDataClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v6, "appInfo"

    invoke-static {v1, v6}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 443
    .local v3, "appInfoField":Ljava/lang/reflect/Field;
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 445
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v2, :cond_0

    .line 446
    sget-object v6, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    invoke-static {v2, v6}, Leternal/future/silkrift/APKKiller;->safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 447
    invoke-static {v2}, Leternal/future/silkrift/APKKiller;->patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V

    .line 448
    const-string v6, "APKKiller"

    const-string v7, "Patched ApplicationInfo fields"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    .end local v1    # "appBindDataClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "appInfoField":Ljava/lang/reflect/Field;
    :cond_0
    return-void
.end method

.method public static patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V
    .locals 12
    .param p0, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 313
    sget-boolean v7, Leternal/future/silkrift/APKKiller;->fakeApplicationInfo:Z

    if-nez v7, :cond_1

    .line 375
    :cond_0
    :goto_0
    return-void

    .line 315
    :cond_1
    if-eqz p0, :cond_0

    sget-object v7, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    if-eqz v7, :cond_0

    sget-object v7, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v7, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v7, :cond_0

    .line 320
    :try_start_0
    sget-object v7, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    if-eqz v7, :cond_0

    sget-object v7, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v7, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v7, :cond_0

    .line 324
    sget-object v7, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v3, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 325
    .local v3, "targetAppInfo":Landroid/content/pm/ApplicationInfo;
    sget-boolean v7, Leternal/future/silkrift/APKKiller;->$assertionsDisabled:Z

    if-nez v7, :cond_2

    if-nez v3, :cond_2

    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 372
    .end local v3    # "targetAppInfo":Landroid/content/pm/ApplicationInfo;
    :catch_0
    move-exception v0

    .line 373
    .local v0, "e":Ljava/lang/Exception;
    const-string v5, "APKKiller"

    const-string v6, "Failed to patch ApplicationInfo fields"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 327
    .end local v0    # "e":Ljava/lang/Exception;
    .restart local v3    # "targetAppInfo":Landroid/content/pm/ApplicationInfo;
    :cond_2
    const/16 v7, 0x11

    :try_start_1
    new-array v2, v7, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "name"

    aput-object v8, v2, v7

    const/4 v7, 0x1

    const-string v8, "className"

    aput-object v8, v2, v7

    const/4 v7, 0x2

    const-string v8, "uid"

    aput-object v8, v2, v7

    const/4 v7, 0x3

    const-string v8, "flags"

    aput-object v8, v2, v7

    const/4 v7, 0x4

    const-string v8, "theme"

    aput-object v8, v2, v7

    const/4 v7, 0x5

    const-string v8, "manageSpaceActivityName"

    aput-object v8, v2, v7

    const/4 v7, 0x6

    const-string v8, "descriptionRes"

    aput-object v8, v2, v7

    const/4 v7, 0x7

    const-string v8, "uiOptions"

    aput-object v8, v2, v7

    const/16 v7, 0x8

    const-string v8, "icon"

    aput-object v8, v2, v7

    const/16 v7, 0x9

    const-string v8, "metaData"

    aput-object v8, v2, v7

    const/16 v7, 0xa

    const-string v8, "deviceProtectedDataDir"

    aput-object v8, v2, v7

    const/16 v7, 0xb

    const-string v8, "backupAgentName"

    aput-object v8, v2, v7

    const/16 v7, 0xc

    const-string v8, "banner"

    aput-object v8, v2, v7

    const/16 v7, 0xd

    const-string v8, "permission"

    aput-object v8, v2, v7

    const/16 v7, 0xe

    const-string v8, "labelRes"

    aput-object v8, v2, v7

    const/16 v7, 0xf

    const-string v8, "taskAffinity"

    aput-object v8, v2, v7

    const/16 v7, 0x10

    const-string v8, "minSdkVersion"

    aput-object v8, v2, v7

    .line 340
    .local v2, "fieldsToPatch":[Ljava/lang/String;
    array-length v8, v2

    move v7, v6

    :goto_1
    if-ge v7, v8, :cond_4

    aget-object v1, v2, v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 342
    .local v1, "field":Ljava/lang/String;
    :try_start_2
    invoke-static {p0, v1}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_3

    .line 343
    invoke-static {v3, v1}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 344
    .local v4, "targetValue":Ljava/lang/Object;
    const-string v9, "APKKiller"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Set the fields: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    invoke-static {p0, v1, v4}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 340
    .end local v4    # "targetValue":Ljava/lang/Object;
    :cond_3
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 347
    :catch_1
    move-exception v0

    .line 348
    .restart local v0    # "e":Ljava/lang/Exception;
    :try_start_3
    const-string v9, "APKKiller"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Failed to patch field: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 353
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "field":Ljava/lang/String;
    :cond_4
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1a

    if-lt v7, v8, :cond_5

    .line 354
    const-string v7, "category"

    const-string v8, "category"

    invoke-static {v3, v8}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {p0, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 355
    const-string v7, "splitNames"

    const-string v8, "splitNames"

    invoke-static {v3, v8}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {p0, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 356
    const-string v7, "storageUuid"

    const-string v8, "storageUuid"

    invoke-static {v3, v8}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {p0, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 359
    :cond_5
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x23

    if-lt v7, v8, :cond_6

    .line 360
    const-string v7, "isArchived"

    const-string v8, "isArchived"

    invoke-static {v3, v8}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {p0, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 364
    :cond_6
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-lt v7, v8, :cond_7

    .line 365
    const-string v7, "appComponentFactory"

    const-string v8, "appComponentFactory"

    invoke-static {v3, v8}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {p0, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 369
    :cond_7
    const-string v7, "APKKiller"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Patched ApplicationInfo fields: name="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Landroid/content/pm/ApplicationInfo;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", className="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", uid="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", flags="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", debuggable="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v9, v9, 0x2

    if-eqz v9, :cond_8

    :goto_3
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_0

    :cond_8
    move v5, v6

    goto :goto_3
.end method

.method public static patchLoadedApk(Ljava/lang/Object;)V
    .locals 10
    .param p0, "activityThread"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 454
    const-string v7, "APKKiller"

    const-string v8, "Patching LoadedApk"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 456
    .local v0, "activityThreadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "mPackages"

    invoke-static {v0, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 457
    .local v5, "mPackagesField":Ljava/lang/reflect/Field;
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArrayMap;

    .line 459
    .local v4, "mPackages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/ref/WeakReference<*>;>;"
    if-eqz v4, :cond_2

    .line 460
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v7

    if-ge v2, v7, :cond_2

    .line 461
    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/ref/WeakReference;

    .line 462
    .local v6, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<*>;"
    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 464
    .local v3, "loadedApk":Ljava/lang/Object;
    if-eqz v3, :cond_1

    .line 465
    const-string v7, "mAppDir"

    sget-object v8, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    invoke-static {v3, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 466
    const-string v7, "mResDir"

    sget-object v8, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    invoke-static {v3, v7, v8}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 468
    const-string v7, "mApplicationInfo"

    invoke-static {v3, v7}, Leternal/future/silkrift/APKKiller;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 469
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v1, :cond_0

    .line 470
    sget-object v7, Leternal/future/silkrift/APKKiller;->apkPath:Ljava/lang/String;

    invoke-static {v1, v7}, Leternal/future/silkrift/APKKiller;->safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 471
    invoke-static {v1}, Leternal/future/silkrift/APKKiller;->patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V

    .line 473
    :cond_0
    const-string v7, "APKKiller"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Patched LoadedApk #"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 477
    .end local v2    # "i":I
    .end local v3    # "loadedApk":Ljava/lang/Object;
    .end local v6    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<*>;"
    :cond_2
    return-void
.end method

.method public static patchPackageManager(Landroid/content/Context;)V
    .locals 11
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v10, 0x0

    .line 522
    const-string v7, "APKKiller"

    const-string v8, "Patching PackageManager"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    const-string v7, "android.app.ActivityThread"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 524
    .local v0, "activityThreadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "sPackageManager"

    invoke-static {v0, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 526
    .local v6, "sPackageManagerField":Ljava/lang/reflect/Field;
    invoke-virtual {v6, v10}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 527
    .local v4, "original":Ljava/lang/Object;
    invoke-static {v4}, Leternal/future/silkrift/APKKiller;->setOriginalPkgMgr(Ljava/lang/Object;)V

    .line 529
    const-string v7, "android.content.pm.IPackageManager"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 531
    .local v2, "iPackageManagerInterface":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Class;

    const/4 v9, 0x0

    aput-object v2, v8, v9

    new-instance v9, Leternal/future/silkrift/APKKiller$PackageManagerInvocationHandler;

    invoke-direct {v9}, Leternal/future/silkrift/APKKiller$PackageManagerInvocationHandler;-><init>()V

    .line 530
    invoke-static {v7, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v7

    sput-object v7, Leternal/future/silkrift/APKKiller;->proxy:Ljava/lang/Object;

    .line 536
    sget-object v7, Leternal/future/silkrift/APKKiller;->proxy:Ljava/lang/Object;

    invoke-virtual {v6, v10, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 538
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 539
    .local v5, "pm":Landroid/content/pm/PackageManager;
    const-string v7, "android.app.ApplicationPackageManager"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 540
    .local v1, "applicationPackageManagerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "mPM"

    invoke-static {v1, v7}, Leternal/future/silkrift/APKKiller;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 541
    .local v3, "mPMField":Ljava/lang/reflect/Field;
    sget-object v7, Leternal/future/silkrift/APKKiller;->proxy:Ljava/lang/Object;

    invoke-virtual {v3, v5, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 543
    const-string v7, "APKKiller"

    const-string v8, "PackageManager patching completed"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    return-void
.end method

.method public static patchSignatures(Landroid/content/pm/PackageInfo;)V
    .locals 7
    .param p0, "pkgInfo"    # Landroid/content/pm/PackageInfo;

    .line 214
    if-eqz p0, :cond_0

    sget-object v4, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    if-nez v4, :cond_1

    .line 240
    :cond_0
    :goto_0
    return-void

    .line 219
    :cond_1
    const/4 v4, 0x1

    :try_start_0
    new-array v1, v4, [Landroid/content/pm/Signature;

    .line 220
    .local v1, "signatures":[Landroid/content/pm/Signature;
    const/4 v4, 0x0

    new-instance v5, Landroid/content/pm/Signature;

    sget-object v6, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    invoke-direct {v5, v6}, Landroid/content/pm/Signature;-><init>([B)V

    aput-object v5, v1, v4

    .line 221
    iput-object v1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 222
    const-string v4, "APKKiller"

    const-string v5, "Patched package signatures"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v5, 0x1e

    if-lt v4, v5, :cond_0

    .line 226
    :try_start_1
    const-class v4, Landroid/content/pm/PackageInfo;

    const-string v5, "signingInfo"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 227
    .local v3, "signingInfoField":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 228
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 230
    .local v2, "signingInfo":Ljava/lang/Object;
    if-eqz v2, :cond_0

    .line 231
    invoke-static {v2}, Leternal/future/silkrift/APKKiller;->patchSigningInfoInternal(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 233
    .end local v2    # "signingInfo":Ljava/lang/Object;
    .end local v3    # "signingInfoField":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v0

    .line 234
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v4, "APKKiller"

    const-string v5, "Failed to patch signingInfo"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 237
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "signatures":[Landroid/content/pm/Signature;
    :catch_1
    move-exception v0

    .line 238
    .restart local v0    # "e":Ljava/lang/Exception;
    const-string v4, "APKKiller"

    const-string v5, "Failed to patch signatures"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static patchSigningInfo(Landroid/content/pm/PackageInfo;)V
    .locals 9
    .param p0, "pkgInfo"    # Landroid/content/pm/PackageInfo;

    .line 243
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-lt v6, v7, :cond_0

    if-eqz p0, :cond_0

    sget-object v6, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    if-nez v6, :cond_1

    .line 267
    :cond_0
    :goto_0
    return-void

    .line 248
    :cond_1
    :try_start_0
    iget-object v3, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 249
    .local v3, "signingInfo":Landroid/content/pm/SigningInfo;
    if-nez v3, :cond_2

    .line 250
    const-string v6, "android.content.pm.SigningInfo"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 251
    .local v4, "signingInfoClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, [Landroid/content/pm/Signature;

    aput-object v8, v6, v7

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 253
    .local v0, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v6, 0x1

    new-array v2, v6, [Landroid/content/pm/Signature;

    .line 254
    .local v2, "signatures":[Landroid/content/pm/Signature;
    const/4 v6, 0x0

    new-instance v7, Landroid/content/pm/Signature;

    sget-object v8, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    invoke-direct {v7, v8}, Landroid/content/pm/Signature;-><init>([B)V

    aput-object v7, v2, v6

    .line 255
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v2, v6, v7

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 257
    .local v3, "signingInfo":Ljava/lang/Object;
    const-class v6, Landroid/content/pm/PackageInfo;

    const-string v7, "signingInfo"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 258
    .local v5, "signingInfoField":Ljava/lang/reflect/Field;
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 259
    invoke-virtual {v5, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 263
    .end local v0    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v2    # "signatures":[Landroid/content/pm/Signature;
    .end local v3    # "signingInfo":Ljava/lang/Object;
    .end local v4    # "signingInfoClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v5    # "signingInfoField":Ljava/lang/reflect/Field;
    :goto_1
    const-string v6, "APKKiller"

    const-string v7, "Patched signingInfo"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 264
    :catch_0
    move-exception v1

    .line 265
    .local v1, "e":Ljava/lang/Exception;
    const-string v6, "APKKiller"

    const-string v7, "Failed to patch signingInfo"

    invoke-static {v6, v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 261
    .end local v1    # "e":Ljava/lang/Exception;
    .local v3, "signingInfo":Landroid/content/pm/SigningInfo;
    :cond_2
    :try_start_1
    invoke-static {v3}, Leternal/future/silkrift/APKKiller;->patchSigningInfoInternal(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method public static patchSigningInfoInternal(Ljava/lang/Object;)V
    .locals 12
    .param p0, "signingInfo"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 270
    if-eqz p0, :cond_0

    sget-object v6, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    if-nez v6, :cond_1

    .line 293
    :cond_0
    :goto_0
    return-void

    .line 274
    :cond_1
    new-array v5, v11, [Landroid/content/pm/Signature;

    .line 275
    .local v5, "signatures":[Landroid/content/pm/Signature;
    new-instance v6, Landroid/content/pm/Signature;

    sget-object v7, Leternal/future/silkrift/APKKiller;->fakeSignature:[B

    invoke-direct {v6, v7}, Landroid/content/pm/Signature;-><init>([B)V

    aput-object v6, v5, v10

    .line 277
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "setSignatures"

    new-array v8, v11, [Ljava/lang/Class;

    const-class v9, [Landroid/content/pm/Signature;

    aput-object v9, v8, v10

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 278
    .local v2, "setSignatures":Ljava/lang/reflect/Method;
    new-array v6, v11, [Ljava/lang/Object;

    aput-object v5, v6, v10

    invoke-virtual {v2, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1e

    if-lt v6, v7, :cond_0

    .line 282
    :try_start_0
    const-string v6, "android.content.pm.Signature"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 283
    .local v4, "signatureClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v6, 0x1

    invoke-static {v4, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 284
    .local v3, "signatureArray":[Ljava/lang/Object;
    const/4 v6, 0x0

    const/4 v7, 0x0

    aget-object v7, v5, v7

    aput-object v7, v3, v6

    .line 286
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "computeSignatures"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 287
    .local v0, "computeSignatures":Ljava/lang/reflect/Method;
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 288
    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 289
    .end local v0    # "computeSignatures":Ljava/lang/reflect/Method;
    .end local v3    # "signatureArray":[Ljava/lang/Object;
    .end local v4    # "signatureClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v1

    .line 290
    .local v1, "e":Ljava/lang/Exception;
    const-string v6, "APKKiller"

    const-string v7, "Failed to compute signatures"

    invoke-static {v6, v7, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static patchVersionInfo(Landroid/content/pm/PackageInfo;)V
    .locals 4
    .param p0, "pkgInfo"    # Landroid/content/pm/PackageInfo;

    .line 296
    if-eqz p0, :cond_0

    sget-object v1, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    if-nez v1, :cond_1

    .line 310
    :cond_0
    :goto_0
    return-void

    .line 301
    :cond_1
    :try_start_0
    const-string v1, "APKKiller"

    const-string v2, "Patching version info from target package"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    sget-object v1, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    iget v1, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    iput v1, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 303
    sget-object v1, Leternal/future/silkrift/APKKiller;->targetPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 305
    const-string v1, "APKKiller"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Patched version info: versionCode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", versionName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 307
    :catch_0
    move-exception v0

    .line 308
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "APKKiller"

    const-string v2, "Failed to patch version info"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .locals 4
    .param p0, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p1, "newPath"    # Ljava/lang/String;

    .line 411
    :try_start_0
    const-string v1, "sourceDir"

    invoke-static {p0, v1, p1}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 412
    const-string v1, "publicSourceDir"

    invoke-static {p0, v1, p1}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 414
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    .line 416
    :try_start_1
    const-string v1, "mSplitSourceDirs"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p0, v1, v2}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 417
    const-string v1, "mSplitPublicSourceDirs"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p0, v1, v2}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 424
    :cond_0
    :goto_0
    :try_start_2
    const-string v1, "resourceDirs"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p0, v1, v2}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 425
    const-string v1, "publicResourceDirs"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p0, v1, v2}, Leternal/future/silkrift/APKKiller;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 432
    :goto_1
    return-void

    .line 418
    :catch_0
    move-exception v0

    .line 419
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    const-string v1, "APKKiller"

    const-string v2, "Failed to set split paths"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    .line 429
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 430
    .restart local v0    # "e":Ljava/lang/Exception;
    const-string v1, "APKKiller"

    const-string v2, "Critical: Failed to set application info paths"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 426
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_2
    move-exception v0

    .line 427
    .restart local v0    # "e":Ljava/lang/Exception;
    :try_start_4
    const-string v1, "APKKiller"

    const-string v2, "Failed to set resource paths"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1
.end method

.method public static setFakeApplicationInfo(Z)V
    .locals 0
    .param p0, "enable"    # Z

    .line 566
    sput-boolean p0, Leternal/future/silkrift/APKKiller;->fakeApplicationInfo:Z

    .line 567
    return-void
.end method

.method public static setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 6
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 386
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, p1}, Leternal/future/silkrift/APKKiller;->findFieldRecursively(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 387
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 390
    :try_start_1
    const-class v3, Ljava/lang/reflect/Field;

    const-string v4, "modifiers"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 391
    .local v2, "modifiersField":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 392
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v3

    and-int/lit8 v3, v3, -0x11

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 397
    .end local v2    # "modifiersField":Ljava/lang/reflect/Field;
    :goto_0
    :try_start_2
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 401
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :goto_1
    return-void

    .line 393
    .restart local v1    # "field":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v0

    .line 394
    .local v0, "e":Ljava/lang/Exception;
    const-string v3, "APKKiller"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to remove final modifier for field: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 398
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_1
    move-exception v0

    .line 399
    .restart local v0    # "e":Ljava/lang/Exception;
    const-string v3, "APKKiller"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Field modification failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public static declared-synchronized setOriginalPkgMgr(Ljava/lang/Object;)V
    .locals 2
    .param p0, "pkgMgr"    # Ljava/lang/Object;

    .line 111
    const-class v0, Leternal/future/silkrift/APKKiller;

    monitor-enter v0

    :try_start_0
    sput-object p0, Leternal/future/silkrift/APKKiller;->originalPkgMgr:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    monitor-exit v0

    return-void

    .line 111
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
