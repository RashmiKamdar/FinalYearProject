.class public Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;
.super Landroidx/drawerlayout/widget/DrawerLayout;
.source "ActionBarToggleAdapter.java"


# instance fields
.field private adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 17
    invoke-direct {p0, p1}, Landroidx/drawerlayout/widget/DrawerLayout;-><init>(Landroid/content/Context;)V

    .line 18
    return-void
.end method


# virtual methods
.method public closeDrawer(I)V
    .locals 1
    .param p1, "gravity"    # I

    .line 27
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->closeMenu()V

    .line 28
    return-void
.end method

.method public getDrawerLockMode(I)I
    .locals 1
    .param p1, "edgeGravity"    # I

    .line 37
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 38
    const/4 v0, 0x1

    return v0

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuClosed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 40
    const/4 v0, 0x2

    return v0

    .line 42
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isDrawerVisible(I)Z
    .locals 1
    .param p1, "drawerGravity"    # I

    .line 32
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->isMenuClosed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public openDrawer(I)V
    .locals 1
    .param p1, "gravity"    # I

    .line 22
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    invoke-virtual {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->openMenu()V

    .line 23
    return-void
.end method

.method public setAdaptee(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V
    .locals 0
    .param p1, "adaptee"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 47
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->adaptee:Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 48
    return-void
.end method
