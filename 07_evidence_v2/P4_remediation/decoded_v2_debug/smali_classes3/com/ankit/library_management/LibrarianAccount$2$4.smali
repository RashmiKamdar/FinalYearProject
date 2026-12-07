.class Lcom/ankit/library_management/LibrarianAccount$2$4;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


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
.method constructor <init>(Lcom/ankit/library_management/LibrarianAccount$2;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LibrarianAccount$2;

    .line 162
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$2$4;->this$1:Lcom/ankit/library_management/LibrarianAccount$2;

    iput-object p2, p0, Lcom/ankit/library_management/LibrarianAccount$2$4;->val$alertDialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/ankit/library_management/LibrarianAccount$2$4;->val$oldPassword:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/ankit/library_management/LibrarianAccount$2$4;->val$newPassword:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .line 165
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$2$4;->val$alertDialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 166
    .local v0, "b":Landroid/widget/Button;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 168
    new-instance v1, Lcom/ankit/library_management/LibrarianAccount$2$4$1;

    invoke-direct {v1, p0, p1}, Lcom/ankit/library_management/LibrarianAccount$2$4$1;-><init>(Lcom/ankit/library_management/LibrarianAccount$2$4;Landroid/content/DialogInterface;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    return-void
.end method
