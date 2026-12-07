.class Lcom/ankit/library_management/LoginActivity$6;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LoginActivity;->forgotPasswordDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LoginActivity;

.field final synthetic val$alertDialog:Landroidx/appcompat/app/AlertDialog;

.field final synthetic val$mEditEmail:Lcom/google/android/material/textfield/TextInputLayout;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LoginActivity;Landroidx/appcompat/app/AlertDialog;Lcom/google/android/material/textfield/TextInputLayout;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LoginActivity;

    .line 307
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$6;->this$0:Lcom/ankit/library_management/LoginActivity;

    iput-object p2, p0, Lcom/ankit/library_management/LoginActivity$6;->val$alertDialog:Landroidx/appcompat/app/AlertDialog;

    iput-object p3, p0, Lcom/ankit/library_management/LoginActivity$6;->val$mEditEmail:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .line 310
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$6;->val$alertDialog:Landroidx/appcompat/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 311
    .local v0, "b":Landroid/widget/Button;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 313
    new-instance v1, Lcom/ankit/library_management/LoginActivity$6$1;

    invoke-direct {v1, p0, p1}, Lcom/ankit/library_management/LoginActivity$6$1;-><init>(Lcom/ankit/library_management/LoginActivity$6;Landroid/content/DialogInterface;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 331
    return-void
.end method
