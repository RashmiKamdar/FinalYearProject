.class public Linfo/androidhive/barcode/BarcodeReader;
.super Landroidx/fragment/app/Fragment;
.source "BarcodeReader.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;,
        Linfo/androidhive/barcode/BarcodeReader$ScaleListener;,
        Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;
    }
.end annotation


# static fields
.field public static final BarcodeObject:Ljava/lang/String; = "Barcode"

.field private static final PERMISSION_CALLBACK_CONSTANT:I = 0x65

.field private static final RC_HANDLE_GMS:I = 0x2329

.field private static final REQUEST_PERMISSION_SETTING:I = 0x66

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private autoFocus:Z

.field private beepSoundFile:Ljava/lang/String;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private isPaused:Z

.field private mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

.field private mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Linfo/androidhive/barcode/camera/GraphicOverlay<",
            "Linfo/androidhive/barcode/BarcodeGraphic;",
            ">;"
        }
    .end annotation
.end field

.field private mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

.field private mPreview:Linfo/androidhive/barcode/camera/CameraSourcePreview;

.field private permissionStatus:Landroid/content/SharedPreferences;

.field private scaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field private sentToSettings:Z

.field private useFlash:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Linfo/androidhive/barcode/BarcodeReader;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Linfo/androidhive/barcode/BarcodeReader;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 77
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 58
    const/4 v0, 0x0

    iput-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->autoFocus:Z

    .line 59
    iput-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->useFlash:Z

    .line 62
    iput-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->isPaused:Z

    .line 75
    iput-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->sentToSettings:Z

    .line 79
    return-void
.end method

.method static synthetic access$200(Linfo/androidhive/barcode/BarcodeReader;)Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/BarcodeReader;

    .line 51
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    return-object v0
.end method

.method static synthetic access$302(Linfo/androidhive/barcode/BarcodeReader;Z)Z
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/BarcodeReader;
    .param p1, "x1"    # Z

    .line 51
    iput-boolean p1, p0, Linfo/androidhive/barcode/BarcodeReader;->sentToSettings:Z

    return p1
.end method

.method static synthetic access$400(Linfo/androidhive/barcode/BarcodeReader;FF)Z
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/BarcodeReader;
    .param p1, "x1"    # F
    .param p2, "x2"    # F

    .line 51
    invoke-direct {p0, p1, p2}, Linfo/androidhive/barcode/BarcodeReader;->onTap(FF)Z

    move-result v0

    return v0
.end method

.method static synthetic access$500(Linfo/androidhive/barcode/BarcodeReader;)Linfo/androidhive/barcode/camera/CameraSource;
    .locals 1
    .param p0, "x0"    # Linfo/androidhive/barcode/BarcodeReader;

    .line 51
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    return-object v0
.end method

.method private createCameraSource(ZZ)V
    .locals 11
    .param p1, "autoFocus"    # Z
    .param p2, "useFlash"    # Z

    .line 212
    sget-object v0, Linfo/androidhive/barcode/BarcodeReader;->TAG:Ljava/lang/String;

    const-string v1, "createCameraSource:"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 219
    .local v1, "context":Landroid/content/Context;
    new-instance v2, Lcom/google/android/gms/vision/barcode/BarcodeDetector$Builder;

    invoke-direct {v2, v1}, Lcom/google/android/gms/vision/barcode/BarcodeDetector$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/google/android/gms/vision/barcode/BarcodeDetector$Builder;->build()Lcom/google/android/gms/vision/barcode/BarcodeDetector;

    move-result-object v2

    .line 220
    .local v2, "barcodeDetector":Lcom/google/android/gms/vision/barcode/BarcodeDetector;
    new-instance v3, Linfo/androidhive/barcode/BarcodeTrackerFactory;

    iget-object v4, p0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-direct {v3, v4, p0}, Linfo/androidhive/barcode/BarcodeTrackerFactory;-><init>(Linfo/androidhive/barcode/camera/GraphicOverlay;Linfo/androidhive/barcode/BarcodeGraphicTracker$BarcodeGraphicTrackerListener;)V

    .line 221
    .local v3, "barcodeFactory":Linfo/androidhive/barcode/BarcodeTrackerFactory;
    new-instance v4, Lcom/google/android/gms/vision/MultiProcessor$Builder;

    invoke-direct {v4, v3}, Lcom/google/android/gms/vision/MultiProcessor$Builder;-><init>(Lcom/google/android/gms/vision/MultiProcessor$Factory;)V

    .line 222
    invoke-virtual {v4}, Lcom/google/android/gms/vision/MultiProcessor$Builder;->build()Lcom/google/android/gms/vision/MultiProcessor;

    move-result-object v4

    .line 221
    invoke-virtual {v2, v4}, Lcom/google/android/gms/vision/barcode/BarcodeDetector;->setProcessor(Lcom/google/android/gms/vision/Detector$Processor;)V

    .line 224
    invoke-virtual {v2}, Lcom/google/android/gms/vision/barcode/BarcodeDetector;->isOperational()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-nez v4, :cond_1

    .line 234
    const-string v4, "Detector dependencies are not yet available."

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    new-instance v4, Landroid/content/IntentFilter;

    const-string v7, "android.intent.action.DEVICE_STORAGE_LOW"

    invoke-direct {v4, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 239
    .local v4, "lowstorageFilter":Landroid/content/IntentFilter;
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    invoke-virtual {v7, v6, v4}, Landroidx/fragment/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v7

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 241
    .local v7, "hasLowStorage":Z
    :goto_0
    if-eqz v7, :cond_1

    .line 242
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    sget v10, Linfo/androidhive/barcode/R$string;->low_storage_error:I

    invoke-static {v9, v10, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/Toast;->show()V

    .line 243
    sget v8, Linfo/androidhive/barcode/R$string;->low_storage_error:I

    invoke-virtual {p0, v8}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    .end local v4    # "lowstorageFilter":Landroid/content/IntentFilter;
    .end local v7    # "hasLowStorage":Z
    :cond_1
    new-instance v0, Linfo/androidhive/barcode/camera/CameraSource$Builder;

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v0, v4, v2}, Linfo/androidhive/barcode/camera/CameraSource$Builder;-><init>(Landroid/content/Context;Lcom/google/android/gms/vision/Detector;)V

    .line 251
    invoke-virtual {v0, v5}, Linfo/androidhive/barcode/camera/CameraSource$Builder;->setFacing(I)Linfo/androidhive/barcode/camera/CameraSource$Builder;

    move-result-object v0

    const/16 v4, 0x640

    const/16 v5, 0x400

    .line 252
    invoke-virtual {v0, v4, v5}, Linfo/androidhive/barcode/camera/CameraSource$Builder;->setRequestedPreviewSize(II)Linfo/androidhive/barcode/camera/CameraSource$Builder;

    move-result-object v0

    const/high16 v4, 0x41700000    # 15.0f

    .line 253
    invoke-virtual {v0, v4}, Linfo/androidhive/barcode/camera/CameraSource$Builder;->setRequestedFps(F)Linfo/androidhive/barcode/camera/CameraSource$Builder;

    move-result-object v0

    .line 256
    .local v0, "builder":Linfo/androidhive/barcode/camera/CameraSource$Builder;
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0xe

    if-lt v4, v5, :cond_3

    .line 257
    if-eqz p1, :cond_2

    const-string v4, "continuous-picture"

    goto :goto_1

    :cond_2
    move-object v4, v6

    :goto_1
    invoke-virtual {v0, v4}, Linfo/androidhive/barcode/camera/CameraSource$Builder;->setFocusMode(Ljava/lang/String;)Linfo/androidhive/barcode/camera/CameraSource$Builder;

    move-result-object v0

    .line 261
    :cond_3
    if-eqz p2, :cond_4

    const-string v6, "torch"

    .line 262
    :cond_4
    invoke-virtual {v0, v6}, Linfo/androidhive/barcode/camera/CameraSource$Builder;->setFlashMode(Ljava/lang/String;)Linfo/androidhive/barcode/camera/CameraSource$Builder;

    move-result-object v4

    .line 263
    invoke-virtual {v4}, Linfo/androidhive/barcode/camera/CameraSource$Builder;->build()Linfo/androidhive/barcode/camera/CameraSource;

    move-result-object v4

    iput-object v4, p0, Linfo/androidhive/barcode/BarcodeReader;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    .line 264
    return-void
.end method

.method private onTap(FF)Z
    .locals 15
    .param p1, "rawX"    # F
    .param p2, "rawY"    # F

    .line 395
    move-object v0, p0

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 396
    .local v1, "location":[I
    iget-object v2, v0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v2, v1}, Linfo/androidhive/barcode/camera/GraphicOverlay;->getLocationOnScreen([I)V

    .line 397
    const/4 v2, 0x0

    aget v3, v1, v2

    int-to-float v3, v3

    sub-float v3, p1, v3

    iget-object v4, v0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v4}, Linfo/androidhive/barcode/camera/GraphicOverlay;->getWidthScaleFactor()F

    move-result v4

    div-float/2addr v3, v4

    .line 398
    .local v3, "x":F
    const/4 v4, 0x1

    aget v5, v1, v4

    int-to-float v5, v5

    sub-float v5, p2, v5

    iget-object v6, v0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v6}, Linfo/androidhive/barcode/camera/GraphicOverlay;->getHeightScaleFactor()F

    move-result v6

    div-float/2addr v5, v6

    .line 401
    .local v5, "y":F
    const/4 v6, 0x0

    .line 402
    .local v6, "best":Lcom/google/android/gms/vision/barcode/Barcode;
    const v7, 0x7f7fffff    # Float.MAX_VALUE

    .line 403
    .local v7, "bestDistance":F
    iget-object v8, v0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v8}, Linfo/androidhive/barcode/camera/GraphicOverlay;->getGraphics()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Linfo/androidhive/barcode/BarcodeGraphic;

    .line 404
    .local v9, "graphic":Linfo/androidhive/barcode/BarcodeGraphic;
    invoke-virtual {v9}, Linfo/androidhive/barcode/BarcodeGraphic;->getBarcode()Lcom/google/android/gms/vision/barcode/Barcode;

    move-result-object v10

    .line 405
    .local v10, "barcode":Lcom/google/android/gms/vision/barcode/Barcode;
    invoke-virtual {v10}, Lcom/google/android/gms/vision/barcode/Barcode;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v11

    float-to-int v12, v3

    float-to-int v13, v5

    invoke-virtual {v11, v12, v13}, Landroid/graphics/Rect;->contains(II)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 407
    move-object v6, v10

    .line 408
    goto :goto_1

    .line 410
    :cond_0
    invoke-virtual {v10}, Lcom/google/android/gms/vision/barcode/Barcode;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v11

    invoke-virtual {v11}, Landroid/graphics/Rect;->centerX()I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v3, v11

    .line 411
    .local v11, "dx":F
    invoke-virtual {v10}, Lcom/google/android/gms/vision/barcode/Barcode;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v12

    invoke-virtual {v12}, Landroid/graphics/Rect;->centerY()I

    move-result v12

    int-to-float v12, v12

    sub-float v12, v5, v12

    .line 412
    .local v12, "dy":F
    mul-float v13, v11, v11

    mul-float v14, v12, v12

    add-float/2addr v13, v14

    .line 413
    .local v13, "distance":F
    cmpg-float v14, v13, v7

    if-gez v14, :cond_1

    .line 414
    move-object v6, v10

    .line 415
    move v7, v13

    .line 417
    .end local v9    # "graphic":Linfo/androidhive/barcode/BarcodeGraphic;
    .end local v10    # "barcode":Lcom/google/android/gms/vision/barcode/Barcode;
    .end local v11    # "dx":F
    .end local v12    # "dy":F
    .end local v13    # "distance":F
    :cond_1
    goto :goto_0

    .line 419
    :cond_2
    :goto_1
    if-eqz v6, :cond_3

    .line 420
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    .line 421
    .local v8, "data":Landroid/content/Intent;
    const-string v9, "Barcode"

    invoke-virtual {v8, v9, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 424
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    invoke-virtual {v9, v2, v8}, Landroidx/fragment/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 425
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 426
    return v4

    .line 428
    .end local v8    # "data":Landroid/content/Intent;
    :cond_3
    return v2
.end method

.method private proceedAfterPermission()V
    .locals 2

    .line 198
    iget-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->autoFocus:Z

    iget-boolean v1, p0, Linfo/androidhive/barcode/BarcodeReader;->useFlash:Z

    invoke-direct {p0, v0, v1}, Linfo/androidhive/barcode/BarcodeReader;->createCameraSource(ZZ)V

    .line 199
    return-void
.end method

.method private startCameraSource()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 367
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    .line 368
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 367
    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0

    .line 369
    .local v0, "code":I
    if-eqz v0, :cond_0

    .line 371
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v1

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/16 v3, 0x2329

    invoke-virtual {v1, v2, v0, v3}, Lcom/google/android/gms/common/GoogleApiAvailability;->getErrorDialog(Landroid/app/Activity;II)Landroid/app/Dialog;

    move-result-object v1

    .line 372
    .local v1, "dlg":Landroid/app/Dialog;
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 375
    .end local v1    # "dlg":Landroid/app/Dialog;
    :cond_0
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    if-eqz v1, :cond_1

    .line 377
    :try_start_0
    iget-object v2, p0, Linfo/androidhive/barcode/BarcodeReader;->mPreview:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    iget-object v3, p0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v2, v1, v3}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->start(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/GraphicOverlay;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 382
    goto :goto_0

    .line 378
    :catch_0
    move-exception v1

    .line 379
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Linfo/androidhive/barcode/BarcodeReader;->TAG:Ljava/lang/String;

    const-string v3, "Unable to start camera source."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    iget-object v2, p0, Linfo/androidhive/barcode/BarcodeReader;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-virtual {v2}, Linfo/androidhive/barcode/camera/CameraSource;->release()V

    .line 381
    const/4 v2, 0x0

    iput-object v2, p0, Linfo/androidhive/barcode/BarcodeReader;->mCameraSource:Linfo/androidhive/barcode/camera/CameraSource;

    .line 384
    .end local v1    # "e":Ljava/io/IOException;
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 136
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 137
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "permissionStatus"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->permissionStatus:Landroid/content/SharedPreferences;

    .line 138
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "android.permission.CAMERA"

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 139
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 142
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    sget v2, Linfo/androidhive/barcode/R$string;->grant_permission:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 143
    sget v2, Linfo/androidhive/barcode/R$string;->permission_camera:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 144
    sget v2, Linfo/androidhive/barcode/R$string;->grant:I

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$1;

    invoke-direct {v3, p0}, Linfo/androidhive/barcode/BarcodeReader$1;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 151
    const/high16 v2, 0x1040000

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$2;

    invoke-direct {v3, p0}, Linfo/androidhive/barcode/BarcodeReader$2;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 158
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 159
    .end local v0    # "builder":Landroid/app/AlertDialog$Builder;
    goto :goto_0

    :cond_0
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->permissionStatus:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 160
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 161
    .restart local v0    # "builder":Landroid/app/AlertDialog$Builder;
    sget v2, Linfo/androidhive/barcode/R$string;->grant_permission:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 162
    sget v2, Linfo/androidhive/barcode/R$string;->permission_camera:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 163
    sget v2, Linfo/androidhive/barcode/R$string;->grant:I

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$3;

    invoke-direct {v3, p0}, Linfo/androidhive/barcode/BarcodeReader$3;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 174
    sget v2, Linfo/androidhive/barcode/R$string;->cancel:I

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$4;

    invoke-direct {v3, p0}, Linfo/androidhive/barcode/BarcodeReader$4;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 181
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 182
    .end local v0    # "builder":Landroid/app/AlertDialog$Builder;
    goto :goto_0

    .line 184
    :cond_1
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x65

    invoke-virtual {p0, v0, v2}, Linfo/androidhive/barcode/BarcodeReader;->requestPermissions([Ljava/lang/String;I)V

    .line 188
    :goto_0
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->permissionStatus:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 189
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 190
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 191
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    goto :goto_1

    .line 193
    :cond_2
    invoke-direct {p0}, Linfo/androidhive/barcode/BarcodeReader;->proceedAfterPermission()V

    .line 195
    :goto_1
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 351
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 352
    const/16 v0, 0x66

    if-ne p1, v0, :cond_0

    .line 353
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "android.permission.CAMERA"

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 355
    invoke-direct {p0}, Linfo/androidhive/barcode/BarcodeReader;->proceedAfterPermission()V

    .line 358
    :cond_0
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 128
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 129
    instance-of v0, p1, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    if-eqz v0, :cond_0

    .line 130
    move-object v0, p1

    check-cast v0, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    iput-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    .line 132
    :cond_0
    return-void
.end method

.method public onBitmapScanned(Landroid/util/SparseArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;)V"
        }
    .end annotation

    .line 456
    .local p1, "sparseArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    if-eqz v0, :cond_0

    .line 457
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onBitmapScanned(Landroid/util/SparseArray;)V

    .line 459
    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 99
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 100
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 106
    sget v0, Linfo/androidhive/barcode/R$layout;->fragment_barcode_reader:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 107
    .local v0, "view":Landroid/view/View;
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v3, "permissionStatus"

    invoke-virtual {v2, v3, v1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->permissionStatus:Landroid/content/SharedPreferences;

    .line 108
    sget v1, Linfo/androidhive/barcode/R$id;->preview:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Linfo/androidhive/barcode/camera/CameraSourcePreview;

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->mPreview:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    .line 109
    sget v1, Linfo/androidhive/barcode/R$id;->graphicOverlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Linfo/androidhive/barcode/camera/GraphicOverlay;

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->mGraphicOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 110
    new-instance v1, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Linfo/androidhive/barcode/BarcodeReader$CaptureGestureListener;-><init>(Linfo/androidhive/barcode/BarcodeReader;Linfo/androidhive/barcode/BarcodeReader$1;)V

    invoke-direct {v1, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->gestureDetector:Landroid/view/GestureDetector;

    .line 111
    new-instance v1, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$ScaleListener;

    invoke-direct {v3, p0, v4}, Linfo/androidhive/barcode/BarcodeReader$ScaleListener;-><init>(Linfo/androidhive/barcode/BarcodeReader;Linfo/androidhive/barcode/BarcodeReader$1;)V

    invoke-direct {v1, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 113
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 114
    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .line 301
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 302
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mPreview:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    if-eqz v0, :cond_0

    .line 303
    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->release()V

    .line 305
    :cond_0
    return-void
.end method

.method public onInflate(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 119
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onInflate(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V

    .line 120
    sget-object v0, Linfo/androidhive/barcode/R$styleable;->BarcodeReader:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 121
    .local v0, "a":Landroid/content/res/TypedArray;
    sget v1, Linfo/androidhive/barcode/R$styleable;->BarcodeReader_auto_focus:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Linfo/androidhive/barcode/BarcodeReader;->autoFocus:Z

    .line 122
    sget v1, Linfo/androidhive/barcode/R$styleable;->BarcodeReader_use_flash:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Linfo/androidhive/barcode/BarcodeReader;->useFlash:Z

    .line 123
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 124
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 289
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 290
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mPreview:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    if-eqz v0, :cond_0

    .line 291
    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->stop()V

    .line 293
    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 4
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .line 309
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 310
    const/16 v0, 0x65

    if-ne p1, v0, :cond_4

    .line 312
    const/4 v0, 0x0

    .line 313
    .local v0, "allgranted":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_1

    .line 314
    aget v2, p3, v1

    if-nez v2, :cond_0

    .line 315
    const/4 v0, 0x1

    .line 313
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 317
    :cond_0
    const/4 v0, 0x0

    .line 322
    .end local v1    # "i":I
    :cond_1
    if-eqz v0, :cond_2

    .line 323
    invoke-direct {p0}, Linfo/androidhive/barcode/BarcodeReader;->proceedAfterPermission()V

    goto :goto_1

    .line 324
    :cond_2
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "android.permission.CAMERA"

    invoke-static {v1, v2}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 325
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 326
    .local v1, "builder":Landroid/app/AlertDialog$Builder;
    sget v2, Linfo/androidhive/barcode/R$string;->grant_permission:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 327
    sget v2, Linfo/androidhive/barcode/R$string;->permission_camera:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeReader;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 328
    sget v2, Linfo/androidhive/barcode/R$string;->grant:I

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$5;

    invoke-direct {v3, p0}, Linfo/androidhive/barcode/BarcodeReader$5;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 335
    sget v2, Linfo/androidhive/barcode/R$string;->cancel:I

    new-instance v3, Linfo/androidhive/barcode/BarcodeReader$6;

    invoke-direct {v3, p0}, Linfo/androidhive/barcode/BarcodeReader$6;-><init>(Linfo/androidhive/barcode/BarcodeReader;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 342
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 343
    .end local v1    # "builder":Landroid/app/AlertDialog$Builder;
    goto :goto_1

    .line 344
    :cond_3
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    invoke-interface {v1}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onCameraPermissionDenied()V

    .line 347
    .end local v0    # "allgranted":Z
    :cond_4
    :goto_1
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 272
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 273
    invoke-direct {p0}, Linfo/androidhive/barcode/BarcodeReader;->startCameraSource()V

    .line 274
    iget-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->sentToSettings:Z

    if-eqz v0, :cond_1

    .line 275
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "android.permission.CAMERA"

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 277
    invoke-direct {p0}, Linfo/androidhive/barcode/BarcodeReader;->proceedAfterPermission()V

    goto :goto_0

    .line 279
    :cond_0
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    invoke-interface {v0}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onCameraPermissionDenied()V

    .line 282
    :cond_1
    :goto_0
    return-void
.end method

.method public onScanError(Ljava/lang/String;)V
    .locals 1
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 463
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    if-eqz v0, :cond_0

    .line 464
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onScanError(Ljava/lang/String;)V

    .line 466
    :cond_0
    return-void
.end method

.method public onScanned(Lcom/google/android/gms/vision/barcode/Barcode;)V
    .locals 2
    .param p1, "barcode"    # Lcom/google/android/gms/vision/barcode/Barcode;

    .line 442
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Linfo/androidhive/barcode/BarcodeReader;->isPaused:Z

    if-nez v1, :cond_0

    .line 443
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onScanned(Lcom/google/android/gms/vision/barcode/Barcode;)V

    .line 445
    :cond_0
    return-void
.end method

.method public onScannedMultiple(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;)V"
        }
    .end annotation

    .line 449
    .local p1, "barcodes":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Linfo/androidhive/barcode/BarcodeReader;->isPaused:Z

    if-nez v1, :cond_0

    .line 450
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onScannedMultiple(Ljava/util/List;)V

    .line 452
    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "view"    # Landroid/view/View;
    .param p2, "motionEvent"    # Landroid/view/MotionEvent;

    .line 433
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 435
    .local v0, "b":Z
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeReader;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    .line 437
    .local v1, "c":Z
    if-nez v0, :cond_1

    if-nez v1, :cond_1

    invoke-virtual {p1, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    return v2
.end method

.method public pauseScanning()V
    .locals 1

    .line 90
    const/4 v0, 0x1

    iput-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->isPaused:Z

    .line 91
    return-void
.end method

.method public playBeep()V
    .locals 8

    .line 530
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 532
    .local v0, "m":Landroid/media/MediaPlayer;
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 533
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 534
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 535
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    move-object v0, v1

    .line 538
    :cond_0
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    iget-object v2, p0, Linfo/androidhive/barcode/BarcodeReader;->beepSoundFile:Ljava/lang/String;

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "beep.mp3"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v1

    .line 539
    .local v1, "descriptor":Landroid/content/res/AssetFileDescriptor;
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v6

    move-object v2, v0

    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 540
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 542
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 543
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 544
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 547
    .end local v1    # "descriptor":Landroid/content/res/AssetFileDescriptor;
    goto :goto_1

    .line 545
    :catch_0
    move-exception v1

    .line 546
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 548
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method public resumeScanning()V
    .locals 1

    .line 94
    const/4 v0, 0x0

    iput-boolean v0, p0, Linfo/androidhive/barcode/BarcodeReader;->isPaused:Z

    .line 95
    return-void
.end method

.method public setBeepSoundFile(Ljava/lang/String;)V
    .locals 0
    .param p1, "fileName"    # Ljava/lang/String;

    .line 86
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader;->beepSoundFile:Ljava/lang/String;

    .line 87
    return-void
.end method

.method public setListener(Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;)V
    .locals 0
    .param p1, "barcodeReaderListener"    # Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    .line 82
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader;->mListener:Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    .line 83
    return-void
.end method
