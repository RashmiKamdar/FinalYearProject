.class Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;
.super Ljava/lang/Object;
.source "UnblockStudentFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

.field final synthetic val$dialog:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

    .line 359
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .line 362
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    iget-object v1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1800(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1900(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13$1;->val$dialog:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 364
    return-void
.end method
