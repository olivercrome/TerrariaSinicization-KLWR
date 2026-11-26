.class public Leternal/future/silkrift/APKKiller$PackageManagerInvocationHandler;
.super Ljava/lang/Object;
.source "APKKiller.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leternal/future/silkrift/APKKiller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PackageManagerInvocationHandler"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p1, "proxy"    # Ljava/lang/Object;
    .param p2, "method"    # Ljava/lang/reflect/Method;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 27
    invoke-virtual/range {p2 .. p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 28
    .local v8, "methodName":Ljava/lang/String;
    const-string v13, "APKKiller"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Intercepted PackageManager call: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    :try_start_0
    invoke-static {}, Leternal/future/silkrift/APKKiller;->getOriginalPkgMgr()Ljava/lang/Object;

    move-result-object v9

    .line 32
    .local v9, "original":Ljava/lang/Object;
    if-nez v9, :cond_1

    .line 33
    const-string v13, "APKKiller"

    const-string v14, "Original PackageManager is null!"

    invoke-static {v13, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    const/4 v13, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-virtual {v0, v13, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 94
    .end local v9    # "original":Ljava/lang/Object;
    :cond_0
    :goto_0
    return-object v12

    .line 37
    .restart local v9    # "original":Ljava/lang/Object;
    :cond_1
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-virtual {v0, v9, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 38
    .local v12, "result":Ljava/lang/Object;
    invoke-static {}, Leternal/future/silkrift/APKKiller;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 39
    .local v4, "currentPackageName":Ljava/lang/String;
    invoke-static {}, Leternal/future/silkrift/APKKiller;->getApkPath()Ljava/lang/String;

    move-result-object v3

    .line 41
    .local v3, "currentApkPath":Ljava/lang/String;
    const-string v13, "getPackageInfo"

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    if-eqz p3, :cond_7

    move-object/from16 v0, p3

    array-length v13, v0

    const/4 v14, 0x2

    if-lt v13, v14, :cond_7

    .line 42
    const/4 v13, 0x0

    aget-object v11, p3, v13

    check-cast v11, Ljava/lang/String;

    .line 43
    .local v11, "pkgName":Ljava/lang/String;
    const-wide/16 v6, 0x0

    .line 45
    .local v6, "flags":J
    const/4 v13, 0x1

    aget-object v13, p3, v13

    instance-of v13, v13, Ljava/lang/Integer;

    if-eqz v13, :cond_6

    .line 46
    const/4 v13, 0x1

    aget-object v13, p3, v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->longValue()J

    move-result-wide v6

    .line 51
    :cond_2
    :goto_1
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    if-eqz v12, :cond_0

    .line 52
    move-object v0, v12

    check-cast v0, Landroid/content/pm/PackageInfo;

    move-object v10, v0

    .line 53
    .local v10, "pkgInfo":Landroid/content/pm/PackageInfo;
    iget-object v13, v10, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v13, :cond_3

    .line 54
    iget-object v13, v10, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {v13, v3}, Leternal/future/silkrift/APKKiller;->safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 55
    iget-object v13, v10, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {v13}, Leternal/future/silkrift/APKKiller;->patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V

    .line 56
    const-string v13, "APKKiller"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Patched PackageInfo for "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    :cond_3
    const-wide/16 v14, 0x40

    and-long/2addr v14, v6

    const-wide/16 v16, 0x0

    cmp-long v13, v14, v16

    if-eqz v13, :cond_4

    .line 60
    invoke-static {v10}, Leternal/future/silkrift/APKKiller;->patchSignatures(Landroid/content/pm/PackageInfo;)V

    .line 63
    :cond_4
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x1c

    if-lt v13, v14, :cond_5

    const-wide/32 v14, 0x8000000

    and-long/2addr v14, v6

    const-wide/16 v16, 0x0

    cmp-long v13, v14, v16

    if-eqz v13, :cond_5

    .line 65
    invoke-static {v10}, Leternal/future/silkrift/APKKiller;->patchSigningInfo(Landroid/content/pm/PackageInfo;)V

    .line 68
    :cond_5
    invoke-static {v10}, Leternal/future/silkrift/APKKiller;->patchVersionInfo(Landroid/content/pm/PackageInfo;)V
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_0

    .line 88
    .end local v3    # "currentApkPath":Ljava/lang/String;
    .end local v4    # "currentPackageName":Ljava/lang/String;
    .end local v6    # "flags":J
    .end local v9    # "original":Ljava/lang/Object;
    .end local v10    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .end local v11    # "pkgName":Ljava/lang/String;
    .end local v12    # "result":Ljava/lang/Object;
    :catch_0
    move-exception v5

    .line 89
    .local v5, "e":Ljava/lang/reflect/InvocationTargetException;
    const-string v13, "APKKiller"

    const-string v14, "InvocationTargetException in PackageManager proxy"

    invoke-static {v13, v14, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v5    # "e":Ljava/lang/reflect/InvocationTargetException;
    :goto_2
    move-object/from16 v12, p1

    .line 94
    goto/16 :goto_0

    .line 47
    .restart local v3    # "currentApkPath":Ljava/lang/String;
    .restart local v4    # "currentPackageName":Ljava/lang/String;
    .restart local v6    # "flags":J
    .restart local v9    # "original":Ljava/lang/Object;
    .restart local v11    # "pkgName":Ljava/lang/String;
    .restart local v12    # "result":Ljava/lang/Object;
    :cond_6
    const/4 v13, 0x1

    :try_start_1
    aget-object v13, p3, v13

    instance-of v13, v13, Ljava/lang/Long;

    if-eqz v13, :cond_2

    .line 48
    const/4 v13, 0x1

    aget-object v13, p3, v13

    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_1

    .line 71
    .end local v6    # "flags":J
    .end local v11    # "pkgName":Ljava/lang/String;
    :cond_7
    const-string v13, "getApplicationInfo"

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    if-eqz p3, :cond_8

    move-object/from16 v0, p3

    array-length v13, v0

    const/4 v14, 0x2

    if-lt v13, v14, :cond_8

    .line 72
    const/4 v13, 0x0

    aget-object v11, p3, v13

    check-cast v11, Ljava/lang/String;

    .line 73
    .restart local v11    # "pkgName":Ljava/lang/String;
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    if-eqz v12, :cond_0

    .line 74
    move-object v0, v12

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    move-object v2, v0

    .line 75
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    invoke-static {v2, v3}, Leternal/future/silkrift/APKKiller;->safeSetApplicationInfoPaths(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 76
    invoke-static {v2}, Leternal/future/silkrift/APKKiller;->patchApplicationInfoFields(Landroid/content/pm/ApplicationInfo;)V

    .line 77
    const-string v13, "APKKiller"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Patched ApplicationInfo for "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    .line 90
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "currentApkPath":Ljava/lang/String;
    .end local v4    # "currentPackageName":Ljava/lang/String;
    .end local v9    # "original":Ljava/lang/Object;
    .end local v11    # "pkgName":Ljava/lang/String;
    .end local v12    # "result":Ljava/lang/Object;
    :catch_1
    move-exception v5

    .line 91
    .local v5, "e":Ljava/lang/Exception;
    const-string v13, "APKKiller"

    const-string v14, "Exception in PackageManager proxy"

    invoke-static {v13, v14, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 79
    .end local v5    # "e":Ljava/lang/Exception;
    .restart local v3    # "currentApkPath":Ljava/lang/String;
    .restart local v4    # "currentPackageName":Ljava/lang/String;
    .restart local v9    # "original":Ljava/lang/Object;
    .restart local v12    # "result":Ljava/lang/Object;
    :cond_8
    :try_start_2
    const-string v13, "getInstallerPackageName"

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    if-eqz p3, :cond_0

    move-object/from16 v0, p3

    array-length v13, v0

    const/4 v14, 0x1

    if-lt v13, v14, :cond_0

    .line 80
    const/4 v13, 0x0

    aget-object v11, p3, v13

    check-cast v11, Ljava/lang/String;

    .line 81
    .restart local v11    # "pkgName":Ljava/lang/String;
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 82
    const-string v13, "APKKiller"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Returning fake installer package name for "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const-string v12, "com.android.vending"
    :try_end_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0
.end method
