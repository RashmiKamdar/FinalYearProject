.class Lcom/ankit/library_management/LibrarianHomeActivity$11$1;
.super Ljava/lang/Object;
.source "LibrarianHomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianHomeActivity$11;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LibrarianHomeActivity$11;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity$11;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LibrarianHomeActivity$11;

    .line 579
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$11$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$11;

    iput-object p2, p0, Lcom/ankit/library_management/LibrarianHomeActivity$11$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .line 583
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$11$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$11;

    iget-object v0, v0, Lcom/ankit/library_management/LibrarianHomeActivity$11;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$1000(Lcom/ankit/library_management/LibrarianHomeActivity;)V

    .line 584
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$11$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 585
    return-void
.end method
