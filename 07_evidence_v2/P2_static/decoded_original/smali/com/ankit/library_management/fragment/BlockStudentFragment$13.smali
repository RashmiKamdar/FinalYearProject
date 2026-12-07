.class Lcom/ankit/library_management/fragment/BlockStudentFragment$13;
.super Ljava/lang/Object;
.source "BlockStudentFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/BlockStudentFragment;->Conformation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

.field final synthetic val$alertDialog:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/BlockStudentFragment;Landroidx/appcompat/app/AlertDialog;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/BlockStudentFragment;

    .line 353
    iput-object p1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$13;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$13;->val$alertDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .line 356
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$13;->val$alertDialog:Landroidx/appcompat/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 358
    .local v0, "b":Landroid/widget/Button;
    new-instance v1, Lcom/ankit/library_management/fragment/BlockStudentFragment$13$1;

    invoke-direct {v1, p0, p1}, Lcom/ankit/library_management/fragment/BlockStudentFragment$13$1;-><init>(Lcom/ankit/library_management/fragment/BlockStudentFragment$13;Landroid/content/DialogInterface;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    return-void
.end method
