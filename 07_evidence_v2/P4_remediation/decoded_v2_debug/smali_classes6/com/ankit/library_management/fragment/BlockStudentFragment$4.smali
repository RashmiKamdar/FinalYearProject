.class Lcom/ankit/library_management/fragment/BlockStudentFragment$4;
.super Ljava/lang/Object;
.source "BlockStudentFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/BlockStudentFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/BlockStudentFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/BlockStudentFragment;

    .line 121
    iput-object p1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 125
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$000(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Select Lecture"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "Please select lecture !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$100(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Select Batch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 129
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "Please select batch !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 131
    :cond_1
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$200(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Select Semester"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 132
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "Please select semester !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 135
    :cond_2
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$300(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 136
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$400(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 137
    iget-object v0, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$000(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$100(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-static {v3}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$200(Lcom/ankit/library_management/fragment/BlockStudentFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/ankit/library_management/fragment/BlockStudentFragment;->access$500(Lcom/ankit/library_management/fragment/BlockStudentFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    :goto_0
    return-void
.end method
