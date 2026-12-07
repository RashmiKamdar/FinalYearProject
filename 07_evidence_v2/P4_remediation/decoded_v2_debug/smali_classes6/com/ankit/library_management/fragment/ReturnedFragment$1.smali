.class Lcom/ankit/library_management/fragment/ReturnedFragment$1;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 92
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 95
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$000(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    .line 96
    return-void
.end method
