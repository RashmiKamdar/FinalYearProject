.class Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;
.super Ljava/lang/Object;
.source "CameraSource.java"

# interfaces
.implements Landroid/hardware/Camera$PictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PictureDoneCallback"
.end annotation


# instance fields
.field private mDelegate:Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;

.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSource;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;)V
    .locals 0

    .line 693
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p2, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$1;

    .line 693
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;)V

    return-void
.end method

.method static synthetic access$1202(Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;)Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;
    .param p1, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;

    .line 693
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;

    return-object p1
.end method


# virtual methods
.method public onPictureTaken([BLandroid/hardware/Camera;)V
    .locals 2
    .param p1, "data"    # [B
    .param p2, "camera"    # Landroid/hardware/Camera;

    .line 698
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;

    if-eqz v0, :cond_0

    .line 699
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource$PictureCallback;->onPictureTaken([B)V

    .line 701
    :cond_0
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0}, Linfo/androidhive/barcode/camera/CameraSource;->access$1700(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 702
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v1}, Linfo/androidhive/barcode/camera/CameraSource;->access$1800(Linfo/androidhive/barcode/camera/CameraSource;)Landroid/hardware/Camera;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 703
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$PictureDoneCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v1}, Linfo/androidhive/barcode/camera/CameraSource;->access$1800(Linfo/androidhive/barcode/camera/CameraSource;)Landroid/hardware/Camera;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/Camera;->startPreview()V

    .line 705
    :cond_1
    monitor-exit v0

    .line 706
    return-void

    .line 705
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
