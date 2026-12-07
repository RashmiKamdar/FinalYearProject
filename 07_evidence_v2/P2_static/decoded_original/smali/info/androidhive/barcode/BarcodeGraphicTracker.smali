.class Linfo/androidhive/barcode/BarcodeGraphicTracker;
.super Lcom/google/android/gms/vision/Tracker;
.source "BarcodeGraphicTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/vision/Tracker<",
        "Lcom/google/android/gms/vision/barcode/Barcode;",
        ">;"
    }
.end annotation


# instance fields
.field private listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

.field private mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

.field private mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Linfo/androidhive/barcode/camera/GraphicOverlay<",
            "Linfo/androidhive/barcode/BarcodeGraphic;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Linfo/androidhive/barcode/camera/GraphicOverlay;Linfo/androidhive/barcode/BarcodeGraphic;Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;)V
    .locals 0
    .param p2, "graphic"    # Linfo/androidhive/barcode/BarcodeGraphic;
    .param p3, "listener"    # Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Linfo/androidhive/barcode/camera/GraphicOverlay<",
            "Linfo/androidhive/barcode/BarcodeGraphic;",
            ">;",
            "Linfo/androidhive/barcode/BarcodeGraphic;",
            "Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;",
            ")V"
        }
    .end annotation

    .line 41
    .local p1, "overlay":Linfo/androidhive/barcode/camera/GraphicOverlay;, "Linfo/androidhive/barcode/camera/GraphicOverlay<Linfo/androidhive/barcode/BarcodeGraphic;>;"
    invoke-direct {p0}, Lcom/google/android/gms/vision/Tracker;-><init>()V

    .line 42
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 43
    iput-object p2, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

    .line 44
    iput-object p3, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    .line 45
    return-void
.end method

.method public static asList(Landroid/util/SparseArray;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/util/SparseArray<",
            "TC;>;)",
            "Ljava/util/List<",
            "TC;>;"
        }
    .end annotation

    .line 80
    .local p0, "sparseArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<TC;>;"
    if-nez p0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 81
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 82
    .local v0, "arrayList":Ljava/util/List;, "Ljava/util/List<TC;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 83
    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 84
    .end local v1    # "i":I
    :cond_1
    return-object v0
.end method


# virtual methods
.method public onDone()V
    .locals 2

    .line 103
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

    invoke-virtual {v0, v1}, Linfo/androidhive/barcode/camera/GraphicOverlay;->remove(Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;)V

    .line 104
    return-void
.end method

.method public onMissing(Lcom/google/android/gms/vision/Detector$Detections;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/vision/Detector$Detections<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;)V"
        }
    .end annotation

    .line 94
    .local p1, "detectionResults":Lcom/google/android/gms/vision/Detector$Detections;, "Lcom/google/android/gms/vision/Detector$Detections<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

    invoke-virtual {v0, v1}, Linfo/androidhive/barcode/camera/GraphicOverlay;->remove(Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;)V

    .line 95
    return-void
.end method

.method public onNewItem(ILcom/google/android/gms/vision/barcode/Barcode;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "item"    # Lcom/google/android/gms/vision/barcode/Barcode;

    .line 52
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

    invoke-virtual {v0, p1}, Linfo/androidhive/barcode/BarcodeGraphic;->setId(I)V

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "barcode detected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/google/android/gms/vision/barcode/Barcode;->displayValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", listener: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XX"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    if-eqz v0, :cond_0

    .line 56
    invoke-interface {v0, p2}, Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;->onScanned(Lcom/google/android/gms/vision/barcode/Barcode;)V

    .line 58
    :cond_0
    return-void
.end method

.method public bridge synthetic onNewItem(ILjava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p2, Lcom/google/android/gms/vision/barcode/Barcode;

    invoke-virtual {p0, p1, p2}, Linfo/androidhive/barcode/BarcodeGraphicTracker;->onNewItem(ILcom/google/android/gms/vision/barcode/Barcode;)V

    return-void
.end method

.method public onUpdate(Lcom/google/android/gms/vision/Detector$Detections;Lcom/google/android/gms/vision/barcode/Barcode;)V
    .locals 3
    .param p2, "item"    # Lcom/google/android/gms/vision/barcode/Barcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/vision/Detector$Detections<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ")V"
        }
    .end annotation

    .line 65
    .local p1, "detectionResults":Lcom/google/android/gms/vision/Detector$Detections;, "Lcom/google/android/gms/vision/Detector$Detections<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

    invoke-virtual {v0, v1}, Linfo/androidhive/barcode/camera/GraphicOverlay;->add(Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;)V

    .line 66
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->mGraphic:Linfo/androidhive/barcode/BarcodeGraphic;

    invoke-virtual {v0, p2}, Linfo/androidhive/barcode/BarcodeGraphic;->updateItem(Lcom/google/android/gms/vision/barcode/Barcode;)V

    .line 68
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/google/android/gms/vision/Detector$Detections;->getDetectedItems()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 69
    const-string v0, "XX"

    const-string v1, "Multiple items detected"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/google/android/gms/vision/Detector$Detections;->getDetectedItems()Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p1}, Lcom/google/android/gms/vision/Detector$Detections;->getDetectedItems()Landroid/util/SparseArray;

    move-result-object v0

    invoke-static {v0}, Linfo/androidhive/barcode/BarcodeGraphicTracker;->asList(Landroid/util/SparseArray;)Ljava/util/List;

    move-result-object v0

    .line 74
    .local v0, "barcodes":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphicTracker;->listener:Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;

    invoke-interface {v1, v0}, Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;->onScannedMultiple(Ljava/util/List;)V

    .line 77
    .end local v0    # "barcodes":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    :cond_0
    return-void
.end method

.method public bridge synthetic onUpdate(Lcom/google/android/gms/vision/Detector$Detections;Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p2, Lcom/google/android/gms/vision/barcode/Barcode;

    invoke-virtual {p0, p1, p2}, Linfo/androidhive/barcode/BarcodeGraphicTracker;->onUpdate(Lcom/google/android/gms/vision/Detector$Detections;Lcom/google/android/gms/vision/barcode/Barcode;)V

    return-void
.end method
