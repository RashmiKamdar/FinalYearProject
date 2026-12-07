.class public Lcom/ankit/library_management/Navigation/DrawerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DrawerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;,
        Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private holderFactories:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/ankit/library_management/Navigation/DrawerItem;",
            ">;"
        }
    .end annotation
.end field

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ankit/library_management/Navigation/DrawerItem;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;

.field private viewTypes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/ankit/library_management/Navigation/DrawerItem;",
            ">;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ankit/library_management/Navigation/DrawerItem;",
            ">;)V"
        }
    .end annotation

    .line 21
    .local p1, "items":Ljava/util/List;, "Ljava/util/List<Lcom/ankit/library_management/Navigation/DrawerItem;>;"
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->viewTypes:Ljava/util/Map;

    .line 24
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->holderFactories:Landroid/util/SparseArray;

    .line 26
    invoke-direct {p0}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->processViewTypes()V

    .line 27
    return-void
.end method

.method private processViewTypes()V
    .locals 6

    .line 53
    const/4 v0, 0x0

    .line 54
    .local v0, "type":I
    iget-object v1, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ankit/library_management/Navigation/DrawerItem;

    .line 55
    .local v2, "item":Lcom/ankit/library_management/Navigation/DrawerItem;
    iget-object v3, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->viewTypes:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 56
    iget-object v3, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->viewTypes:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    iget-object v3, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->holderFactories:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 58
    add-int/lit8 v0, v0, 0x1

    .line 60
    .end local v2    # "item":Lcom/ankit/library_management/Navigation/DrawerItem;
    :cond_0
    goto :goto_0

    .line 61
    :cond_1
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 2
    .param p1, "position"    # I

    .line 49
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->viewTypes:Ljava/util/Map;

    iget-object v1, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ankit/library_management/Navigation/DrawerItem;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 13
    check-cast p1, Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->onBindViewHolder(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;I)V
    .locals 1
    .param p1, "holder"    # Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    .param p2, "position"    # I

    .line 39
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ankit/library_management/Navigation/DrawerItem;

    invoke-virtual {v0, p1}, Lcom/ankit/library_management/Navigation/DrawerItem;->bindViewHolder(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;)V

    .line 40
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    .locals 1
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    .line 31
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->holderFactories:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ankit/library_management/Navigation/DrawerItem;

    invoke-virtual {v0, p1}, Lcom/ankit/library_management/Navigation/DrawerItem;->createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;

    move-result-object v0

    .line 32
    .local v0, "holder":Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    invoke-static {v0, p0}, Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;->access$002(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;Lcom/ankit/library_management/Navigation/DrawerAdapter;)Lcom/ankit/library_management/Navigation/DrawerAdapter;

    .line 33
    return-object v0
.end method

.method public setListener(Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;

    .line 87
    iput-object p1, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->listener:Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;

    .line 88
    return-void
.end method

.method public setSelected(I)V
    .locals 4
    .param p1, "position"    # I

    .line 64
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ankit/library_management/Navigation/DrawerItem;

    .line 65
    .local v0, "newChecked":Lcom/ankit/library_management/Navigation/DrawerItem;
    invoke-virtual {v0}, Lcom/ankit/library_management/Navigation/DrawerItem;->isSelectable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 66
    return-void

    .line 69
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 70
    iget-object v2, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ankit/library_management/Navigation/DrawerItem;

    .line 71
    .local v2, "item":Lcom/ankit/library_management/Navigation/DrawerItem;
    invoke-virtual {v2}, Lcom/ankit/library_management/Navigation/DrawerItem;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 72
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/ankit/library_management/Navigation/DrawerItem;->setChecked(Z)Lcom/ankit/library_management/Navigation/DrawerItem;

    .line 73
    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->notifyItemChanged(I)V

    .line 74
    goto :goto_1

    .line 69
    .end local v2    # "item":Lcom/ankit/library_management/Navigation/DrawerItem;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 78
    .end local v1    # "i":I
    :cond_2
    :goto_1
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/Navigation/DrawerItem;->setChecked(Z)Lcom/ankit/library_management/Navigation/DrawerItem;

    .line 79
    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->notifyItemChanged(I)V

    .line 81
    iget-object v1, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter;->listener:Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;

    if-eqz v1, :cond_3

    .line 82
    invoke-interface {v1, p1}, Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;->onItemSelected(I)V

    .line 84
    :cond_3
    return-void
.end method
