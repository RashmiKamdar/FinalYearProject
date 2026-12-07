.class Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;
.super Ljava/lang/Object;
.source "StudentViewIssuedFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Conformation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

.field final synthetic val$alertDialog:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Landroidx/appcompat/app/AlertDialog;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 303
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;->val$alertDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .line 306
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;->val$alertDialog:Landroidx/appcompat/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 308
    .local v0, "b":Landroid/widget/Button;
    new-instance v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9$1;

    invoke-direct {v1, p0, p1}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9$1;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;Landroid/content/DialogInterface;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    return-void
.end method
