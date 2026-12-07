.class abstract Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DrawerAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/Navigation/DrawerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "ViewHolder"
.end annotation


# instance fields
.field private adapter:Lcom/ankit/library_management/Navigation/DrawerAdapter;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    .param p1, "itemView"    # Landroid/view/View;

    .line 95
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 96
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    return-void
.end method

.method static synthetic access$002(Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;Lcom/ankit/library_management/Navigation/DrawerAdapter;)Lcom/ankit/library_management/Navigation/DrawerAdapter;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;
    .param p1, "x1"    # Lcom/ankit/library_management/Navigation/DrawerAdapter;

    .line 90
    iput-object p1, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;->adapter:Lcom/ankit/library_management/Navigation/DrawerAdapter;

    return-object p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 101
    iget-object v0, p0, Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;->adapter:Lcom/ankit/library_management/Navigation/DrawerAdapter;

    invoke-virtual {p0}, Lcom/ankit/library_management/Navigation/DrawerAdapter$ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->setSelected(I)V

    .line 102
    return-void
.end method
