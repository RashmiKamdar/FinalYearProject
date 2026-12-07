.class Lcom/ankit/library_management/Fetch_Books$2$1;
.super Ljava/lang/Object;
.source "Fetch_Books.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Fetch_Books$2;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/Fetch_Books$2;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Fetch_Books$2;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/Fetch_Books$2;

    .line 168
    iput-object p1, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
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

    .line 172
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const v0, 0x7f09002e

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 173
    .local v0, "BookName":Landroid/widget/TextView;
    const v1, 0x7f090025

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 174
    .local v1, "AuthorName":Landroid/widget/TextView;
    const v2, 0x7f0900b9

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 175
    .local v2, "Publication":Landroid/widget/TextView;
    const v3, 0x7f09003b

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 177
    .local v3, "Category":Landroid/widget/TextView;
    iget-object v4, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v4, v4, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/ankit/library_management/Fetch_Books;->book_name:Ljava/lang/String;

    .line 178
    iget-object v4, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v4, v4, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/ankit/library_management/Fetch_Books;->category:Ljava/lang/String;

    .line 179
    iget-object v4, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v4, v4, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/ankit/library_management/Fetch_Books;->author:Ljava/lang/String;

    .line 180
    iget-object v4, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v4, v4, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/ankit/library_management/Fetch_Books;->publication:Ljava/lang/String;

    .line 182
    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v5}, Lcom/ankit/library_management/Fetch_Books;->getApplication()Landroid/app/Application;

    move-result-object v5

    const-class v6, Lcom/ankit/library_management/Student_Book_Info;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 183
    .local v4, "intent":Landroid/content/Intent;
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books;->book_name:Ljava/lang/String;

    const-string v6, "book_name"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 184
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books;->author:Ljava/lang/String;

    const-string v6, "author"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 185
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books;->publication:Ljava/lang/String;

    const-string v6, "publication"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 186
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books;->category:Ljava/lang/String;

    const-string v6, "category"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 187
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books;->quantity:Ljava/lang/String;

    const-string v6, "quantity"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 188
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v5, v4}, Lcom/ankit/library_management/Fetch_Books;->startActivity(Landroid/content/Intent;)V

    .line 189
    iget-object v5, p0, Lcom/ankit/library_management/Fetch_Books$2$1;->this$1:Lcom/ankit/library_management/Fetch_Books$2;

    iget-object v5, v5, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v5}, Lcom/ankit/library_management/Fetch_Books;->finish()V

    .line 190
    return-void
.end method
