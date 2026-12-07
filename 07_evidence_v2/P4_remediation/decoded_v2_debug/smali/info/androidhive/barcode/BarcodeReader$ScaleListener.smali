.class Linfo/androidhive/barcode/BarcodeReader$ScaleListener;
.super Ljava/lang/Object;
.source "BarcodeReader.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/BarcodeReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScaleListener"
.end annotation


# instance fields
.field final synthetic this$0:Linfo/androidhive/barcode/BarcodeReader;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/BarcodeReader;)V
    .locals 0

    .line 475
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader$ScaleListener;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/BarcodeReader;Linfo/androidhive/barcode/BarcodeReader$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/BarcodeReader;
    .param p2, "x1"    # Linfo/androidhive/barcode/BarcodeReader$1;

    .line 475
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/BarcodeReader$ScaleListener;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 1
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .line 492
    const/4 v0, 0x0

    return v0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 1
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .line 509
    const/4 v0, 0x1

    return v0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 2
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .line 525
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader$ScaleListener;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-static {v0}, Linfo/androidhive/barcode/BarcodeReader;->access$500(Linfo/androidhive/barcode/BarcodeReader;)Linfo/androidhive/barcode/camera/CameraSource;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v1

    invoke-virtual {v0, v1}, Linfo/androidhive/barcode/camera/CameraSource;->doZoom(F)I

    .line 526
    return-void
.end method
