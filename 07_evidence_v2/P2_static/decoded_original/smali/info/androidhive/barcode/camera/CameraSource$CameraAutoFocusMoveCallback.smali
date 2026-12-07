.class Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;
.super Ljava/lang/Object;
.source "CameraSource.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusMoveCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CameraAutoFocusMoveCallback"
.end annotation


# instance fields
.field private mDelegate:Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;

.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSource;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;)V
    .locals 0

    .line 727
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p2, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$1;

    .line 727
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;)V

    return-void
.end method

.method static synthetic access$1602(Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;)Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;
    .param p1, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;

    .line 727
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;

    return-object p1
.end method


# virtual methods
.method public onAutoFocusMoving(ZLandroid/hardware/Camera;)V
    .locals 1
    .param p1, "start"    # Z
    .param p2, "camera"    # Landroid/hardware/Camera;

    .line 732
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;

    if-eqz v0, :cond_0

    .line 733
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;->onAutoFocusMoving(Z)V

    .line 735
    :cond_0
    return-void
.end method
