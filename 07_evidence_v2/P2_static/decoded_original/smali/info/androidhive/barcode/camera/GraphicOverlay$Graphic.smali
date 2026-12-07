.class public abstract Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;
.super Ljava/lang/Object;
.source "GraphicOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/GraphicOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Graphic"
.end annotation


# instance fields
.field private mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;


# direct methods
.method public constructor <init>(Linfo/androidhive/barcode/camera/GraphicOverlay;)V
    .locals 0
    .param p1, "overlay"    # Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 65
    return-void
.end method


# virtual methods
.method public abstract draw(Landroid/graphics/Canvas;)V
.end method

.method public postInvalidate()V
    .locals 1

    .line 117
    iget-object v0, p0, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/GraphicOverlay;->postInvalidate()V

    .line 118
    return-void
.end method

.method public scaleX(F)F
    .locals 1
    .param p1, "horizontal"    # F

    .line 86
    iget-object v0, p0, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-static {v0}, Linfo/androidhive/barcode/camera/GraphicOverlay;->access$000(Linfo/androidhive/barcode/camera/GraphicOverlay;)F

    move-result v0

    mul-float v0, v0, p1

    return v0
.end method

.method public scaleY(F)F
    .locals 1
    .param p1, "vertical"    # F

    .line 93
    iget-object v0, p0, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-static {v0}, Linfo/androidhive/barcode/camera/GraphicOverlay;->access$100(Linfo/androidhive/barcode/camera/GraphicOverlay;)F

    move-result v0

    mul-float v0, v0, p1

    return v0
.end method

.method public translateX(F)F
    .locals 2
    .param p1, "x"    # F

    .line 101
    iget-object v0, p0, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-static {v0}, Linfo/androidhive/barcode/camera/GraphicOverlay;->access$200(Linfo/androidhive/barcode/camera/GraphicOverlay;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 102
    iget-object v0, p0, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->mOverlay:Linfo/androidhive/barcode/camera/GraphicOverlay;

    invoke-virtual {v0}, Linfo/androidhive/barcode/camera/GraphicOverlay;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, p1}, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->scaleX(F)F

    move-result v1

    sub-float/2addr v0, v1

    return v0

    .line 104
    :cond_0
    invoke-virtual {p0, p1}, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->scaleX(F)F

    move-result v0

    return v0
.end method

.method public translateY(F)F
    .locals 1
    .param p1, "y"    # F

    .line 113
    invoke-virtual {p0, p1}, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;->scaleY(F)F

    move-result v0

    return v0
.end method
