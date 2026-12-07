.class Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;
.super Ljava/lang/Object;
.source "UnblockStudentFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/UnblockStudentFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 119
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 123
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$000(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Select Lecture"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "Please select lecture !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Select Batch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 127
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "Please select batch !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 129
    :cond_1
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$200(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Select Semester"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 130
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "Please select semester !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 133
    :cond_2
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 134
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$400(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 135
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$000(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v3}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$200(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$500(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    :goto_0
    return-void
.end method
