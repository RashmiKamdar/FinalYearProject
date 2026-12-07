.class Lcom/ankit/library_management/LibrarianAccount$2$3;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianAccount$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LibrarianAccount$2;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;

.field final synthetic val$newPassword:Landroid/widget/EditText;

.field final synthetic val$oldPassword:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianAccount$2;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LibrarianAccount$2;

    .line 139
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->this$1:Lcom/ankit/library_management/LibrarianAccount$2;

    iput-object p2, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$oldPassword:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$newPassword:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .line 156
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 142
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 146
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$oldPassword:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v1, -0x1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$newPassword:Landroid/widget/EditText;

    .line 147
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 148
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$2$3;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 152
    :goto_0
    return-void
.end method
