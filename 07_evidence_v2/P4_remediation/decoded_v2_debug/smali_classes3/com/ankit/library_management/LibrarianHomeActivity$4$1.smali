.class Lcom/ankit/library_management/LibrarianHomeActivity$4$1;
.super Ljava/lang/Object;
.source "LibrarianHomeActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianHomeActivity$4;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity$4;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LibrarianHomeActivity$4;

    .line 308
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8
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

    .line 312
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const v0, 0x7f09002e

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 313
    .local v0, "BookName":Landroid/widget/TextView;
    const v1, 0x7f090025

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 314
    .local v1, "AuthorName":Landroid/widget/TextView;
    const v2, 0x7f0900b9

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 315
    .local v2, "Publication":Landroid/widget/TextView;
    const v3, 0x7f09003b

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 316
    .local v3, "Category":Landroid/widget/TextView;
    const v4, 0x7f090028

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 318
    .local v4, "Available":Landroid/widget/TextView;
    iget-object v5, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v5, v5, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/ankit/library_management/LibrarianHomeActivity;->book_name:Ljava/lang/String;

    .line 319
    iget-object v5, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v5, v5, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/ankit/library_management/LibrarianHomeActivity;->category:Ljava/lang/String;

    .line 320
    iget-object v5, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v5, v5, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/ankit/library_management/LibrarianHomeActivity;->author:Ljava/lang/String;

    .line 321
    iget-object v5, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v5, v5, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/ankit/library_management/LibrarianHomeActivity;->publication:Ljava/lang/String;

    .line 322
    iget-object v5, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v5, v5, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/ankit/library_management/LibrarianHomeActivity;->quantity:Ljava/lang/String;

    .line 324
    new-instance v5, Landroid/content/Intent;

    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v6}, Lcom/ankit/library_management/LibrarianHomeActivity;->getApplication()Landroid/app/Application;

    move-result-object v6

    const-class v7, Lcom/ankit/library_management/Librarian_Book_Info;

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 325
    .local v5, "intent":Landroid/content/Intent;
    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity;->book_name:Ljava/lang/String;

    const-string v7, "book_name"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 326
    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity;->author:Ljava/lang/String;

    const-string v7, "author"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity;->publication:Ljava/lang/String;

    const-string v7, "publication"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 328
    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity;->category:Ljava/lang/String;

    const-string v7, "category"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 329
    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity;->quantity:Ljava/lang/String;

    const-string v7, "quantity"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 330
    iget-object v6, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;->this$1:Lcom/ankit/library_management/LibrarianHomeActivity$4;

    iget-object v6, v6, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v6, v5}, Lcom/ankit/library_management/LibrarianHomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 331
    return-void
.end method
