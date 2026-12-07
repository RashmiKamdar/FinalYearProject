.class public Lcom/ankit/library_management/Navigation/SpaceItem;
.super Lcom/ankit/library_management/Navigation/DrawerItem;
.source "SpaceItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ankit/library_management/Navigation/DrawerItem<",
        "Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private spaceDp:I


# direct methods
.method public constructor <init>(I)V
    .locals 0
    .param p1, "spaceDp"    # I

    .line 11
    invoke-direct {p0}, Lcom/ankit/library_management/Navigation/DrawerItem;-><init>()V

    .line 12
    iput p1, p0, Lcom/ankit/library_management/Navigation/SpaceItem;->spaceDp:I

    .line 13
    return-void
.end method


# virtual methods
.method public bridge synthetic bindViewHolder(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;)V
    .locals 0

    .line 7
    check-cast p1, Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Navigation/SpaceItem;->bindViewHolder(Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;)V

    return-void
.end method

.method public bindViewHolder(Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;)V
    .locals 0
    .param p1, "holder"    # Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;

    .line 29
    return-void
.end method

.method public bridge synthetic createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    .locals 0

    .line 7
    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Navigation/SpaceItem;->createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;
    .locals 5
    .param p1, "parent"    # Landroid/view/ViewGroup;

    .line 17
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 18
    .local v0, "c":Landroid/content/Context;
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    .local v1, "view":Landroid/view/View;
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    iget v3, p0, Lcom/ankit/library_management/Navigation/SpaceItem;->spaceDp:I

    int-to-float v3, v3

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 20
    .local v2, "height":I
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 23
    new-instance v3, Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;

    invoke-direct {v3, v1}, Lcom/ankit/library_management/Navigation/SpaceItem$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v3
.end method

.method public isSelectable()Z
    .locals 1

    .line 33
    const/4 v0, 0x0

    return v0
.end method
