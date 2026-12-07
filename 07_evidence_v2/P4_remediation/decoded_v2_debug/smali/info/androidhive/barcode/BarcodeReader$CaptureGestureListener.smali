.class Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "BarcodeReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/BarcodeReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CaptureGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Linfo/androidhive/barcode/BarcodeReader;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/BarcodeReader;)V
    .locals 0

    .line 468
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/BarcodeReader;Linfo/androidhive/barcode/BarcodeReader$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/BarcodeReader;
    .param p2, "x1"    # Linfo/androidhive/barcode/BarcodeReader$1;

    .line 468
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    return-void
.end method


# virtual methods
.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 471
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-static {v0, v1, v2}, Linfo/androidhive/barcode/BarcodeReader;->access$400(Linfo/androidhive/barcode/BarcodeReader;FF)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
