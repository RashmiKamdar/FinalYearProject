.class Lcom/ankit/library_management/LibrarianAccount$2;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianAccount;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianAccount;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianAccount;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianAccount;

    .line 109
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$2;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8
    .param p1, "v"    # Landroid/view/View;

    .line 112
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/ankit/library_management/LibrarianAccount$2;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 113
    .local v0, "dialogBuilder":Landroid/app/AlertDialog$Builder;
    iget-object v1, p0, Lcom/ankit/library_management/LibrarianAccount$2;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-virtual {v1}, Lcom/ankit/library_management/LibrarianAccount;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    .line 114
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f0c0031

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 116
    .local v2, "dialogView":Landroid/view/View;
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 117
    const-string v3, "Change Password"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 118
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 120
    const v3, 0x7f0900aa

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 121
    .local v3, "oldPassword":Landroid/widget/EditText;
    const v4, 0x7f0900a4

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 123
    .local v4, "newPassword":Landroid/widget/EditText;
    new-instance v5, Lcom/ankit/library_management/LibrarianAccount$2$1;

    invoke-direct {v5, p0}, Lcom/ankit/library_management/LibrarianAccount$2$1;-><init>(Lcom/ankit/library_management/LibrarianAccount$2;)V

    const-string v6, "Change"

    invoke-virtual {v0, v6, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 130
    new-instance v5, Lcom/ankit/library_management/LibrarianAccount$2$2;

    invoke-direct {v5, p0}, Lcom/ankit/library_management/LibrarianAccount$2$2;-><init>(Lcom/ankit/library_management/LibrarianAccount$2;)V

    const-string v6, "Cancel"

    invoke-virtual {v0, v6, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 137
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    .line 139
    .local v5, "alertDialog":Landroid/app/AlertDialog;
    new-instance v6, Lcom/ankit/library_management/LibrarianAccount$2$3;

    invoke-direct {v6, p0, v3, v4, v5}, Lcom/ankit/library_management/LibrarianAccount$2$3;-><init>(Lcom/ankit/library_management/LibrarianAccount$2;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    .line 159
    .local v6, "textWatcher":Landroid/text/TextWatcher;
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 160
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 162
    new-instance v7, Lcom/ankit/library_management/LibrarianAccount$2$4;

    invoke-direct {v7, p0, v5, v3, v4}, Lcom/ankit/library_management/LibrarianAccount$2$4;-><init>(Lcom/ankit/library_management/LibrarianAccount$2;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v5, v7}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 187
    invoke-virtual {v5}, Landroid/app/AlertDialog;->show()V

    .line 188
    return-void
.end method
