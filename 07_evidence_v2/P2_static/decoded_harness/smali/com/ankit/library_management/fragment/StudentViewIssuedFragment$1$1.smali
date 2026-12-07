.class Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;
.super Ljava/lang/Object;
.source "StudentViewIssuedFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    .line 169
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9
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

    .line 173
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const v0, 0x7f0900a0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 174
    .local v0, "Name":Landroid/widget/TextView;
    const v1, 0x7f090115

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 175
    .local v1, "Urn":Landroid/widget/TextView;
    const v2, 0x7f09005c

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 176
    .local v2, "Eml":Landroid/widget/TextView;
    const v3, 0x7f0900b2

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 177
    .local v3, "Phone":Landroid/widget/TextView;
    const v4, 0x7f09002e

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 178
    .local v4, "BookName":Landroid/widget/TextView;
    const v5, 0x7f090026

    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 179
    .local v5, "AuthorName":Landroid/widget/TextView;
    const v6, 0x7f0900b9

    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 181
    .local v6, "Publication":Landroid/widget/TextView;
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 182
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1502(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 183
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$402(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 184
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$802(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 185
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$902(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 186
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1002(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 187
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1102(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 189
    iget-object v7, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    iget-object v7, v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v7}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1600(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    .line 190
    return-void
.end method
