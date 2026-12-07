.class Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;
.super Ljava/lang/Object;
.source "LibrarianViewReturnedFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    .line 150
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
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

    .line 153
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/ankit/library_management/ContactStudent;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 154
    .local v0, "i":Landroid/content/Intent;
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$200(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$300(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "urn"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$400(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "email"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 157
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$500(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "phone"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 158
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$600(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "book"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$700(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "author"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$800(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "publication"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$900(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "date"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    iget-object v1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;

    iget-object v1, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->startActivity(Landroid/content/Intent;)V

    .line 163
    return-void
.end method
