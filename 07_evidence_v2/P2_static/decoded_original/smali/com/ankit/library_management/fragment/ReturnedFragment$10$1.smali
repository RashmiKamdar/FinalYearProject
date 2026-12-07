.class Lcom/ankit/library_management/fragment/ReturnedFragment$10$1;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment$10;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$10;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment$10;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/ReturnedFragment$10;

    .line 321
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$10$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$10;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$10$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .line 325
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$10$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$10;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/ReturnedFragment$10;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$10$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$10;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$10;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1500(Lcom/ankit/library_management/fragment/ReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1600(Lcom/ankit/library_management/fragment/ReturnedFragment;Ljava/lang/String;)V

    .line 326
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$10$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 327
    return-void
.end method
