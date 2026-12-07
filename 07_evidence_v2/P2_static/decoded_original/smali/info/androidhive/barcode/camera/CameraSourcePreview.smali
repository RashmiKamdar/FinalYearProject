.class public Linfo/androidhive/barcode/camera/CameraSourcePreview;
.super Landroid/view/ViewGroup;
.source "CameraSourcePreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CameraSourcePreview"


# instance fields
.field private mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

.field private mContext:Landroid/content/Context;

.field private mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

.field private mStartRequested:Z

.field private mSurfaceAvailable:Z

.field private mSurfaceView:Landroid/view/SurfaceView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mContext:Landroid/content/Context;

    .line 47
    const/4 v0, 0x0

    iput-boolean v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mStartRequested:Z

    .line 48
    iput-boolean v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mSurfaceAvailable:Z

    .line 50
    new-instance v0, Landroid/view/SurfaceView;

    invoke-direct {v0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mSurfaceView:Landroid/view/SurfaceView;

    .line 51
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    new-instance v1, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSourcePreview;Linfo/androidhive/barcode/camera/CameraSourcePreview$1;)V

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 52
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0, v0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->addView(Landroid/view/View;)V

    .line 53
    return-void
.end method

.method static synthetic access$102(Linfo/androidhive/barcode/camera/CameraSourcePreview;Z)Z
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSourcePreview;
    .param p1, "x1"    # Z

    .line 33
    iput-boolean p1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mSurfaceAvailable:Z

    return p1
.end method

.method static synthetic access$200(Linfo/androidhive/barcode/camera/CameraSourcePreview;)V
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSourcePreview;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->startIfReady()V

    return-void
.end method

.method private isPortraitMode()Z
    .locals 4

    .line 225
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    .line 226
    .local v0, "orientation":I
    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 227
    return v1

    .line 229
    :cond_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 230
    return v2

    .line 233
    :cond_1
    const-string v2, "CameraSourcePreview"

    const-string v3, "isPortraitMode returning false by default"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    return v1
.end method

.method private startIfReady()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 90
    iget-boolean v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mStartRequested:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mSurfaceAvailable:Z

    if-eqz v0, :cond_2

    .line 91
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Linfo/androidhive/barcode/camera/CameraSource;->start(Landroid/view/SurfaceHolder;)Linfo/androidhive/barcode/camera/CameraSource;

    .line 92
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    if-eqz v0, :cond_1

    .line 93
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/CameraSource;->getPreviewSize()Lcom/google/android/gms/common/images/Size;

    move-result-object v0

    .line 94
    .local v0, "size":Lcom/google/android/gms/common/images/Size;
    invoke-virtual {v0}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 95
    .local v1, "min":I
    invoke-virtual {v0}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 96
    .local v2, "max":I
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->isPortraitMode()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 99
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    iget-object v4, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-virtual {v4}, Linfo/androidhive/barcode/camera/CameraSource;->getCameraFacing()I

    move-result v4

    invoke-virtual {v3, v1, v2, v4}, Linfo/androidhive/barcode/camera/GraphicOverlay;->setCameraInfo(III)V

    goto :goto_0

    .line 101
    :cond_0
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    iget-object v4, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-virtual {v4}, Linfo/androidhive/barcode/camera/CameraSource;->getCameraFacing()I

    move-result v4

    invoke-virtual {v3, v2, v1, v4}, Linfo/androidhive/barcode/camera/GraphicOverlay;->setCameraInfo(III)V

    .line 103
    :goto_0
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v3}, Linfo/androidhive/barcode/camera/GraphicOverlay;->clear()V

    .line 105
    .end local v0    # "size":Lcom/google/android/gms/common/images/Size;
    .end local v1    # "min":I
    .end local v2    # "max":I
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mStartRequested:Z

    .line 107
    :cond_2
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 10
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 135
    const-string v0, "CameraSourcePreview"

    invoke-virtual {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->getWidth()I

    move-result v1

    .line 136
    .local v1, "width":I
    invoke-virtual {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->getHeight()I

    move-result v2

    .line 138
    .local v2, "height":I
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    if-eqz v3, :cond_0

    .line 139
    invoke-virtual {v3}, Linfo/androidhive/barcode/camera/CameraSource;->getPreviewSize()Lcom/google/android/gms/common/images/Size;

    move-result-object v3

    .line 140
    .local v3, "size":Lcom/google/android/gms/common/images/Size;
    if-eqz v3, :cond_0

    .line 141
    invoke-virtual {v3}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v1

    .line 142
    invoke-virtual {v3}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v2

    .line 146
    .end local v3    # "size":Lcom/google/android/gms/common/images/Size;
    :cond_0
    sub-int v3, p4, p2

    .line 147
    .local v3, "layoutWidth":I
    sub-int v4, p5, p3

    .line 150
    .local v4, "layoutHeight":I
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->isPortraitMode()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 151
    move v5, v1

    .line 153
    .local v5, "tmp":I
    move v1, v2

    .line 154
    move v2, v5

    .line 157
    .end local v5    # "tmp":I
    :cond_1
    move v5, v3

    .line 158
    .local v5, "childWidth":I
    int-to-float v6, v3

    int-to-float v7, v1

    div-float/2addr v6, v7

    int-to-float v7, v2

    mul-float v6, v6, v7

    float-to-int v6, v6

    .line 160
    .local v6, "childHeight":I
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->isPortraitMode()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 161
    move v6, v4

    .line 162
    int-to-float v7, v4

    int-to-float v8, v2

    div-float/2addr v7, v8

    int-to-float v8, v1

    mul-float v7, v7, v8

    float-to-int v5, v7

    .line 165
    :cond_2
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->getChildCount()I

    move-result v8

    if-ge v7, v8, :cond_3

    .line 166
    invoke-virtual {p0, v7}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v9, v9, v5, v6}, Landroid/view/View;->layout(IIII)V

    .line 165
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 170
    .end local v7    # "i":I
    :cond_3
    :try_start_0
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->startIfReady()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    :goto_1
    goto :goto_2

    .line 173
    :catch_0
    move-exception v7

    .line 174
    .local v7, "e":Ljava/io/IOException;
    const-string v8, "Could not start camera source."

    invoke-static {v0, v8, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 171
    .end local v7    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v7

    .line 172
    .local v7, "se":Ljava/lang/SecurityException;
    const-string v8, "Do not have permission to start the camera"

    invoke-static {v0, v8, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v7    # "se":Ljava/lang/SecurityException;
    goto :goto_1

    .line 176
    :goto_2
    return-void
.end method

.method public release()V
    .locals 1

    .line 82
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/CameraSource;->release()V

    .line 84
    const/4 v0, 0x0

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    .line 86
    :cond_0
    return-void
.end method

.method public start(Linfo/androidhive/barcode/camera/CameraSource;)V
    .locals 1
    .param p1, "cameraSource"    # Linfo/androidhive/barcode/camera/CameraSource;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 57
    if-nez p1, :cond_0

    .line 58
    invoke-virtual {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->stop()V

    .line 61
    :cond_0
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    .line 63
    if-eqz p1, :cond_1

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mStartRequested:Z

    .line 65
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->startIfReady()V

    .line 67
    :cond_1
    return-void
.end method

.method public start(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/GraphicOverlay;)V
    .locals 0
    .param p1, "cameraSource"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p2, "overlay"    # Linfo/androidhive/barcode/camera/GraphicOverlay;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 71
    iput-object p2, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 72
    invoke-virtual {p0, p1}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->start(Linfo/androidhive/barcode/camera/CameraSource;)V

    .line 73
    return-void
.end method

.method public stop()V
    .locals 1

    .line 76
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/CameraSource;->stop()V

    .line 79
    :cond_0
    return-void
.end method
