.class Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;
.super Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
.source "SimpleItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/Navigation/SimpleItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field private icon:Landroid/widget/ImageView;

.field private title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1
    .param p1, "itemView"    # Landroid/view/View;

    .line 70
    invoke-direct {p0, p1}, Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    .line 71
    const v0, 0x7f090075

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->icon:Landroid/widget/ImageView;

    .line 72
    const v0, 0x7f090105

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->title:Landroid/widget/TextView;

    .line 73
    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;

    .line 64
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->title:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;

    .line 64
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/SimpleItem$ViewHolder;->icon:Landroid/widget/ImageView;

    return-object v0
.end method
