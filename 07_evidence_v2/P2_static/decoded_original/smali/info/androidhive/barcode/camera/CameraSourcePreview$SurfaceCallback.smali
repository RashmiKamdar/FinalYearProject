.class Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;
.super Ljava/lang/Object;
.source "CameraSourcePreview.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSourcePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SurfaceCallback"
.end annotation


# instance fields
.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSourcePreview;


# direct methods
.method private constructor <init>(Linfo/androidhive/barcode/camera/CameraSourcePreview;)V
    .locals 0

    .line 109
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Linfo/androidhive/barcode/camera/CameraSourcePreview;Linfo/androidhive/barcode/camera/CameraSourcePreview$1;)V
    .locals 0
    .param p1, "x0"    # Linfo/androidhive/barcode/camera/CameraSourcePreview;
    .param p2, "x1"    # Linfo/androidhive/barcode/camera/CameraSourcePreview$1;

    .line 109
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;-><init>(Linfo/androidhive/barcode/camera/CameraSourcePreview;)V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 129
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "surface"    # Landroid/view/SurfaceHolder;

    .line 112
    const-string v0, "CameraSourcePreview"

    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->access$102(Linfo/androidhive/barcode/camera/CameraSourcePreview;Z)Z

    .line 114
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    invoke-static {v1}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->access$200(Linfo/androidhive/barcode/camera/CameraSourcePreview;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 117
    :catch_0
    move-exception v1

    .line 118
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "Could not start camera source."

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 115
    .end local v1    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 116
    .local v1, "se":Ljava/lang/SecurityException;
    const-string v2, "Do not have permission to start the camera"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 119
    .end local v1    # "se":Ljava/lang/SecurityException;
    :goto_0
    nop

    .line 120
    :goto_1
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2
    .param p1, "surface"    # Landroid/view/SurfaceHolder;

    .line 124
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSourcePreview$SurfaceCallback;->this$0:Linfo/androidhive/barcode/camera/CameraSourcePreview;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Linfo/androidhive/barcode/camera/CameraSourcePreview;->access$102(Linfo/androidhive/barcode/camera/CameraSourcePreview;Z)Z

    .line 125
    return-void
.end method
