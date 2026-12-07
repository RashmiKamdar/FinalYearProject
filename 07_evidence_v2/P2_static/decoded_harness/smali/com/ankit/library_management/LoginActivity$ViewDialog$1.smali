.class Lcom/ankit/library_management/LoginActivity$ViewDialog$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LoginActivity$ViewDialog;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LoginActivity$ViewDialog;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LoginActivity$ViewDialog;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LoginActivity$ViewDialog;

    .line 189
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$ViewDialog$1;->this$1:Lcom/ankit/library_management/LoginActivity$ViewDialog;

    iput-object p2, p0, Lcom/ankit/library_management/LoginActivity$ViewDialog$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 192
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$ViewDialog$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 193
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$ViewDialog$1;->this$1:Lcom/ankit/library_management/LoginActivity$ViewDialog;

    iget-object v0, v0, Lcom/ankit/library_management/LoginActivity$ViewDialog;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LoginActivity;->access$000(Lcom/ankit/library_management/LoginActivity;)V

    .line 194
    return-void
.end method
