.class Lcom/ankit/library_management/StudentAccount$2$4$1;
.super Ljava/lang/Object;
.source "StudentAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentAccount$2$4;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/ankit/library_management/StudentAccount$2$4;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentAccount$2$4;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$2"    # Lcom/ankit/library_management/StudentAccount$2$4;

    .line 201
    iput-object p1, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->this$2:Lcom/ankit/library_management/StudentAccount$2$4;

    iput-object p2, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "view"    # Landroid/view/View;

    .line 204
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->this$2:Lcom/ankit/library_management/StudentAccount$2$4;

    iget-object v0, v0, Lcom/ankit/library_management/StudentAccount$2$4;->this$1:Lcom/ankit/library_management/StudentAccount$2;

    iget-object v0, v0, Lcom/ankit/library_management/StudentAccount$2;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-static {v0}, Lcom/ankit/library_management/StudentAccount;->access$100(Lcom/ankit/library_management/StudentAccount;)Ljava/util/HashMap;

    move-result-object v0

    const-string v1, "email"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 205
    .local v0, "email":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->this$2:Lcom/ankit/library_management/StudentAccount$2$4;

    iget-object v1, v1, Lcom/ankit/library_management/StudentAccount$2$4;->val$oldPassword:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 206
    .local v1, "old_pass":Ljava/lang/String;
    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->this$2:Lcom/ankit/library_management/StudentAccount$2$4;

    iget-object v2, v2, Lcom/ankit/library_management/StudentAccount$2$4;->val$newPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 208
    .local v2, "new_pass":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 209
    iget-object v3, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->this$2:Lcom/ankit/library_management/StudentAccount$2$4;

    iget-object v3, v3, Lcom/ankit/library_management/StudentAccount$2$4;->this$1:Lcom/ankit/library_management/StudentAccount$2;

    iget-object v3, v3, Lcom/ankit/library_management/StudentAccount$2;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-static {v3, v0, v1, v2}, Lcom/ankit/library_management/StudentAccount;->access$200(Lcom/ankit/library_management/StudentAccount;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iget-object v3, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v3}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_0

    .line 212
    :cond_0
    iget-object v3, p0, Lcom/ankit/library_management/StudentAccount$2$4$1;->this$2:Lcom/ankit/library_management/StudentAccount$2$4;

    iget-object v3, v3, Lcom/ankit/library_management/StudentAccount$2$4;->this$1:Lcom/ankit/library_management/StudentAccount$2;

    iget-object v3, v3, Lcom/ankit/library_management/StudentAccount$2;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-virtual {v3}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "Fill all values!"

    invoke-static {v3, v5, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 215
    :goto_0
    return-void
.end method
