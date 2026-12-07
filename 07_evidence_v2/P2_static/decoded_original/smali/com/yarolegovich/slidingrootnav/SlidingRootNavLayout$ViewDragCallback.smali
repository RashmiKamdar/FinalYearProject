.class Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "SlidingRootNavLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewDragCallback"
.end annotation


# instance fields
.field private edgeTouched:Z

.field final synthetic this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;


# direct methods
.method private constructor <init>(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-direct {p0}, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .param p2, "x1"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$1;

    .line 245
    invoke-direct {p0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;-><init>(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V

    return-void
.end method


# virtual methods
.method public clampViewPositionHorizontal(Landroid/view/View;II)I
    .locals 2
    .param p1, "child"    # Landroid/view/View;
    .param p2, "left"    # I
    .param p3, "dx"    # I

    .line 307
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$600(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    move-result-object v0

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$500(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v1

    invoke-interface {v0, p2, v1}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->clampViewPosition(II)I

    move-result v0

    return v0
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
    .locals 1
    .param p1, "child"    # Landroid/view/View;

    .line 302
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$500(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onEdgeTouched(II)V
    .locals 1
    .param p1, "edgeFlags"    # I
    .param p2, "pointerId"    # I

    .line 297
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->edgeTouched:Z

    .line 298
    return-void
.end method

.method public onViewDragStateChanged(I)V
    .locals 2
    .param p1, "state"    # I

    .line 286
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1000(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 287
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1100(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V

    goto :goto_0

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1000(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    .line 289
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1300(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1202(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Z)Z

    .line 290
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuOpened()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1400(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Z)V

    .line 292
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$1002(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;I)I

    .line 293
    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
    .locals 3
    .param p1, "changedView"    # Landroid/view/View;
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "dx"    # I
    .param p5, "dy"    # I

    .line 269
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$600(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    move-result-object v1

    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$500(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v2

    invoke-interface {v1, p2, v2}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->getDragProgress(II)F

    move-result v1

    invoke-static {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$402(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;F)F

    .line 270
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$700(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    move-result-object v0

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$400(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)F

    move-result v1

    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;->transform(FLandroid/view/View;)V

    .line 271
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$800(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V

    .line 272
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->invalidate()V

    .line 273
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
    .locals 3
    .param p1, "releasedChild"    # Landroid/view/View;
    .param p2, "xvel"    # F
    .param p3, "yvel"    # F

    .line 277
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$900(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 278
    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$600(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    move-result-object v0

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$400(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)F

    move-result v1

    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$500(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->getLeftToSettle(FI)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 279
    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$600(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    move-result-object v0

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$500(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I

    move-result v1

    invoke-interface {v0, p2, v1}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->getLeftAfterFling(FI)I

    move-result v0

    :goto_0
    nop

    .line 280
    .local v0, "left":I
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$300(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroidx/customview/widget/ViewDragHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroidx/customview/widget/ViewDragHelper;->settleCapturedViewAt(II)Z

    .line 281
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->invalidate()V

    .line 282
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
    .locals 4
    .param p1, "child"    # Landroid/view/View;
    .param p2, "pointerId"    # I

    .line 251
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$100(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 252
    return v1

    .line 254
    :cond_0
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->edgeTouched:Z

    .line 255
    .local v0, "isOnEdge":Z
    iput-boolean v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->edgeTouched:Z

    .line 256
    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuClosed()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 257
    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v2

    if-ne p1, v2, :cond_1

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 259
    :cond_2
    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v2

    if-eq p1, v2, :cond_3

    .line 260
    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$300(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroidx/customview/widget/ViewDragHelper;

    move-result-object v2

    iget-object v3, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;->this$0:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-static {v3}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3, p2}, Landroidx/customview/widget/ViewDragHelper;->captureChildView(Landroid/view/View;I)V

    .line 261
    return v1

    .line 263
    :cond_3
    return v3
.end method
