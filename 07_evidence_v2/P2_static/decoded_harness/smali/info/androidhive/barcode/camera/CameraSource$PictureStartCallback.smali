.class Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;
.super Ljava/lang/Object;
.source "CameraSource.java"

# interfaces
.implements Landroid/hardware/Camera$ShutterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PictureStartCallback"
.end annotation


# instance fields
.field private mDelegate:Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;

.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSource;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;)V
    .locals 0

    .line 678
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p2, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$1;

    .line 678
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;)V

    return-void
.end method

.method static synthetic access$1002(Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;)Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;
    .param p1, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;

    .line 678
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;

    return-object p1
.end method


# virtual methods
.method public onShutter()V
    .locals 1

    .line 683
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;

    if-eqz v0, :cond_0

    .line 684
    invoke-interface {v0}, Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;->onShutter()V

    .line 686
    :cond_0
    return-void
.end method
