.class public abstract Lcom/ankit/library_management/Navigation/DrawerItem;
.super Ljava/lang/Object;
.source "DrawerItem.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected isChecked:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    .local p0, "this":Lcom/ankit/library_management/Navigation/DrawerItem;, "Lcom/ankit/library_management/Navigation/DrawerItem<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract bindViewHolder(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public abstract createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            ")TT;"
        }
    .end annotation
.end method

.method public isChecked()Z
    .locals 1

    .line 19
    .local p0, "this":Lcom/ankit/library_management/Navigation/DrawerItem;, "Lcom/ankit/library_management/Navigation/DrawerItem<TT;>;"
    iget-boolean v0, p0, Lcom/ankit/library_management/Navigation/DrawerItem;->isChecked:Z

    return v0
.end method

.method public isSelectable()Z
    .locals 1

    .line 23
    .local p0, "this":Lcom/ankit/library_management/Navigation/DrawerItem;, "Lcom/ankit/library_management/Navigation/DrawerItem<TT;>;"
    const/4 v0, 0x1

    return v0
.end method

.method public setChecked(Z)Lcom/ankit/library_management/Navigation/DrawerItem;
    .locals 0
    .param p1, "isChecked"    # Z

    .line 14
    .local p0, "this":Lcom/ankit/library_management/Navigation/DrawerItem;, "Lcom/ankit/library_management/Navigation/DrawerItem<TT;>;"
    iput-boolean p1, p0, Lcom/ankit/library_management/Navigation/DrawerItem;->isChecked:Z

    .line 15
    return-object p0
.end method
