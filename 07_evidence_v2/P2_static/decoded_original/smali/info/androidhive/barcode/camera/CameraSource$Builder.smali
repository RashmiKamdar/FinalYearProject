.class public Linfo/androidhive/barcode/camera/CameraSource$Builder;
.super Ljava/lang/Object;
.source "CameraSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

.field private final mDetector:Lcom/google/android/gms/vision/Detector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/vision/Detector<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/vision/Detector;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/google/android/gms/vision/Detector<",
            "*>;)V"
        }
    .end annotation

    .line 180
    .local p2, "detector":Lcom/google/android/gms/vision/Detector;, "Lcom/google/android/gms/vision/Detector<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    new-instance v0, Linfo/androidhive/barcode/camera/CameraSource;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Linfo/androidhive/barcode/camera/CameraSource;-><init>(Linfo/androidhive/barcode/camera/CameraSource$1;)V

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    .line 181
    if-eqz p1, :cond_1

    .line 184
    if-eqz p2, :cond_0

    .line 188
    iput-object p2, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mDetector:Lcom/google/android/gms/vision/Detector;

    .line 189
    invoke-static {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource;->access$102(Linfo/androidhive/barcode/camera/CameraSource;Landroid/content/Context;)Landroid/content/Context;

    .line 190
    return-void

    .line 185
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No detector supplied."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No context supplied."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public build()Linfo/androidhive/barcode/camera/CameraSource;
    .locals 4

    .line 249
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    new-instance v1, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mDetector:Lcom/google/android/gms/vision/Detector;

    invoke-direct {v1, v2, v3}, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;-><init>(Linfo/androidhive/barcode/camera/CameraSource;Lcom/google/android/gms/vision/Detector;)V

    invoke-static {v0, v1}, Linfo/androidhive/barcode/camera/CameraSource;->access$802(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;)Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    .line 250
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    return-object v0
.end method

.method public setFacing(I)Linfo/androidhive/barcode/camera/CameraSource$Builder;
    .locals 3
    .param p1, "facing"    # I

    .line 238
    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid camera: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 241
    :cond_1
    :goto_0
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource;->access$702(Linfo/androidhive/barcode/camera/CameraSource;I)I

    .line 242
    return-object p0
.end method

.method public setFlashMode(Ljava/lang/String;)Linfo/androidhive/barcode/camera/CameraSource$Builder;
    .locals 1
    .param p1, "mode"    # Ljava/lang/String;

    .line 210
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource;->access$402(Linfo/androidhive/barcode/camera/CameraSource;Ljava/lang/String;)Ljava/lang/String;

    .line 211
    return-object p0
.end method

.method public setFocusMode(Ljava/lang/String;)Linfo/androidhive/barcode/camera/CameraSource$Builder;
    .locals 1
    .param p1, "mode"    # Ljava/lang/String;

    .line 205
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource;->access$302(Linfo/androidhive/barcode/camera/CameraSource;Ljava/lang/String;)Ljava/lang/String;

    .line 206
    return-object p0
.end method

.method public setRequestedFps(F)Linfo/androidhive/barcode/camera/CameraSource$Builder;
    .locals 3
    .param p1, "fps"    # F

    .line 197
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_0

    .line 200
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource;->access$202(Linfo/androidhive/barcode/camera/CameraSource;F)F

    .line 201
    return-object p0

    .line 198
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid fps: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setRequestedPreviewSize(II)Linfo/androidhive/barcode/camera/CameraSource$Builder;
    .locals 4
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 224
    const v0, 0xf4240

    .line 225
    .local v0, "MAX":I
    if-lez p1, :cond_0

    const v1, 0xf4240

    if-gt p1, v1, :cond_0

    if-lez p2, :cond_0

    if-gt p2, v1, :cond_0

    .line 228
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v1, p1}, Linfo/androidhive/barcode/camera/CameraSource;->access$502(Linfo/androidhive/barcode/camera/CameraSource;I)I

    .line 229
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$Builder;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v1, p2}, Linfo/androidhive/barcode/camera/CameraSource;->access$602(Linfo/androidhive/barcode/camera/CameraSource;I)I

    .line 230
    return-object p0

    .line 226
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid preview size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
