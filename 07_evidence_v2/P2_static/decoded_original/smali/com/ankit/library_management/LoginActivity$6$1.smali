.class Lcom/ankit/library_management/LoginActivity$6$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LoginActivity$6;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LoginActivity$6;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LoginActivity$6;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LoginActivity$6;

    .line 321
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$6$1;->this$1:Lcom/ankit/library_management/LoginActivity$6;

    iput-object p2, p0, Lcom/ankit/library_management/LoginActivity$6$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;

    .line 324
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$6$1;->this$1:Lcom/ankit/library_management/LoginActivity$6;

    iget-object v0, v0, Lcom/ankit/library_management/LoginActivity$6;->val$mEditEmail:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 326
    .local v0, "email":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 327
    invoke-static {v0}, Lcom/ankit/library_management/helper/Functions;->isValidEmailAddress(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 328
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity$6$1;->this$1:Lcom/ankit/library_management/LoginActivity$6;

    iget-object v1, v1, Lcom/ankit/library_management/LoginActivity$6;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v1, v0}, Lcom/ankit/library_management/LoginActivity;->access$500(Lcom/ankit/library_management/LoginActivity;Ljava/lang/String;)V

    .line 329
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity$6$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v1}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_0

    .line 331
    :cond_0
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity$6$1;->this$1:Lcom/ankit/library_management/LoginActivity$6;

    iget-object v1, v1, Lcom/ankit/library_management/LoginActivity$6;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v1}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "Email is not valid!"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 334
    :cond_1
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity$6$1;->this$1:Lcom/ankit/library_management/LoginActivity$6;

    iget-object v1, v1, Lcom/ankit/library_management/LoginActivity$6;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v1}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "Fill all values!"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 337
    :goto_0
    return-void
.end method
