.class public Lcom/unity3d/player/UnityPlayerActivity;
.super Landroid/app/Activity;
.source "UnityPlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnGenericMotionListener;
.implements Lcom/unity3d/player/IUnityPlayerLifecycleEvents;


# instance fields
.field public MouseInside:Z

.field public MouseMode:I

.field public PressedStates:[Z

.field public mUnityPlayer:Lcom/unity3d/player/UnityPlayer;
.field private sloganShown:Z



# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseMode:I

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseInside:Z

    const/16 v0, 0x14a

    new-array v0, v0, [Z

    .line 475
    iput-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->PressedStates:[Z

    return-void
.end method

.method public static synthetic destroy$001(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->destroy()V

    return-void
.end method

.method public static synthetic getApplicationContext$015(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Context;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getAttributes$011(Landroid/view/Window;)Landroid/view/WindowManager$LayoutParams;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getBaseContext$018(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Context;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getDisplay$012(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/view/Display;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getIntent$003(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Intent;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getIntent$006(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Intent;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getPackageManager$016(Landroid/content/Context;)Landroid/content/pm/PackageManager;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getStringExtra$004(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual/range {p0 .. p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getSupportedModes$013(Landroid/view/Display;)[Landroid/view/Display$Mode;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    return-object v0
.end method

.method private getSurfaceView()Landroid/view/SurfaceView;
    .locals 4

    .line 51
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    :try_start_0
    const-class v0, Lcom/unity3d/player/UnityPlayer;

    const-string v2, "mGlView"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x1

    .line 57
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 58
    iget-object v2, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getSurfaceView:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    sget-object v2, Landroidx/versionedparcelable/pFa/gllkrzK;->aRwZGXNGEzM:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v1
.end method

.method public static synthetic getWindow$010(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/view/Window;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic hasSystemFeature$017(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .locals 1

    invoke-virtual/range {p0 .. p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static synthetic onCreate$002(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic onDestroy$002(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public static synthetic onPause$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public static synthetic onPause$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onPause()V

    return-void
.end method

.method public static synthetic onResume$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public static synthetic onResume$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onResume()V

    return-void
.end method

.method public static synthetic onStart$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method public static synthetic onStart$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onStart()V

    return-void
.end method

.method public static synthetic onStop$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public static synthetic onStop$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onStop()V

    return-void
.end method

.method public static synthetic putExtra$007(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1

    invoke-virtual/range {p0 .. p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic requestFocus$009(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->requestFocus()Z

    move-result v0

    return v0
.end method

.method public static synthetic requestWindowFeature$001(Lcom/unity3d/player/UnityPlayerActivity;I)Z
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayerActivity;->requestWindowFeature(I)Z

    move-result v0

    return v0
.end method

.method public static synthetic setAttributes$014(Landroid/view/Window;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public static synthetic setContentView$008(Lcom/unity3d/player/UnityPlayerActivity;Landroid/view/View;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayerActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic setOnGenericMotionListener$021(Lcom/unity3d/player/UnityPlayer;Landroid/view/View$OnGenericMotionListener;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayer;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    return-void
.end method

.method public static synthetic setOnTouchListener$020(Lcom/unity3d/player/UnityPlayer;Landroid/view/View$OnTouchListener;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayer;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static synthetic setPointerIcon$019(Lcom/unity3d/player/UnityPlayer;Landroid/view/PointerIcon;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    return-void
.end method

.method public static synthetic updateUnityCommandLineArguments$005(Lcom/unity3d/player/UnityPlayerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayerActivity;->updateUnityCommandLineArguments(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method GetUnityKeyCode(I)I
    .locals 3

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_0

    const/16 v1, 0x36

    if-gt p1, v1, :cond_0

    sub-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x61

    goto/16 :goto_2

    :cond_0
    const/16 v0, 0x8

    if-lt p1, v0, :cond_1

    const/16 v1, 0x10

    if-gt p1, v1, :cond_1

    sub-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x31

    goto/16 :goto_2

    :cond_1
    const/16 v1, 0x83

    if-lt p1, v1, :cond_2

    const/16 v2, 0x8e

    if-gt p1, v2, :cond_2

    sub-int/2addr p1, v1

    add-int/lit16 p1, p1, 0x11a

    goto/16 :goto_2

    :cond_2
    const/16 v1, 0x6f

    if-eq p1, v1, :cond_20

    const/4 v1, 0x4

    if-ne p1, v1, :cond_3

    goto/16 :goto_1

    :cond_3
    const/16 v1, 0x44

    if-ne p1, v1, :cond_4

    const/16 p1, 0x60

    goto/16 :goto_2

    :cond_4
    const/4 v1, 0x7

    if-ne p1, v1, :cond_5

    const/16 p1, 0x30

    goto/16 :goto_2

    :cond_5
    const/16 v1, 0x3e

    if-ne p1, v1, :cond_6

    const/16 p1, 0x20

    goto/16 :goto_2

    :cond_6
    const/16 v1, 0x45

    if-ne p1, v1, :cond_7

    const/16 p1, 0x2d

    goto/16 :goto_2

    :cond_7
    const/16 v1, 0x46

    const/16 v2, 0x3d

    if-ne p1, v1, :cond_8

    move p1, v2

    goto/16 :goto_2

    :cond_8
    const/16 v1, 0x43

    if-ne p1, v1, :cond_9

    :goto_0
    move p1, v0

    goto/16 :goto_2

    :cond_9
    const/16 v0, 0x70

    if-ne p1, v0, :cond_a

    const/16 p1, 0x7f

    goto/16 :goto_2

    :cond_a
    const/16 v0, 0x3b

    if-ne p1, v0, :cond_b

    const/16 p1, 0x130

    goto/16 :goto_2

    :cond_b
    const/16 v1, 0x3c

    if-ne p1, v1, :cond_c

    const/16 p1, 0x12f

    goto/16 :goto_2

    :cond_c
    const/16 v1, 0x42

    if-ne p1, v1, :cond_d

    const/16 p1, 0xd

    goto/16 :goto_2

    :cond_d
    const/16 v1, 0x16

    if-ne p1, v1, :cond_e

    const/16 p1, 0x113

    goto/16 :goto_2

    :cond_e
    const/16 v1, 0x15

    if-ne p1, v1, :cond_f

    const/16 p1, 0x114

    goto/16 :goto_2

    :cond_f
    const/16 v1, 0x13

    if-ne p1, v1, :cond_10

    const/16 p1, 0x111

    goto/16 :goto_2

    :cond_10
    const/16 v1, 0x14

    if-ne p1, v1, :cond_11

    const/16 p1, 0x112

    goto/16 :goto_2

    :cond_11
    const/16 v1, 0x37

    if-ne p1, v1, :cond_12

    const/16 p1, 0x2c

    goto/16 :goto_2

    :cond_12
    const/16 v1, 0x38

    if-ne p1, v1, :cond_13

    const/16 p1, 0x2e

    goto :goto_2

    :cond_13
    const/16 v1, 0x4c

    if-ne p1, v1, :cond_14

    const/16 p1, 0x2f

    goto :goto_2

    :cond_14
    const/16 v1, 0x39

    if-ne p1, v1, :cond_15

    const/16 p1, 0x134

    goto :goto_2

    :cond_15
    const/16 v1, 0x3a

    if-ne p1, v1, :cond_16

    const/16 p1, 0x133

    goto :goto_2

    :cond_16
    const/16 v1, 0x72

    if-ne p1, v1, :cond_17

    const/16 p1, 0x131

    goto :goto_2

    :cond_17
    const/16 v1, 0x71

    if-ne p1, v1, :cond_18

    const/16 p1, 0x132

    goto :goto_2

    :cond_18
    const/16 v1, 0x73

    if-ne p1, v1, :cond_19

    const/16 p1, 0x12d

    goto :goto_2

    :cond_19
    if-ne p1, v2, :cond_1a

    const/16 p1, 0x9

    goto :goto_2

    :cond_1a
    const/16 v1, 0x48

    if-ne p1, v1, :cond_1b

    const/16 p1, 0x5d

    goto :goto_2

    :cond_1b
    const/16 v1, 0x47

    if-ne p1, v1, :cond_1c

    const/16 p1, 0x5b

    goto :goto_2

    :cond_1c
    const/16 v1, 0x4b

    if-ne p1, v1, :cond_1d

    const/16 p1, 0x27

    goto :goto_2

    :cond_1d
    const/16 v1, 0x4a

    if-ne p1, v1, :cond_1e

    goto/16 :goto_0

    :cond_1e
    const/16 v0, 0x49

    if-ne p1, v0, :cond_1f

    const/16 p1, 0x5c

    goto :goto_2

    :cond_1f
    const/4 p1, 0x0

    goto :goto_2

    :cond_20
    :goto_1
    const/16 p1, 0x1b

    :goto_2
    return p1
.end method

.method public IsKeyPressed(I)Z
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->PressedStates:[Z

    aget-boolean p1, v0, p1

    return p1
.end method

.method public SetMouseCursorMode(I)V
    .locals 3

    .line 229
    iput p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseMode:I

    .line 231
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseInside:Z

    const/16 v1, 0x3e8

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 236
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    .line 241
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/4 v2, 0x0

    sget-object v2, Lcom/google/android/gms/signin/ky/MjET;->YmJUVOkUFLYvhD:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 243
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    goto :goto_0

    .line 247
    :cond_1
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    .line 253
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    goto :goto_0

    .line 258
    :cond_3
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public SetSurfaceFrameRate(F)V
    .locals 2

    .line 204
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 207
    :try_start_0
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getSurfaceView()Landroid/view/SurfaceView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 211
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 215
    invoke-virtual {v0, p1, v1}, Landroid/view/Surface;->setFrameRate(FI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SetSurfaceFrameRate:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UnityPlayerActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 193
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 196
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1

    .line 199
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 178
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 179
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->configurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    const v2, 0x2

    new-array v1, v2, [Ljava/lang/Object;

    const v2, 0x0

    aput-object p0, v1, v2

    const v2, 0x1

    aput-object p1, v1, v2

    sget-object v0, Landroidx/core/view/accessibility/Ua/PazBJS;->VnAFeahUeuPl:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-void
.end method

.method protected onDestroy()V
    .locals 6

    const v2, 0x1

    new-array v1, v2, [Ljava/lang/Object;

    const v2, 0x0

    aput-object p0, v1, v2

    sget-object v0, Landroidx/core/view/accessibility/Ua/PazBJS;->WLRtgPY:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-void
.end method

.method public onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 489
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    const/16 v2, 0x411

    .line 490
    invoke-virtual {p1, v2}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 492
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p1

    if-ne p1, v1, :cond_0

    return v1

    .line 497
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/16 v2, 0x9

    const/16 v3, 0x3e8

    if-eq p1, v2, :cond_2

    const/16 v1, 0xa

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 505
    :cond_1
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseInside:Z

    .line 506
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    goto :goto_0

    .line 500
    :cond_2
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    .line 501
    iput-boolean v1, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseInside:Z

    .line 502
    iget p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseMode:I

    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->SetMouseCursorMode(I)V

    .line 511
    :goto_0
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0, v0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 432
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->GetUnityKeyCode(I)I

    move-result p1

    if-eqz p1, :cond_0

    .line 435
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->PressedStates:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 438
    :cond_0
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 417
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->GetUnityKeyCode(I)I

    move-result p1

    if-eqz p1, :cond_0

    .line 420
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->PressedStates:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    .line 424
    :cond_0
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public onLowMemory()V
    .locals 1

    .line 161
    invoke-super {p0}, Landroid/app/Activity;->onLowMemory()V

    .line 162
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->lowMemory()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 117
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->setIntent(Landroid/content/Intent;)V

    .line 118
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->newIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 6

    const v2, 0x1

    new-array v1, v2, [Ljava/lang/Object;

    const v2, 0x0

    aput-object p0, v1, v2

    sget-object v0, Lcom/google/android/gms/drive/uRd/XBWMWPk;->XdsteaB:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-void
.end method

.method protected onResume()V
    .locals 6

    const v2, 0x1

    new-array v1, v2, [Ljava/lang/Object;

    const v2, 0x0

    aput-object p0, v1, v2

    sget-object v0, Landroidx/core/view/accessibility/Ua/PazBJS;->zLFUVlWw:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;->showSlogan()V

    return-void
.end method

.method private showSlogan()V
    .locals 3

    iget-boolean v2, p0, Lcom/unity3d/player/UnityPlayerActivity;->sloganShown:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/unity3d/player/UnityPlayerActivity;->sloganShown:Z

    const-string v0, "\u5192\u9669\u8005\uff0c\u5f00\u542f\u4f60\u7684\u6cf0\u62c9\u5f81\u9014\u5427\uff01"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

:cond_0

    return-void
.end method

.method protected onStart()V
    .locals 6

    const v2, 0x1

    new-array v1, v2, [Ljava/lang/Object;

    const v2, 0x0

    aput-object p0, v1, v2

    sget-object v0, Lcom/google/android/gms/nearby/uwb/TNj/SAInJpY;->eVdDdtdA:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-void
.end method

.method protected onStop()V
    .locals 6

    const v2, 0x1

    new-array v1, v2, [Ljava/lang/Object;

    const v2, 0x0

    aput-object p0, v1, v2

    sget-object v0, Lcom/google/android/gms/drive/uRd/XBWMWPk;->kdLhu:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 451
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/16 v1, 0x411

    .line 452
    invoke-virtual {p1, v1}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 454
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-nez v0, :cond_1

    .line 463
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result v1

    :cond_1
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0, v0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 168
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    const/16 v0, 0xf

    if-ne p1, v0, :cond_0

    .line 171
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->lowMemory()V

    :cond_0
    return-void
.end method

.method public onUnityPlayerQuitted()V
    .locals 0

    return-void
.end method

.method public onUnityPlayerUnloaded()V
    .locals 1

    const/4 v0, 0x1

    .line 104
    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayerActivity;->moveTaskToBack(Z)Z

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 185
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 186
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->windowFocusChanged(Z)V

    return-void
.end method

.method protected updateUnityCommandLineArguments(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method
