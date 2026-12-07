.class Lcom/ankit/library_management/StudentAccount$8$1;
.super Ljava/lang/Object;
.source "StudentAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentAccount$8;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/StudentAccount$8;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentAccount$8;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/StudentAccount$8;

    .line 335
    iput-object p1, p0, Lcom/ankit/library_management/StudentAccount$8$1;->this$1:Lcom/ankit/library_management/StudentAccount$8;

    iput-object p2, p0, Lcom/ankit/library_management/StudentAccount$8$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .line 339
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount$8$1;->this$1:Lcom/ankit/library_management/StudentAccount$8;

    iget-object v0, v0, Lcom/ankit/library_management/StudentAccount$8;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-static {v0}, Lcom/ankit/library_management/StudentAccount;->access$500(Lcom/ankit/library_management/StudentAccount;)V

    .line 340
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount$8$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 341
    return-void
.end method
