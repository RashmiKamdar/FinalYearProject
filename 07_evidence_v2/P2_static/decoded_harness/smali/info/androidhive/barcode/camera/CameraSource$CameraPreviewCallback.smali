.class Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;
.super Ljava/lang/Object;
.source "CameraSource.java"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CameraPreviewCallback"
.end annotation


# instance fields
.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSource;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;)V
    .locals 0

    .line 1062
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p2, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$1;

    .line 1062
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;)V

    return-void
.end method


# virtual methods
.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "camera"    # Landroid/hardware/Camera;

    .line 1065
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0}, Linfo/androidhive/barcode/camera/CameraSource;->access$800(Linfo/androidhive/barcode/camera/CameraSource;)Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->setNextFrame([BLandroid/hardware/Camera;)V

    .line 1066
    return-void
.end method
