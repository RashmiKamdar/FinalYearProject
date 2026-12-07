.class Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;
.super Ljava/lang/Object;
.source "BlockUnblockUserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    .line 79
    iput-object p1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    iput-object p2, p0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 82
    iget-object v0, p0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 83
    iget-object v0, p0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    iget-object v0, v0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;->this$0:Lcom/ankit/library_management/BlockUnblockUserActivity;

    invoke-static {v0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    iget-object v1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    iget-object v1, v1, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;->this$0:Lcom/ankit/library_management/BlockUnblockUserActivity;

    invoke-direct {v0, v1}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;-><init>(Lcom/ankit/library_management/BlockUnblockUserActivity;)V

    .line 85
    .local v0, "alert":Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;
    iget-object v1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    iget-object v1, v1, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;->this$0:Lcom/ankit/library_management/BlockUnblockUserActivity;

    const-string v2, "Please, enable internet connection before using this app !!"

    invoke-virtual {v0, v1, v2}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 87
    .end local v0    # "alert":Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;
    :cond_0
    return-void
.end method
