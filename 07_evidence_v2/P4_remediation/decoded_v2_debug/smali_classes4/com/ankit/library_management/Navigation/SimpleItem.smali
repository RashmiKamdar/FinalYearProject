.class public Lcom/ankit/library_management/Navigation/SimpleItem;
.super Lcom/ankit/library_management/Navigation/DrawerItem;
.source "SimpleItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ankit/library_management/Navigation/DrawerItem<",
        "Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private icon:Landroid/graphics/drawable/Drawable;

.field private normalItemIconTint:I

.field private normalItemTextTint:I

.field private selectedItemIconTint:I

.field private selectedItemTextTint:I

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
    .locals 0
    .param p1, "icon"    # Landroid/graphics/drawable/Drawable;
    .param p2, "title"    # Ljava/lang/String;

    .line 23
    invoke-direct {p0}, Lcom/ankit/library_management/Navigation/DrawerItem;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 25
    iput-object p2, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->title:Ljava/lang/String;

    .line 26
    return-void
.end method


# virtual methods
.method public bridge synthetic bindViewHolder(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;)V
    .locals 0

    .line 12
    check-cast p1, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Navigation/SimpleItem;->bindViewHolder(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)V

    return-void
.end method

.method public bindViewHolder(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)V
    .locals 2
    .param p1, "holder"    # Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;

    .line 37
    invoke-static {p1}, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->access$000(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    invoke-static {p1}, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->access$100(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 40
    invoke-static {p1}, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->access$000(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->isChecked:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->selectedItemTextTint:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->normalItemTextTint:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    invoke-static {p1}, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->access$100(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->isChecked:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->selectedItemIconTint:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->normalItemIconTint:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 42
    return-void
.end method

.method public bridge synthetic createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    .locals 0

    .line 12
    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Navigation/SimpleItem;->createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public createViewHolder(Landroid/view/ViewGroup;)Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;
    .locals 3
    .param p1, "parent"    # Landroid/view/ViewGroup;

    .line 30
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 31
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f0c004d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 32
    .local v1, "v":Landroid/view/View;
    new-instance v2, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;

    invoke-direct {v2, v1}, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v2
.end method

.method public withIconTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;
    .locals 0
    .param p1, "normalItemIconTint"    # I

    .line 55
    iput p1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->normalItemIconTint:I

    .line 56
    return-object p0
.end method

.method public withSelectedIconTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;
    .locals 0
    .param p1, "selectedItemIconTint"    # I

    .line 45
    iput p1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->selectedItemIconTint:I

    .line 46
    return-object p0
.end method

.method public withSelectedTextTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;
    .locals 0
    .param p1, "selectedItemTextTint"    # I

    .line 50
    iput p1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->selectedItemTextTint:I

    .line 51
    return-object p0
.end method

.method public withTextTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;
    .locals 0
    .param p1, "normalItemTextTint"    # I

    .line 60
    iput p1, p0, Lcom/ankit/library_management/Navigation/SimpleItem;->normalItemTextTint:I

    .line 61
    return-object p0
.end method
