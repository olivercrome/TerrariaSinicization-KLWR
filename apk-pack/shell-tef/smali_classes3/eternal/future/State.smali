.class public Leternal/future/State;
.super Ljava/lang/Object;
.source "State.java"


# static fields
.field public static Bypass:Z

.field public static EFMod:Ljava/io/File;

.field public static EFModLoader:Ljava/io/File;

.field public static EFModLoader_external:Ljava/io/File;

.field public static EFMod_c:Ljava/lang/String;

.field public static EFMod_external:Ljava/io/File;

.field public static ManagerPackName:Ljava/lang/String;

.field public static Mode:I

.field public static Modx:Ljava/io/File;

.field public static Modx_external:Ljava/io/File;

.field public static gameActivity:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    const/4 v0, 0x0

    sput v0, Leternal/future/State;->Mode:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
