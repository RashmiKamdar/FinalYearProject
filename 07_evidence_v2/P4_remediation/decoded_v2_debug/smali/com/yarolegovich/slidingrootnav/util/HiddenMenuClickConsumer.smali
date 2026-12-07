.class public Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;
.super Landroid/view/View;
.source "HiddenMenuClickConsumer.java"


# instance fields
.field private menuHost:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 23
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;->menuHost:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuClosed()Z

    move-result v0

    return v0
.end method

.method public setMenuHost(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V
    .locals 0
    .param p1, "layout"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 27
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;->menuHost:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 28
    return-void
.end method
