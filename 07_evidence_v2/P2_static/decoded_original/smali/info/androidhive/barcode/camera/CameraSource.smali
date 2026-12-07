.class public Linfo/androidhive/barcode/camera/CameraSource;
.super Ljava/lang/Object;
.source "CameraSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;,
        Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$SizePair;,
        Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;,
        Linfo/androidhive/barcode/camera/CameraSource$Builder;
    }
.end annotation


# static fields
.field private static final ASPECT_RATIO_TOLERANCE:F = 0.01f

.field public static final CAMERA_FACING_BACK:I = 0x0

.field public static final CAMERA_FACING_FRONT:I = 0x1

.field private static final DUMMY_TEXTURE_NAME:I = 0x64

.field private static final TAG:Ljava/lang/String; = "OpenCameraSource"


# instance fields
.field private mBytesToByteBuffer:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "[B",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mCamera:Landroid/hardware/Camera;

.field private final mCameraLock:Ljava/lang/Object;

.field private mContext:Landroid/content/Context;

.field private mDummySurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mDummySurfaceView:Landroid/view/SurfaceView;

.field private mFacing:I

.field private mFlashMode:Ljava/lang/String;

.field private mFocusMode:Ljava/lang/String;

.field private mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

.field private mPreviewSize:Lcom/google/android/gms/common/images/Size;

.field private mProcessingThread:Ljava/lang/Thread;

.field private mRequestedFps:F

.field private mRequestedPreviewHeight:I

.field private mRequestedPreviewWidth:I

.field private mRotation:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 672
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    .line 125
    const/4 v0, 0x0

    iput v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFacing:I

    .line 137
    const/high16 v0, 0x41f00000    # 30.0f

    iput v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedFps:F

    .line 138
    const/16 v0, 0x400

    iput v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedPreviewWidth:I

    .line 139
    const/16 v0, 0x300

    iput v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedPreviewHeight:I

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    .line 143
    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    .line 163
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mBytesToByteBuffer:Ljava/util/Map;

    .line 673
    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSource$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSource$1;

    .line 74
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSource;-><init>()V

    return-void
.end method

.method static synthetic access$102(Linfo/androidhive/barcode/camera/CameraSource;Landroid/content/Context;)Landroid/content/Context;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # Landroid/content/Context;

    .line 74
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mContext:Landroid/content/Context;

    return-object p1
.end method

.method static synthetic access$1700(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1800(Linfo/androidhive/barcode/camera/CameraSource;)Landroid/hardware/Camera;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    return-object v0
.end method

.method static synthetic access$2000(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/lang/Thread;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$202(Linfo/androidhive/barcode/camera/CameraSource;F)F
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # F

    .line 74
    iput p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedFps:F

    return p1
.end method

.method static synthetic access$2100(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mBytesToByteBuffer:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$2200(Linfo/androidhive/barcode/camera/CameraSource;)I
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRotation:I

    return v0
.end method

.method static synthetic access$2300(Linfo/androidhive/barcode/camera/CameraSource;)Lcom/google/android/gms/common/images/Size;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    return-object v0
.end method

.method static synthetic access$302(Linfo/androidhive/barcode/camera/CameraSource;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # Ljava/lang/String;

    .line 74
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Linfo/androidhive/barcode/camera/CameraSource;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # Ljava/lang/String;

    .line 74
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Linfo/androidhive/barcode/camera/CameraSource;I)I
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # I

    .line 74
    iput p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedPreviewWidth:I

    return p1
.end method

.method static synthetic access$602(Linfo/androidhive/barcode/camera/CameraSource;I)I
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # I

    .line 74
    iput p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedPreviewHeight:I

    return p1
.end method

.method static synthetic access$702(Linfo/androidhive/barcode/camera/CameraSource;I)I
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # I

    .line 74
    iput p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFacing:I

    return p1
.end method

.method static synthetic access$800(Linfo/androidhive/barcode/camera/CameraSource;)Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;

    .line 74
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    return-object v0
.end method

.method static synthetic access$802(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;)Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p1, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    .line 74
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    return-object p1
.end method

.method private createCamera()Landroid/hardware/Camera;
    .locals 10

    .line 745
    iget v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFacing:I

    invoke-static {v0}, Linfo/androidhive/barcode/camera/CameraSource;->getIdForRequestedCamera(I)I

    move-result v0

    .line 746
    .local v0, "requestedCameraId":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    .line 749
    invoke-static {v0}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v1

    .line 751
    .local v1, "camera":Landroid/hardware/Camera;
    iget v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedPreviewWidth:I

    iget v3, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedPreviewHeight:I

    invoke-static {v1, v2, v3}, Linfo/androidhive/barcode/camera/CameraSource;->selectSizePair(Landroid/hardware/Camera;II)Linfo/androidhive/barcode/camera/CameraSource$SizePair;

    move-result-object v2

    .line 752
    .local v2, "sizePair":Linfo/androidhive/barcode/camera/CameraSource$SizePair;
    if-eqz v2, :cond_6

    .line 755
    invoke-virtual {v2}, Linfo/androidhive/barcode/camera/CameraSource$SizePair;->pictureSize()Lcom/google/android/gms/common/images/Size;

    move-result-object v3

    .line 756
    .local v3, "pictureSize":Lcom/google/android/gms/common/images/Size;
    invoke-virtual {v2}, Linfo/androidhive/barcode/camera/CameraSource$SizePair;->previewSize()Lcom/google/android/gms/common/images/Size;

    move-result-object v4

    iput-object v4, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    .line 758
    iget v4, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRequestedFps:F

    invoke-direct {p0, v1, v4}, Linfo/androidhive/barcode/camera/CameraSource;->selectPreviewFpsRange(Landroid/hardware/Camera;F)[I

    move-result-object v4

    .line 759
    .local v4, "previewFpsRange":[I
    if-eqz v4, :cond_5

    .line 763
    invoke-virtual {v1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v5

    .line 765
    .local v5, "parameters":Landroid/hardware/Camera$Parameters;
    if-eqz v3, :cond_0

    .line 766
    invoke-virtual {v3}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v6

    invoke-virtual {v3}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Landroid/hardware/Camera$Parameters;->setPictureSize(II)V

    .line 769
    :cond_0
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    invoke-virtual {v6}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v6

    iget-object v7, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    invoke-virtual {v7}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 770
    const/4 v6, 0x0

    aget v6, v4, v6

    const/4 v7, 0x1

    aget v7, v4, v7

    invoke-virtual {v5, v6, v7}, Landroid/hardware/Camera$Parameters;->setPreviewFpsRange(II)V

    .line 773
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V

    .line 775
    invoke-direct {p0, v1, v5, v0}, Linfo/androidhive/barcode/camera/CameraSource;->setRotation(Landroid/hardware/Camera;Landroid/hardware/Camera$Parameters;I)V

    .line 777
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    const-string v7, " is not supported on this device."

    const-string v8, "OpenCameraSource"

    if-eqz v6, :cond_2

    .line 778
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v6

    iget-object v9, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    invoke-interface {v6, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 780
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    goto :goto_0

    .line 782
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Camera focus mode: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v9, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    :cond_2
    :goto_0
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getFocusMode()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    .line 789
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    if-eqz v6, :cond_4

    .line 790
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getSupportedFlashModes()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 791
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getSupportedFlashModes()Ljava/util/List;

    move-result-object v6

    iget-object v9, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    invoke-interface {v6, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 793
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    goto :goto_1

    .line 795
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Camera flash mode: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v9, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    :cond_4
    :goto_1
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getFlashMode()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    .line 803
    invoke-virtual {v1, v5}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 810
    new-instance v6, Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;

    const/4 v7, 0x0

    invoke-direct {v6, p0, v7}, Linfo/androidhive/barcode/camera/CameraSource$CameraPreviewCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V

    invoke-virtual {v1, v6}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    .line 811
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    invoke-direct {p0, v6}, Linfo/androidhive/barcode/camera/CameraSource;->createPreviewBuffer(Lcom/google/android/gms/common/images/Size;)[B

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 812
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    invoke-direct {p0, v6}, Linfo/androidhive/barcode/camera/CameraSource;->createPreviewBuffer(Lcom/google/android/gms/common/images/Size;)[B

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 813
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    invoke-direct {p0, v6}, Linfo/androidhive/barcode/camera/CameraSource;->createPreviewBuffer(Lcom/google/android/gms/common/images/Size;)[B

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 814
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    invoke-direct {p0, v6}, Linfo/androidhive/barcode/camera/CameraSource;->createPreviewBuffer(Lcom/google/android/gms/common/images/Size;)[B

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 816
    return-object v1

    .line 760
    .end local v5    # "parameters":Landroid/hardware/Camera$Parameters;
    :cond_5
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v6, "Could not find suitable preview frames per second range."

    invoke-direct {v5, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 753
    .end local v3    # "pictureSize":Lcom/google/android/gms/common/images/Size;
    .end local v4    # "previewFpsRange":[I
    :cond_6
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Could not find suitable preview size."

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 747
    .end local v1    # "camera":Landroid/hardware/Camera;
    .end local v2    # "sizePair":Linfo/androidhive/barcode/camera/CameraSource$SizePair;
    :cond_7
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Could not find requested camera."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private createPreviewBuffer(Lcom/google/android/gms/common/images/Size;)[B
    .locals 8
    .param p1, "previewSize"    # Lcom/google/android/gms/common/images/Size;

    .line 1033
    const/16 v0, 0x11

    invoke-static {v0}, Landroid/graphics/ImageFormat;->getBitsPerPixel(I)I

    move-result v0

    .line 1034
    .local v0, "bitsPerPixel":I
    invoke-virtual {p1}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v2

    mul-int v1, v1, v2

    mul-int v1, v1, v0

    int-to-long v1, v1

    .line 1035
    .local v1, "sizeInBits":J
    long-to-double v3, v1

    const-wide/high16 v5, 0x4020000000000000L    # 8.0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    add-int/lit8 v3, v3, 0x1

    .line 1043
    .local v3, "bufferSize":I
    new-array v4, v3, [B

    .line 1044
    .local v4, "byteArray":[B
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 1045
    .local v5, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    if-ne v6, v4, :cond_0

    .line 1051
    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mBytesToByteBuffer:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1052
    return-object v4

    .line 1048
    :cond_0
    new-instance v6, Ljava/lang/IllegalStateException;

    const-string v7, "Failed to create valid buffer for camera source."

    invoke-direct {v6, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method private static generateValidPreviewSizeList(Landroid/hardware/Camera;)Ljava/util/List;
    .locals 12
    .param p0, "camera"    # Landroid/hardware/Camera;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/Camera;",
            ")",
            "Ljava/util/List<",
            "Linfo/androidhive/barcode/camera/CameraSource$SizePair;",
            ">;"
        }
    .end annotation

    .line 909
    invoke-virtual {p0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 910
    .local v0, "parameters":Landroid/hardware/Camera$Parameters;
    nop

    .line 911
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v1

    .line 912
    .local v1, "supportedPreviewSizes":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Size;>;"
    nop

    .line 913
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPictureSizes()Ljava/util/List;

    move-result-object v2

    .line 914
    .local v2, "supportedPictureSizes":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Size;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 915
    .local v3, "validPreviewSizes":Ljava/util/List;, "Ljava/util/List<Linfo/androidhive/barcode/camera/CameraSource$SizePair;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/Camera$Size;

    .line 916
    .local v5, "previewSize":Landroid/hardware/Camera$Size;
    iget v6, v5, Landroid/hardware/Camera$Size;->width:I

    int-to-float v6, v6

    iget v7, v5, Landroid/hardware/Camera$Size;->height:I

    int-to-float v7, v7

    div-float/2addr v6, v7

    .line 921
    .local v6, "previewAspectRatio":F
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/Camera$Size;

    .line 922
    .local v8, "pictureSize":Landroid/hardware/Camera$Size;
    iget v9, v8, Landroid/hardware/Camera$Size;->width:I

    int-to-float v9, v9

    iget v10, v8, Landroid/hardware/Camera$Size;->height:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 923
    .local v9, "pictureAspectRatio":F
    sub-float v10, v6, v9

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x3c23d70a    # 0.01f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_0

    .line 924
    new-instance v7, Linfo/androidhive/barcode/camera/CameraSource$SizePair;

    invoke-direct {v7, v5, v8}, Linfo/androidhive/barcode/camera/CameraSource$SizePair;-><init>(Landroid/hardware/Camera$Size;Landroid/hardware/Camera$Size;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 925
    goto :goto_2

    .line 927
    .end local v8    # "pictureSize":Landroid/hardware/Camera$Size;
    .end local v9    # "pictureAspectRatio":F
    :cond_0
    goto :goto_1

    .line 928
    .end local v5    # "previewSize":Landroid/hardware/Camera$Size;
    .end local v6    # "previewAspectRatio":F
    :cond_1
    :goto_2
    goto :goto_0

    .line 933
    :cond_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_3

    .line 934
    const-string v4, "OpenCameraSource"

    const-string v5, "No preview sizes have a corresponding same-aspect-ratio picture size"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/Camera$Size;

    .line 937
    .restart local v5    # "previewSize":Landroid/hardware/Camera$Size;
    new-instance v6, Linfo/androidhive/barcode/camera/CameraSource$SizePair;

    const/4 v7, 0x0

    invoke-direct {v6, v5, v7}, Linfo/androidhive/barcode/camera/CameraSource$SizePair;-><init>(Landroid/hardware/Camera$Size;Landroid/hardware/Camera$Size;)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 938
    .end local v5    # "previewSize":Landroid/hardware/Camera$Size;
    goto :goto_3

    .line 941
    :cond_3
    return-object v3
.end method

.method private static getIdForRequestedCamera(I)I
    .locals 3
    .param p0, "facing"    # I

    .line 826
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 827
    .local v0, "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 828
    invoke-static {v1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 829
    iget v2, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v2, p0, :cond_0

    .line 830
    return v1

    .line 827
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 833
    .end local v1    # "i":I
    :cond_1
    const/4 v1, -0x1

    return v1
.end method

.method private selectPreviewFpsRange(Landroid/hardware/Camera;F)[I
    .locals 10
    .param p1, "camera"    # Landroid/hardware/Camera;
    .param p2, "desiredPreviewFps"    # F

    .line 955
    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 962
    .local v0, "desiredPreviewFpsScaled":I
    const/4 v1, 0x0

    .line 963
    .local v1, "selectedFpsRange":[I
    const v2, 0x7fffffff

    .line 964
    .local v2, "minDiff":I
    invoke-virtual {p1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v3

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFpsRange()Ljava/util/List;

    move-result-object v3

    .line 965
    .local v3, "previewFpsRangeList":Ljava/util/List;, "Ljava/util/List<[I>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    .line 966
    .local v5, "range":[I
    const/4 v6, 0x0

    aget v6, v5, v6

    sub-int v6, v0, v6

    .line 967
    .local v6, "deltaMin":I
    const/4 v7, 0x1

    aget v7, v5, v7

    sub-int v7, v0, v7

    .line 968
    .local v7, "deltaMax":I
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v9

    add-int/2addr v8, v9

    .line 969
    .local v8, "diff":I
    if-ge v8, v2, :cond_0

    .line 970
    move-object v1, v5

    .line 971
    move v2, v8

    .line 973
    .end local v5    # "range":[I
    .end local v6    # "deltaMin":I
    .end local v7    # "deltaMax":I
    .end local v8    # "diff":I
    :cond_0
    goto :goto_0

    .line 974
    :cond_1
    return-object v1
.end method

.method private static selectSizePair(Landroid/hardware/Camera;II)Linfo/androidhive/barcode/camera/CameraSource$SizePair;
    .locals 8
    .param p0, "camera"    # Landroid/hardware/Camera;
    .param p1, "desiredWidth"    # I
    .param p2, "desiredHeight"    # I

    .line 850
    invoke-static {p0}, Linfo/androidhive/barcode/camera/CameraSource;->generateValidPreviewSizeList(Landroid/hardware/Camera;)Ljava/util/List;

    move-result-object v0

    .line 856
    .local v0, "validPreviewSizes":Ljava/util/List;, "Ljava/util/List<Linfo/androidhive/barcode/camera/CameraSource$SizePair;>;"
    const/4 v1, 0x0

    .line 857
    .local v1, "selectedPair":Linfo/androidhive/barcode/camera/CameraSource$SizePair;
    const v2, 0x7fffffff

    .line 858
    .local v2, "minDiff":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Linfo/androidhive/barcode/camera/CameraSource$SizePair;

    .line 859
    .local v4, "sizePair":Linfo/androidhive/barcode/camera/CameraSource$SizePair;
    invoke-virtual {v4}, Linfo/androidhive/barcode/camera/CameraSource$SizePair;->previewSize()Lcom/google/android/gms/common/images/Size;

    move-result-object v5

    .line 860
    .local v5, "size":Lcom/google/android/gms/common/images/Size;
    invoke-virtual {v5}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v6

    sub-int/2addr v6, p1

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 861
    invoke-virtual {v5}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v7

    sub-int/2addr v7, p2

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    add-int/2addr v6, v7

    .line 862
    .local v6, "diff":I
    if-ge v6, v2, :cond_0

    .line 863
    move-object v1, v4

    .line 864
    move v2, v6

    .line 866
    .end local v4    # "sizePair":Linfo/androidhive/barcode/camera/CameraSource$SizePair;
    .end local v5    # "size":Lcom/google/android/gms/common/images/Size;
    .end local v6    # "diff":I
    :cond_0
    goto :goto_0

    .line 868
    :cond_1
    return-object v1
.end method

.method private setRotation(Landroid/hardware/Camera;Landroid/hardware/Camera$Parameters;I)V
    .locals 7
    .param p1, "camera"    # Landroid/hardware/Camera;
    .param p2, "parameters"    # Landroid/hardware/Camera$Parameters;
    .param p3, "cameraId"    # I

    .line 985
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mContext:Landroid/content/Context;

    .line 986
    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 987
    .local v0, "windowManager":Landroid/view/WindowManager;
    const/4 v1, 0x0

    .line 988
    .local v1, "degrees":I
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    .line 989
    .local v2, "rotation":I
    packed-switch v2, :pswitch_data_0

    .line 1003
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bad rotation value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "OpenCameraSource"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1000
    :pswitch_0
    const/16 v1, 0x10e

    .line 1001
    goto :goto_0

    .line 997
    :pswitch_1
    const/16 v1, 0xb4

    .line 998
    goto :goto_0

    .line 994
    :pswitch_2
    const/16 v1, 0x5a

    .line 995
    goto :goto_0

    .line 991
    :pswitch_3
    const/4 v1, 0x0

    .line 992
    nop

    .line 1006
    :goto_0
    new-instance v3, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v3}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 1007
    .local v3, "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    invoke-static {p3, v3}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 1011
    iget v4, v3, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    .line 1012
    iget v4, v3, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/2addr v4, v1

    rem-int/lit16 v4, v4, 0x168

    .line 1013
    .local v4, "angle":I
    rsub-int v5, v4, 0x168

    rem-int/lit16 v5, v5, 0x168

    .local v5, "displayAngle":I
    goto :goto_1

    .line 1015
    .end local v4    # "angle":I
    .end local v5    # "displayAngle":I
    :cond_0
    iget v4, v3, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr v4, v1

    add-int/lit16 v4, v4, 0x168

    rem-int/lit16 v4, v4, 0x168

    .line 1016
    .restart local v4    # "angle":I
    move v5, v4

    .line 1020
    .restart local v5    # "displayAngle":I
    :goto_1
    div-int/lit8 v6, v4, 0x5a

    iput v6, p0, Linfo/androidhive/barcode/camera/CameraSource;->mRotation:I

    .line 1022
    invoke-virtual {p1, v5}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 1023
    invoke-virtual {p2, v4}, Landroid/hardware/Camera$Parameters;->setRotation(I)V

    .line 1024
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public autoFocus(Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;)V
    .locals 4
    .param p1, "cb"    # Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;

    .line 611
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 612
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_1

    .line 613
    const/4 v1, 0x0

    .line 614
    .local v1, "autoFocusCallback":Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;
    if-eqz p1, :cond_0

    .line 615
    new-instance v2, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V

    move-object v1, v2

    .line 616
    invoke-static {v1, p1}, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;->access$1402(Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;)Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;

    .line 618
    :cond_0
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V

    .line 620
    .end local v1    # "autoFocusCallback":Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;
    :cond_1
    monitor-exit v0

    .line 621
    return-void

    .line 620
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public cancelAutoFocus()V
    .locals 2

    .line 632
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 633
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_0

    .line 634
    invoke-virtual {v1}, Landroid/hardware/Camera;->cancelAutoFocus()V

    .line 636
    :cond_0
    monitor-exit v0

    .line 637
    return-void

    .line 636
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public doZoom(F)I
    .locals 6
    .param p1, "scale"    # F

    .line 456
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 457
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-nez v1, :cond_0

    .line 458
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    .line 460
    :cond_0
    const/4 v2, 0x0

    .line 462
    .local v2, "currentZoom":I
    invoke-virtual {v1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v1

    .line 463
    .local v1, "parameters":Landroid/hardware/Camera$Parameters;
    invoke-virtual {v1}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v3

    if-nez v3, :cond_1

    .line 464
    const-string v3, "OpenCameraSource"

    const-string v4, "Zoom is not supported on this device"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    monitor-exit v0

    return v2

    .line 467
    :cond_1
    invoke-virtual {v1}, Landroid/hardware/Camera$Parameters;->getMaxZoom()I

    move-result v3

    .line 469
    .local v3, "maxZoom":I
    invoke-virtual {v1}, Landroid/hardware/Camera$Parameters;->getZoom()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    .line 471
    .end local v2    # "currentZoom":I
    .local v4, "currentZoom":I
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v2

    if-lez v2, :cond_2

    .line 472
    int-to-float v2, v4

    div-int/lit8 v5, v3, 0xa

    int-to-float v5, v5

    mul-float v5, v5, p1

    add-float/2addr v2, v5

    .local v2, "newZoom":F
    goto :goto_0

    .line 474
    .end local v2    # "newZoom":F
    :cond_2
    int-to-float v2, v4

    mul-float v2, v2, p1

    .line 476
    .restart local v2    # "newZoom":F
    :goto_0
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .line 477
    .end local v4    # "currentZoom":I
    .local v5, "currentZoom":I
    if-gez v5, :cond_3

    .line 478
    const/4 v5, 0x0

    goto :goto_1

    .line 479
    :cond_3
    if-le v5, v3, :cond_4

    .line 480
    move v5, v3

    .line 482
    :cond_4
    :goto_1
    invoke-virtual {v1, v5}, Landroid/hardware/Camera$Parameters;->setZoom(I)V

    .line 483
    iget-object v4, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v4, v1}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 484
    monitor-exit v0

    return v5

    .line 485
    .end local v1    # "parameters":Landroid/hardware/Camera$Parameters;
    .end local v2    # "newZoom":F
    .end local v3    # "maxZoom":I
    .end local v5    # "currentZoom":I
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getCameraFacing()I
    .locals 1

    .line 452
    iget v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFacing:I

    return v0
.end method

.method public getFlashMode()Ljava/lang/String;
    .locals 1

    .line 566
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    return-object v0
.end method

.method public getFocusMode()Ljava/lang/String;
    .locals 1

    .line 526
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviewSize()Lcom/google/android/gms/common/images/Size;
    .locals 1

    .line 444
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mPreviewSize:Lcom/google/android/gms/common/images/Size;

    return-object v0
.end method

.method public release()V
    .locals 2

    .line 325
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 326
    :try_start_0
    invoke-virtual {p0}, Linfo/androidhive/barcode/camera/CameraSource;->stop()V

    .line 327
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    invoke-virtual {v1}, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->release()V

    .line 328
    monitor-exit v0

    .line 329
    return-void

    .line 328
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setAutoFocusMoveCallback(Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;)Z
    .locals 4
    .param p1, "cb"    # Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;

    .line 647
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    .line 648
    const/4 v0, 0x0

    return v0

    .line 651
    :cond_0
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 652
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_2

    .line 653
    const/4 v1, 0x0

    .line 654
    .local v1, "autoFocusMoveCallback":Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;
    if-eqz p1, :cond_1

    .line 655
    new-instance v2, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V

    move-object v1, v2

    .line 656
    invoke-static {v1, p1}, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;->access$1602(Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;)Linfo/androidhive/barcode/camera/CameraSource$AutoFocusMoveCallback;

    .line 658
    :cond_1
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setAutoFocusMoveCallback(Landroid/hardware/Camera$AutoFocusMoveCallback;)V

    .line 660
    .end local v1    # "autoFocusMoveCallback":Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusMoveCallback;
    :cond_2
    monitor-exit v0

    .line 662
    const/4 v0, 0x1

    return v0

    .line 660
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setFlashMode(Ljava/lang/String;)Z
    .locals 3
    .param p1, "mode"    # Ljava/lang/String;

    .line 577
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 578
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    .line 579
    invoke-virtual {v1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v1

    .line 580
    .local v1, "parameters":Landroid/hardware/Camera$Parameters;
    invoke-virtual {v1}, Landroid/hardware/Camera$Parameters;->getSupportedFlashModes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 581
    invoke-virtual {v1, p1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    .line 582
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 583
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFlashMode:Ljava/lang/String;

    .line 584
    const/4 v2, 0x1

    monitor-exit v0

    return v2

    .line 588
    .end local v1    # "parameters":Landroid/hardware/Camera$Parameters;
    :cond_0
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    .line 589
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setFocusMode(Ljava/lang/String;)Z
    .locals 3
    .param p1, "mode"    # Ljava/lang/String;

    .line 537
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 538
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    .line 539
    invoke-virtual {v1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v1

    .line 540
    .local v1, "parameters":Landroid/hardware/Camera$Parameters;
    invoke-virtual {v1}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 541
    invoke-virtual {v1, p1}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 542
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 543
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFocusMode:Ljava/lang/String;

    .line 544
    const/4 v2, 0x1

    monitor-exit v0

    return v2

    .line 548
    .end local v1    # "parameters":Landroid/hardware/Camera$Parameters;
    :cond_0
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    .line 549
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public start()Linfo/androidhive/barcode/camera/CameraSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 339
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 340
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_0

    .line 341
    monitor-exit v0

    return-object p0

    .line 344
    :cond_0
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSource;->createCamera()Landroid/hardware/Camera;

    move-result-object v1

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    .line 348
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_1

    .line 349
    new-instance v1, Landroid/graphics/SurfaceTexture;

    const/16 v2, 0x64

    invoke-direct {v1, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mDummySurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 350
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    goto :goto_0

    .line 352
    :cond_1
    new-instance v1, Landroid/view/SurfaceView;

    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mDummySurfaceView:Landroid/view/SurfaceView;

    .line 353
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setPreviewDisplay(Landroid/view/SurfaceHolder;)V

    .line 355
    :goto_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->startPreview()V

    .line 357
    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;

    .line 358
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->setActive(Z)V

    .line 359
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 360
    monitor-exit v0

    .line 361
    return-object p0

    .line 360
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public start(Landroid/view/SurfaceHolder;)Linfo/androidhive/barcode/camera/CameraSource;
    .locals 3
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 373
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 374
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_0

    .line 375
    monitor-exit v0

    return-object p0

    .line 378
    :cond_0
    invoke-direct {p0}, Linfo/androidhive/barcode/camera/CameraSource;->createCamera()Landroid/hardware/Camera;

    move-result-object v1

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    .line 379
    invoke-virtual {v1, p1}, Landroid/hardware/Camera;->setPreviewDisplay(Landroid/view/SurfaceHolder;)V

    .line 380
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->startPreview()V

    .line 382
    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;

    .line 383
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->setActive(Z)V

    .line 384
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 385
    monitor-exit v0

    .line 386
    return-object p0

    .line 385
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public stop()V
    .locals 6

    .line 399
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 400
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mFrameProcessor:Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->setActive(Z)V

    .line 401
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 406
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 409
    goto :goto_0

    .line 407
    :catch_0
    move-exception v1

    .line 408
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_2
    const-string v3, "OpenCameraSource"

    const-string v4, "Frame processing thread interrupted on release."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_0
    iput-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mProcessingThread:Ljava/lang/Thread;

    .line 414
    :cond_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mBytesToByteBuffer:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 416
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_2

    .line 417
    invoke-virtual {v1}, Landroid/hardware/Camera;->stopPreview()V

    .line 418
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1, v2}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 425
    :try_start_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v1, v3, :cond_1

    .line 426
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1, v2}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    goto :goto_1

    .line 429
    :cond_1
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1, v2}, Landroid/hardware/Camera;->setPreviewDisplay(Landroid/view/SurfaceHolder;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 433
    :goto_1
    goto :goto_2

    .line 431
    :catch_1
    move-exception v1

    .line 432
    .local v1, "e":Ljava/lang/Exception;
    :try_start_4
    const-string v3, "OpenCameraSource"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to clear camera preview: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->release()V

    .line 435
    iput-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    .line 437
    :cond_2
    monitor-exit v0

    .line 438
    return-void

    .line 437
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1
.end method

.method public takePicture(Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;)V
    .locals 5
    .param p1, "shutter"    # Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;
    .param p2, "jpeg"    # Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;

    .line 498
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCameraLock:Ljava/lang/Object;

    monitor-enter v0

    .line 499
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    if-eqz v1, :cond_0

    .line 500
    new-instance v1, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V

    .line 501
    .local v1, "startCallback":Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;
    invoke-static {v1, p1}, Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;->access$1002(Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;)Linfo/androidhive/barcode/camera/CameraSource$ShutterCallback;

    .line 502
    new-instance v3, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;

    invoke-direct {v3, p0, v2}, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V

    .line 503
    .local v3, "doneCallback":Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;
    invoke-static {v3, p2}, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->access$1202(Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;)Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;

    .line 504
    iget-object v4, p0, Linfo/androidhive/barcode/camera/CameraSource;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v4, v1, v2, v2, v3}, Landroid/hardware/Camera;->takePicture(Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V

    .line 506
    .end local v1    # "startCallback":Linfo/androidhive/barcode/camera/CameraSource$PictureStartCallback;
    .end local v3    # "doneCallback":Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;
    :cond_0
    monitor-exit v0

    .line 507
    return-void

    .line 506
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
