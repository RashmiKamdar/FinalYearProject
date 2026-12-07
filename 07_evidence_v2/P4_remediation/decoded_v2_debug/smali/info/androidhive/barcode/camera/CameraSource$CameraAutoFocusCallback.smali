.class Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;
.super Ljava/lang/Object;
.source "CameraSource.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CameraAutoFocusCallback"
.end annotation


# instance fields
.field private mDelegate:Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;

.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSource;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;)V
    .locals 0

    .line 712
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;Linfo/androidhive/barcode/camera/CameraSource$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSource;
    .param p2, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$1;

    .line 712
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSource;)V

    return-void
.end method

.method static synthetic access$1402(Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;)Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;
    .locals 0
    .param p0, "x0"    # Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;
    .param p1, "x1"    # Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;

    .line 712
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;

    return-object p1
.end method


# virtual methods
.method public onAutoFocus(ZLandroid/hardware/Camera;)V
    .locals 1
    .param p1, "success"    # Z
    .param p2, "camera"    # Landroid/hardware/Camera;

    .line 717
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$CameraAutoFocusCallback;->mDelegate:Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;

    if-eqz v0, :cond_0

    .line 718
    invoke-interface {v0, p1}, Linfo/androidhive/barcode/camera/CameraSource$AutoFocusCallback;->onAutoFocus(Z)V

    .line 720
    :cond_0
    return-void
.end method
