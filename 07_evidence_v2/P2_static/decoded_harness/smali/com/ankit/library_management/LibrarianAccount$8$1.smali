.class Lcom/ankit/library_management/LibrarianAccount$8$1;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianAccount$8;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LibrarianAccount$8;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianAccount$8;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LibrarianAccount$8;

    .line 329
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$8$1;->this$1:Lcom/ankit/library_management/LibrarianAccount$8;

    iput-object p2, p0, Lcom/ankit/library_management/LibrarianAccount$8$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .line 333
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$8$1;->this$1:Lcom/ankit/library_management/LibrarianAccount$8;

    iget-object v0, v0, Lcom/ankit/library_management/LibrarianAccount$8;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianAccount;->access$500(Lcom/ankit/library_management/LibrarianAccount;)V

    .line 334
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$8$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 335
    return-void
.end method
