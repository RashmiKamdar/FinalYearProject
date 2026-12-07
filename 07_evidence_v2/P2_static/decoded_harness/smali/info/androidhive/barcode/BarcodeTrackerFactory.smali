.class Linfo/androidhive/barcode/BarcodeTrackerFactory;
.super Ljava/lang/Object;
.source "BarcodeTrackerFactory.java"

# interfaces
.implements Lcom/google/android/gms/vision/MultiProcessor$Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/vision/MultiProcessor$Factory<",
        "Lcom/google/android/gms/vision/barcode/Barcode;",
        ">;"
    }
.end annotation


# instance fields
.field private listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

.field private mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Linfo/androidhive/barcode/camera/GraphicOverlay<",
            "Linfo/androidhive/barcode/BarcodeGraphic;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Linfo/androidhive/barcode/camera/GraphicOverlay;Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;)V
    .locals 0
    .param p2, "listener"    # Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Linfo/androidhive/barcode/camera/GraphicOverlay<",
            "Linfo/androidhive/barcode/BarcodeGraphic;",
            ">;",
            "Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;",
            ")V"
        }
    .end annotation

    .line 32
    .local p1, "barcodeGraphicOverlay":Linfo/androidhive/barcode/camera/GraphicOverlay;, "Linfo/androidhive/barcode/camera/GraphicOverlay<Linfo/androidhive/barcode/BarcodeGraphic;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeTrackerFactory;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 34
    iput-object p2, p0, Linfo/androidhive/barcode/BarcodeTrackerFactory;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    .line 35
    return-void
.end method


# virtual methods
.method public create(Lcom/google/android/gms/vision/barcode/Barcode;)Lcom/google/android/gms/vision/Tracker;
    .locals 4
    .param p1, "barcode"    # Lcom/google/android/gms/vision/barcode/Barcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ")",
            "Lcom/google/android/gms/vision/Tracker<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Linfo/androidhive/barcode/BarcodeGraphic;

    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeTrackerFactory;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-direct {v0, v1}, Linfo/androidhive/barcode/BarcodeGraphic;-><init>(Linfo/androidhive/barcode/camera/GraphicOverlay;)V

    .line 40
    .local v0, "graphic":Linfo/androidhive/barcode/BarcodeGraphic;
    new-instance v1, Linfo/androidhive/barcode/BarcodeGraphicTracker;

    iget-object v2, p0, Linfo/androidhive/barcode/BarcodeTrackerFactory;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    iget-object v3, p0, Linfo/androidhive/barcode/BarcodeTrackerFactory;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    invoke-direct {v1, v2, v0, v3}, Linfo/androidhive/barcode/BarcodeGraphicTracker;-><init>(Linfo/androidhive/barcode/camera/GraphicOverlay;Linfo/androidhive/barcode/BarcodeGraphic;Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;)V

    return-object v1
.end method

.method public bridge synthetic create(Ljava/lang/Object;)Lcom/google/android/gms/vision/Tracker;
    .locals 0

    .line 28
    check-cast p1, Lcom/google/android/gms/vision/barcode/Barcode;

    invoke-virtual {p0, p1}, Linfo/androidhive/barcode/BarcodeTrackerFactory;->create(Lcom/google/android/gms/vision/barcode/Barcode;)Lcom/google/android/gms/vision/Tracker;

    move-result-object p1

    return-object p1
.end method
