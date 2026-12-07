.class public Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
.super Landroid/widget/FrameLayout;
.source "SlidingRootNavLayout.java"

# interfaces
.implements Lcom/yarolegovich/slidingrootnav/SlidingRootNav;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;
    }
.end annotation


# static fields
.field private static final EXTRA_IS_OPENED:Ljava/lang/String; = "extra_is_opened"

.field private static final EXTRA_SUPER:Ljava/lang/String; = "extra_super"

.field private static final tempRect:Landroid/graphics/Rect;


# instance fields
.field private final FLING_MIN_VELOCITY:F

.field private dragHelper:Landroidx/customview/widget/ViewDragHelper;

.field private dragListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yarolegovich/slidingrootnav/callback/DragListener;",
            ">;"
        }
    .end annotation
.end field

.field private dragProgress:F

.field private dragState:I

.field private dragStateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private isContentClickableWhenMenuOpened:Z

.field private isMenuHidden:Z

.field private isMenuLocked:Z

.field private maxDragDistance:I

.field private positionHelper:Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

.field private rootTransformation:Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

.field private rootView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->tempRect:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 51
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragListeners:Ljava/util/List;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragStateListeners:Ljava/util/List;

    .line 55
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->FLING_MIN_VELOCITY:F

    .line 57
    new-instance v0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$ViewDragCallback;-><init>(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout$1;)V

    invoke-static {p0, v0}, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;Landroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    .line 59
    const/4 v0, 0x0

    iput v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    .line 60
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuHidden:Z

    .line 61
    return-void
.end method

.method static synthetic access$100(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Z
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuLocked:Z

    return v0
.end method

.method static synthetic access$1000(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragState:I

    return v0
.end method

.method static synthetic access$1002(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;I)I
    .locals 0
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .param p1, "x1"    # I

    .line 24
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragState:I

    return p1
.end method

.method static synthetic access$1100(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V
    .locals 0
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    invoke-direct {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->notifyDragStart()V

    return-void
.end method

.method static synthetic access$1202(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .param p1, "x1"    # Z

    .line 24
    iput-boolean p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuHidden:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Z
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    invoke-direct {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->calculateIsMenuHidden()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1400(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .param p1, "x1"    # Z

    .line 24
    invoke-direct {p0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->notifyDragEnd(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$300(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroidx/customview/widget/ViewDragHelper;
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    return-object v0
.end method

.method static synthetic access$400(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)F
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    return v0
.end method

.method static synthetic access$402(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;F)F
    .locals 0
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .param p1, "x1"    # F

    .line 24
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    return p1
.end method

.method static synthetic access$500(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)I
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->maxDragDistance:I

    return v0
.end method

.method static synthetic access$600(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->positionHelper:Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    return-object v0
.end method

.method static synthetic access$700(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootTransformation:Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    return-object v0
.end method

.method static synthetic access$800(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V
    .locals 0
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    invoke-direct {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->notifyDrag()V

    return-void
.end method

.method static synthetic access$900(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)F
    .locals 1
    .param p0, "x0"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 24
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->FLING_MIN_VELOCITY:F

    return v0
.end method

.method private calculateIsMenuHidden()Z
    .locals 2

    .line 242
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private changeMenuVisibility(ZF)V
    .locals 4
    .param p1, "animated"    # Z
    .param p2, "newDragProgress"    # F

    .line 97
    invoke-direct {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->calculateIsMenuHidden()Z

    move-result v0

    iput-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuHidden:Z

    .line 98
    if-eqz p1, :cond_1

    .line 99
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->positionHelper:Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    iget v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->maxDragDistance:I

    invoke-interface {v0, p2, v1}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->getLeftToSettle(FI)I

    move-result v0

    .line 100
    .local v0, "left":I
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {v1, v2, v0, v3}, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 103
    .end local v0    # "left":I
    :cond_0
    goto :goto_0

    .line 104
    :cond_1
    iput p2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    .line 105
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootTransformation:Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    invoke-interface {v0, p2, v1}, Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;->transform(FLandroid/view/View;)V

    .line 106
    invoke-virtual {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->requestLayout()V

    .line 108
    :goto_0
    return-void
.end method

.method private notifyDrag()V
    .locals 3

    .line 209
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yarolegovich/slidingrootnav/callback/DragListener;

    .line 210
    .local v1, "listener":Lcom/yarolegovich/slidingrootnav/callback/DragListener;
    iget v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    invoke-interface {v1, v2}, Lcom/yarolegovich/slidingrootnav/callback/DragListener;->onDrag(F)V

    .line 211
    .end local v1    # "listener":Lcom/yarolegovich/slidingrootnav/callback/DragListener;
    goto :goto_0

    .line 212
    :cond_0
    return-void
.end method

.method private notifyDragEnd(Z)V
    .locals 2
    .param p1, "isOpened"    # Z

    .line 221
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragStateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;

    .line 222
    .local v1, "listener":Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;
    invoke-interface {v1, p1}, Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;->onDragEnd(Z)V

    .line 223
    .end local v1    # "listener":Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;
    goto :goto_0

    .line 224
    :cond_0
    return-void
.end method

.method private notifyDragStart()V
    .locals 2

    .line 215
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragStateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;

    .line 216
    .local v1, "listener":Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;
    invoke-interface {v1}, Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;->onDragStart()V

    .line 217
    .end local v1    # "listener":Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;
    goto :goto_0

    .line 218
    :cond_0
    return-void
.end method

.method private shouldBlockClick(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 196
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isContentClickableWhenMenuOpened:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 197
    return v1

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuOpened()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 200
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    sget-object v2, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->tempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 201
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v2, v0, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 202
    const/4 v0, 0x1

    return v0

    .line 205
    :cond_1
    return v1
.end method


# virtual methods
.method public addDragListener(Lcom/yarolegovich/slidingrootnav/callback/DragListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/yarolegovich/slidingrootnav/callback/DragListener;

    .line 176
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    return-void
.end method

.method public addDragStateListener(Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;

    .line 180
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragStateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    return-void
.end method

.method public closeMenu()V
    .locals 1

    .line 131
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->closeMenu(Z)V

    .line 132
    return-void
.end method

.method public closeMenu(Z)V
    .locals 1
    .param p1, "animated"    # Z

    .line 136
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->changeMenuVisibility(ZF)V

    .line 137
    return-void
.end method

.method public computeScroll()V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/customview/widget/ViewDragHelper;->continueSettling(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 94
    :cond_0
    return-void
.end method

.method public getDragProgress()F
    .locals 1

    .line 192
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    return v0
.end method

.method public getLayout()Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .locals 0

    .line 121
    return-object p0
.end method

.method public isMenuClosed()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuHidden:Z

    return v0
.end method

.method public isMenuLocked()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuLocked:Z

    return v0
.end method

.method public isMenuOpened()Z
    .locals 1

    .line 116
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuHidden:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .line 65
    iget-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuLocked:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    .line 66
    invoke-virtual {v0, p1}, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 67
    :cond_0
    invoke-direct {p0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->shouldBlockClick(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 65
    :goto_0
    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 5
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 78
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 79
    invoke-virtual {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 80
    .local v1, "child":Landroid/view/View;
    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    if-ne v1, v2, :cond_0

    .line 81
    iget-object v2, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->positionHelper:Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    iget v3, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    iget v4, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->maxDragDistance:I

    invoke-interface {v2, v3, v4}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->getRootLeft(FI)I

    move-result v2

    .line 82
    .local v2, "rootLeft":I
    sub-int v3, p4, p2

    add-int/2addr v3, v2

    invoke-virtual {v1, v2, p3, v3, p5}, Landroid/view/View;->layout(IIII)V

    .line 83
    .end local v2    # "rootLeft":I
    goto :goto_1

    .line 84
    :cond_0
    invoke-virtual {v1, p2, p3, p4, p5}, Landroid/view/View;->layout(IIII)V

    .line 78
    .end local v1    # "child":Landroid/view/View;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 87
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 3
    .param p1, "state"    # Landroid/os/Parcelable;

    .line 236
    move-object v0, p1

    check-cast v0, Landroid/os/Bundle;

    .line 237
    .local v0, "savedState":Landroid/os/Bundle;
    const-string v1, "extra_super"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    invoke-super {p0, v1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 238
    const-string v1, "extra_is_opened"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, v2, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->changeMenuVisibility(ZF)V

    .line 239
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 6

    .line 228
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 229
    .local v0, "savedState":Landroid/os/Bundle;
    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    const-string v2, "extra_super"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 230
    iget v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragProgress:F

    float-to-double v1, v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpl-double v5, v1, v3

    if-lez v5, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "extra_is_opened"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 231
    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 72
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V

    .line 73
    const/4 v0, 0x1

    return v0
.end method

.method public openMenu()V
    .locals 1

    .line 141
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->openMenu(Z)V

    .line 142
    return-void
.end method

.method public openMenu(Z)V
    .locals 1
    .param p1, "animated"    # Z

    .line 146
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->changeMenuVisibility(ZF)V

    .line 147
    return-void
.end method

.method public removeDragListener(Lcom/yarolegovich/slidingrootnav/callback/DragListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/yarolegovich/slidingrootnav/callback/DragListener;

    .line 184
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 185
    return-void
.end method

.method public removeDragStateListener(Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;

    .line 188
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragStateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 189
    return-void
.end method

.method public setContentClickableWhenMenuOpened(Z)V
    .locals 0
    .param p1, "contentClickableWhenMenuOpened"    # Z

    .line 159
    iput-boolean p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isContentClickableWhenMenuOpened:Z

    .line 160
    return-void
.end method

.method public setGravity(Lcom/yarolegovich/slidingrootnav/SlideGravity;)V
    .locals 2
    .param p1, "gravity"    # Lcom/yarolegovich/slidingrootnav/SlideGravity;

    .line 171
    invoke-virtual {p1}, Lcom/yarolegovich/slidingrootnav/SlideGravity;->createHelper()Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    move-result-object v0

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->positionHelper:Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;

    .line 172
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;

    invoke-interface {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;->enableEdgeTrackingOn(Landroidx/customview/widget/ViewDragHelper;)V

    .line 173
    return-void
.end method

.method public setMaxDragDistance(I)V
    .locals 0
    .param p1, "maxDragDistance"    # I

    .line 167
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->maxDragDistance:I

    .line 168
    return-void
.end method

.method public setMenuLocked(Z)V
    .locals 0
    .param p1, "locked"    # Z

    .line 151
    iput-boolean p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuLocked:Z

    .line 152
    return-void
.end method

.method public setRootTransformation(Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;)V
    .locals 0
    .param p1, "transformation"    # Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    .line 163
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootTransformation:Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    .line 164
    return-void
.end method

.method public setRootView(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 155
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->rootView:Landroid/view/View;

    .line 156
    return-void
.end method
