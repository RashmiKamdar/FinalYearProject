.class Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;
.super Ljava/lang/Object;
.source "UnblockStudentFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    .line 240
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 243
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const v0, 0x7f09005c

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 244
    .local v0, "Email":Landroid/widget/TextView;
    const v1, 0x7f0900a0

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 245
    .local v1, "First":Landroid/widget/TextView;
    const v2, 0x7f0900f2

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 246
    .local v2, "Surname":Landroid/widget/TextView;
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1102(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 247
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1502(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 248
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$902(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 249
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v5, v5, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1500(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v5, v5, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$900(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1602(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 250
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;->this$1:Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v3}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1700(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    .line 251
    return-void
.end method
