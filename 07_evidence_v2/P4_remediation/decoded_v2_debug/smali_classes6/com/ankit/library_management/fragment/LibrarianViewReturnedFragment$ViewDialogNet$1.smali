.class Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;
.super Ljava/lang/Object;
.source "LibrarianViewReturnedFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

    .line 212
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 215
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 216
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 217
    new-instance v0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-direct {v0, v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;-><init>(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)V

    .line 218
    .local v0, "alert":Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "Please, enable internet connection before using this app !!"

    invoke-virtual {v0, v1, v2}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 220
    .end local v0    # "alert":Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$ViewDialogNet;
    :cond_0
    return-void
.end method
