.class Lcom/ankit/library_management/fragment/IssuedFragment$1;
.super Ljava/lang/Object;
.source "IssuedFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/IssuedFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/IssuedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/IssuedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/IssuedFragment;

    .line 89
    iput-object p1, p0, Lcom/ankit/library_management/fragment/IssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/IssuedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 92
    iget-object v0, p0, Lcom/ankit/library_management/fragment/IssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/IssuedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/IssuedFragment;->access$000(Lcom/ankit/library_management/fragment/IssuedFragment;)V

    .line 93
    return-void
.end method
