.class public Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;
.super Ljava/lang/Object;
.source "DrawerListenerAdapter.java"

# interfaces
.implements Lcom/yarolegovich/slidingrootnav/callback/DragListener;
.implements Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;


# instance fields
.field private adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

.field private drawer:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;Landroid/view/View;)V
    .locals 0
    .param p1, "adaptee"    # Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;
    .param p2, "drawer"    # Landroid/view/View;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    .line 20
    iput-object p2, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->drawer:Landroid/view/View;

    .line 21
    return-void
.end method


# virtual methods
.method public onDrag(F)V
    .locals 2
    .param p1, "progress"    # F

    .line 25
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->drawer:Landroid/view/View;

    invoke-interface {v0, v1, p1}, Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;->onDrawerSlide(Landroid/view/View;F)V

    .line 26
    return-void
.end method

.method public onDragEnd(Z)V
    .locals 2
    .param p1, "isMenuOpened"    # Z

    .line 35
    if-eqz p1, :cond_0

    .line 36
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->drawer:Landroid/view/View;

    invoke-interface {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;->onDrawerOpened(Landroid/view/View;)V

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->drawer:Landroid/view/View;

    invoke-interface {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;->onDrawerClosed(Landroid/view/View;)V

    .line 40
    :goto_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;->onDrawerStateChanged(I)V

    .line 41
    return-void
.end method

.method public onDragStart()V
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;->adaptee:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;->onDrawerStateChanged(I)V

    .line 31
    return-void
.end method
