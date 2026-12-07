.class Lcom/yarolegovich/slidingrootnav/SlideGravity$RightHelper;
.super Ljava/lang/Object;
.source "SlideGravity.java"

# interfaces
.implements Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yarolegovich/slidingrootnav/SlideGravity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RightHelper"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clampViewPosition(II)I
    .locals 2
    .param p1, "left"    # I
    .param p2, "maxDrag"    # I

    .line 98
    neg-int v0, p2

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public enableEdgeTrackingOn(Landroidx/customview/widget/ViewDragHelper;)V
    .locals 1
    .param p1, "dragHelper"    # Landroidx/customview/widget/ViewDragHelper;

    .line 103
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroidx/customview/widget/ViewDragHelper;->setEdgeTrackingEnabled(I)V

    .line 104
    return-void
.end method

.method public getDragProgress(II)F
    .locals 2
    .param p1, "viewLeft"    # I
    .param p2, "maxDrag"    # I

    .line 93
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    int-to-float v1, p2

    div-float/2addr v0, v1

    return v0
.end method

.method public getLeftAfterFling(FI)I
    .locals 1
    .param p1, "flingVelocity"    # F
    .param p2, "maxDrag"    # I

    .line 78
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    neg-int v0, p2

    :goto_0
    return v0
.end method

.method public getLeftToSettle(FI)I
    .locals 1
    .param p1, "dragProgress"    # F
    .param p2, "maxDrag"    # I

    .line 83
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    neg-int v0, p2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getRootLeft(FI)I
    .locals 1
    .param p1, "dragProgress"    # F
    .param p2, "maxDrag"    # I

    .line 88
    int-to-float v0, p2

    mul-float v0, v0, p1

    neg-float v0, v0

    float-to-int v0, v0

    return v0
.end method
