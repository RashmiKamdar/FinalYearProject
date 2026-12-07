.class public Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
.super Ljava/lang/Object;
.source "SlidingRootNavBuilder.java"


# static fields
.field private static final DEFAULT_DRAG_DIST_DP:I = 0xb4

.field private static final DEFAULT_END_ELEVATION_DP:I = 0x8

.field private static final DEFAULT_END_SCALE:F = 0.65f


# instance fields
.field private activity:Landroid/app/Activity;

.field private contentView:Landroid/view/ViewGroup;

.field private dragDistance:I

.field private dragListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yarolegovich/slidingrootnav/callback/DragListener;",
            ">;"
        }
    .end annotation
.end field

.field private dragStateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private gravity:Lcom/yarolegovich/slidingrootnav/SlideGravity;

.field private isContentClickableWhenMenuOpened:Z

.field private isMenuLocked:Z

.field private isMenuOpened:Z

.field private menuLayoutRes:I

.field private menuView:Landroid/view/View;

.field private savedState:Landroid/os/Bundle;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

.field private transformations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragListeners:Ljava/util/List;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragStateListeners:Ljava/util/List;

    .line 71
    sget-object v0, Lcom/yarolegovich/slidingrootnav/SlideGravity;->LEFT:Lcom/yarolegovich/slidingrootnav/SlideGravity;

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->gravity:Lcom/yarolegovich/slidingrootnav/SlideGravity;

    .line 72
    const/16 v0, 0xb4

    invoke-direct {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dpToPx(I)I

    move-result v0

    iput v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragDistance:I

    .line 73
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isContentClickableWhenMenuOpened:Z

    .line 74
    return-void
.end method

.method private createAndInitNewRoot(Landroid/view/View;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .locals 3
    .param p1, "oldRoot"    # Landroid/view/View;

    .line 201
    new-instance v0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;-><init>(Landroid/content/Context;)V

    .line 202
    .local v0, "newRoot":Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    sget v1, Lcom/yarolegovich/slidingrootnav/R$id;->srn_root_layout:I

    invoke-virtual {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setId(I)V

    .line 203
    invoke-direct {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->createCompositeTransformation()Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setRootTransformation(Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;)V

    .line 204
    iget v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragDistance:I

    invoke-virtual {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setMaxDragDistance(I)V

    .line 205
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->gravity:Lcom/yarolegovich/slidingrootnav/SlideGravity;

    invoke-virtual {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setGravity(Lcom/yarolegovich/slidingrootnav/SlideGravity;)V

    .line 206
    invoke-virtual {v0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setRootView(Landroid/view/View;)V

    .line 207
    iget-boolean v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isContentClickableWhenMenuOpened:Z

    invoke-virtual {v0, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setContentClickableWhenMenuOpened(Z)V

    .line 208
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yarolegovich/slidingrootnav/callback/DragListener;

    .line 209
    .local v2, "l":Lcom/yarolegovich/slidingrootnav/callback/DragListener;
    invoke-virtual {v0, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addDragListener(Lcom/yarolegovich/slidingrootnav/callback/DragListener;)V

    .line 210
    .end local v2    # "l":Lcom/yarolegovich/slidingrootnav/callback/DragListener;
    goto :goto_0

    .line 211
    :cond_0
    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragStateListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;

    .line 212
    .local v2, "l":Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;
    invoke-virtual {v0, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addDragStateListener(Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;)V

    .line 213
    .end local v2    # "l":Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;
    goto :goto_1

    .line 214
    :cond_1
    return-object v0
.end method

.method private createCompositeTransformation()Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;
    .locals 5

    .line 238
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    new-instance v0, Lcom/yarolegovich/slidingrootnav/transform/CompositeTransformation;

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    const/4 v2, 0x0

    new-instance v3, Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;

    const v4, 0x3f266666    # 0.65f

    invoke-direct {v3, v4}, Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;-><init>(F)V

    aput-object v3, v1, v2

    const/4 v2, 0x1

    new-instance v3, Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;

    const/16 v4, 0x8

    .line 241
    invoke-direct {p0, v4}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dpToPx(I)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v3, v4}, Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;-><init>(F)V

    aput-object v3, v1, v2

    .line 239
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/yarolegovich/slidingrootnav/transform/CompositeTransformation;-><init>(Ljava/util/List;)V

    return-object v0

    .line 243
    :cond_0
    new-instance v0, Lcom/yarolegovich/slidingrootnav/transform/CompositeTransformation;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/yarolegovich/slidingrootnav/transform/CompositeTransformation;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private dpToPx(I)I
    .locals 2
    .param p1, "dp"    # I

    .line 262
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, p1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private getContentView()Landroid/view/ViewGroup;
    .locals 3

    .line 218
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->contentView:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->contentView:Landroid/view/ViewGroup;

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->contentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 224
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->contentView:Landroid/view/ViewGroup;

    return-object v0

    .line 222
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    sget v2, Lcom/yarolegovich/slidingrootnav/R$string;->srn_ex_bad_content_view:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getMenuViewFor(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;
    .locals 3
    .param p1, "parent"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    .line 228
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuView:Landroid/view/View;

    if-nez v0, :cond_1

    .line 229
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuLayoutRes:I

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuLayoutRes:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuView:Landroid/view/View;

    goto :goto_0

    .line 230
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    sget v2, Lcom/yarolegovich/slidingrootnav/R$string;->srn_ex_no_menu_view:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuView:Landroid/view/View;

    return-object v0
.end method


# virtual methods
.method public addDragListener(Lcom/yarolegovich/slidingrootnav/callback/DragListener;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 1
    .param p1, "dragListener"    # Lcom/yarolegovich/slidingrootnav/callback/DragListener;

    .line 159
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    return-object p0
.end method

.method public addDragStateListener(Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 1
    .param p1, "dragStateListener"    # Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;

    .line 164
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragStateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    return-object p0
.end method

.method public addRootTransformation(Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 1
    .param p1, "transformation"    # Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;

    .line 154
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    return-object p0
.end method

.method protected initToolbarMenuVisibilityToggle(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Landroid/view/View;)V
    .locals 8
    .param p1, "sideNav"    # Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    .param p2, "drawer"    # Landroid/view/View;

    .line 248
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->toolbar:Landroidx/appcompat/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 249
    new-instance v0, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;

    iget-object v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;-><init>(Landroid/content/Context;)V

    .line 250
    .local v0, "dlAdapter":Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;
    invoke-virtual {v0, p1}, Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;->setAdaptee(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V

    .line 251
    new-instance v1, Landroidx/appcompat/app/ActionBarDrawerToggle;

    iget-object v3, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    iget-object v5, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->toolbar:Landroidx/appcompat/widget/Toolbar;

    sget v6, Lcom/yarolegovich/slidingrootnav/R$string;->srn_drawer_open:I

    sget v7, Lcom/yarolegovich/slidingrootnav/R$string;->srn_drawer_close:I

    move-object v2, v1

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, Landroidx/appcompat/app/ActionBarDrawerToggle;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    .line 254
    .local v1, "toggle":Landroidx/appcompat/app/ActionBarDrawerToggle;
    invoke-virtual {v1}, Landroidx/appcompat/app/ActionBarDrawerToggle;->syncState()V

    .line 255
    new-instance v2, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;

    invoke-direct {v2, v1, p2}, Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;-><init>(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;Landroid/view/View;)V

    .line 256
    .local v2, "listenerAdapter":Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;
    invoke-virtual {p1, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addDragListener(Lcom/yarolegovich/slidingrootnav/callback/DragListener;)V

    .line 257
    invoke-virtual {p1, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addDragStateListener(Lcom/yarolegovich/slidingrootnav/callback/DragStateListener;)V

    .line 259
    .end local v0    # "dlAdapter":Lcom/yarolegovich/slidingrootnav/util/ActionBarToggleAdapter;
    .end local v1    # "toggle":Landroidx/appcompat/app/ActionBarDrawerToggle;
    .end local v2    # "listenerAdapter":Lcom/yarolegovich/slidingrootnav/util/DrawerListenerAdapter;
    :cond_0
    return-void
.end method

.method public inject()Lcom/yarolegovich/slidingrootnav/SlidingRootNav;
    .locals 7

    .line 169
    invoke-direct {p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->getContentView()Landroid/view/ViewGroup;

    move-result-object v0

    .line 171
    .local v0, "contentView":Landroid/view/ViewGroup;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 172
    .local v2, "oldRoot":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 174
    invoke-direct {p0, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->createAndInitNewRoot(Landroid/view/View;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;

    move-result-object v3

    .line 176
    .local v3, "newRoot":Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;
    invoke-direct {p0, v3}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->getMenuViewFor(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)Landroid/view/View;

    move-result-object v4

    .line 178
    .local v4, "menu":Landroid/view/View;
    invoke-virtual {p0, v3, v4}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->initToolbarMenuVisibilityToggle(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;Landroid/view/View;)V

    .line 180
    new-instance v5, Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;

    iget-object v6, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;-><init>(Landroid/content/Context;)V

    .line 181
    .local v5, "clickConsumer":Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;
    invoke-virtual {v5, v3}, Lcom/yarolegovich/slidingrootnav/util/HiddenMenuClickConsumer;->setMenuHost(Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;)V

    .line 183
    invoke-virtual {v3, v4}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addView(Landroid/view/View;)V

    .line 184
    invoke-virtual {v3, v5}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addView(Landroid/view/View;)V

    .line 185
    invoke-virtual {v3, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->addView(Landroid/view/View;)V

    .line 187
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 189
    iget-object v6, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->savedState:Landroid/os/Bundle;

    if-nez v6, :cond_0

    .line 190
    iget-boolean v6, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isMenuOpened:Z

    if-eqz v6, :cond_0

    .line 191
    invoke-virtual {v3, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->openMenu(Z)V

    .line 195
    :cond_0
    iget-boolean v1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isMenuLocked:Z

    invoke-virtual {v3, v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavLayout;->setMenuLocked(Z)V

    .line 197
    return-object v3
.end method

.method public withContentClickableWhenMenuOpened(Z)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "clickable"    # Z

    .line 117
    iput-boolean p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isContentClickableWhenMenuOpened:Z

    .line 118
    return-object p0
.end method

.method public withContentView(Landroid/view/ViewGroup;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "cv"    # Landroid/view/ViewGroup;

    .line 97
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->contentView:Landroid/view/ViewGroup;

    .line 98
    return-object p0
.end method

.method public withDragDistance(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 1
    .param p1, "dp"    # I

    .line 122
    invoke-direct {p0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dpToPx(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withDragDistancePx(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v0

    return-object v0
.end method

.method public withDragDistancePx(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "px"    # I

    .line 126
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dragDistance:I

    .line 127
    return-object p0
.end method

.method public withGravity(Lcom/yarolegovich/slidingrootnav/SlideGravity;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "g"    # Lcom/yarolegovich/slidingrootnav/SlideGravity;

    .line 92
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->gravity:Lcom/yarolegovich/slidingrootnav/SlideGravity;

    .line 93
    return-object p0
.end method

.method public withMenuLayout(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "layout"    # I

    .line 82
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuLayoutRes:I

    .line 83
    return-object p0
.end method

.method public withMenuLocked(Z)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "locked"    # Z

    .line 102
    iput-boolean p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isMenuLocked:Z

    .line 103
    return-object p0
.end method

.method public withMenuOpened(Z)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "opened"    # Z

    .line 112
    iput-boolean p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->isMenuOpened:Z

    .line 113
    return-object p0
.end method

.method public withMenuView(Landroid/view/View;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 77
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->menuView:Landroid/view/View;

    .line 78
    return-object p0
.end method

.method public withRootViewElevation(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 1
    .param p1, "elevation"    # I

    .line 136
    invoke-direct {p0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dpToPx(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withRootViewElevationPx(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v0

    return-object v0
.end method

.method public withRootViewElevationPx(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 3
    .param p1, "elevation"    # I

    .line 140
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    new-instance v1, Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;

    int-to-float v2, p1

    invoke-direct {v1, v2}, Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;-><init>(F)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    return-object p0
.end method

.method public withRootViewScale(F)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 2
    .param p1, "scale"    # F

    .line 131
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    new-instance v1, Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;

    invoke-direct {v1, p1}, Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;-><init>(F)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    return-object p0
.end method

.method public withRootViewYTranslation(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 1
    .param p1, "translation"    # I

    .line 145
    invoke-direct {p0, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->dpToPx(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withRootViewYTranslationPx(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v0

    return-object v0
.end method

.method public withRootViewYTranslationPx(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 3
    .param p1, "translation"    # I

    .line 149
    iget-object v0, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->transformations:Ljava/util/List;

    new-instance v1, Lcom/yarolegovich/slidingrootnav/transform/YTranslationTransformation;

    int-to-float v2, p1

    invoke-direct {v1, v2}, Lcom/yarolegovich/slidingrootnav/transform/YTranslationTransformation;-><init>(F)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    return-object p0
.end method

.method public withSavedState(Landroid/os/Bundle;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "state"    # Landroid/os/Bundle;

    .line 107
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->savedState:Landroid/os/Bundle;

    .line 108
    return-object p0
.end method

.method public withToolbarMenuToggle(Landroidx/appcompat/widget/Toolbar;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;
    .locals 0
    .param p1, "tb"    # Landroidx/appcompat/widget/Toolbar;

    .line 87
    iput-object p1, p0, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 88
    return-object p0
.end method
