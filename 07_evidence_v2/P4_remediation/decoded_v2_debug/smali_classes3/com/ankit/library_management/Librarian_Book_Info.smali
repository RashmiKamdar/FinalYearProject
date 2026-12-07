.class public Lcom/ankit/library_management/Librarian_Book_Info;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Librarian_Book_Info.java"


# instance fields
.field Author:Landroid/widget/TextView;

.field Book_Name:Landroid/widget/TextView;

.field Category:Landroid/widget/TextView;

.field Number:Landroid/widget/TextView;

.field Publication:Landroid/widget/TextView;

.field author:Ljava/lang/String;

.field book_name:Ljava/lang/String;

.field category:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;

.field publication:Ljava/lang/String;

.field quanity:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 21
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    const v0, 0x7f0c0023

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Librarian_Book_Info;->setContentView(I)V

    .line 24
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Librarian_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 25
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Librarian_Book_Info;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 26
    invoke-virtual {p0}, Lcom/ankit/library_management/Librarian_Book_Info;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 28
    const v1, 0x7f09002e

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Librarian_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Book_Name:Landroid/widget/TextView;

    .line 29
    const v1, 0x7f090025

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Librarian_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Author:Landroid/widget/TextView;

    .line 30
    const v1, 0x7f0900b9

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Librarian_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Publication:Landroid/widget/TextView;

    .line 31
    const v1, 0x7f09003b

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Librarian_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Category:Landroid/widget/TextView;

    .line 32
    const v1, 0x7f090028

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Librarian_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Number:Landroid/widget/TextView;

    .line 34
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/Librarian_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    .line 35
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 37
    invoke-virtual {p0}, Lcom/ankit/library_management/Librarian_Book_Info;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 38
    .local v1, "in":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 40
    .local v2, "b":Landroid/os/Bundle;
    if-eqz v2, :cond_0

    .line 42
    const-string v3, "book_name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->book_name:Ljava/lang/String;

    .line 43
    const-string v3, "author"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->author:Ljava/lang/String;

    .line 44
    const-string v3, "publication"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->publication:Ljava/lang/String;

    .line 45
    const-string v3, "category"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->category:Ljava/lang/String;

    .line 46
    const-string v3, "quantity"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->quanity:Ljava/lang/String;

    .line 48
    iget-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Book_Name:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/Librarian_Book_Info;->book_name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    iget-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Author:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/Librarian_Book_Info;->author:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    iget-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Publication:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/Librarian_Book_Info;->publication:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iget-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Category:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/Librarian_Book_Info;->category:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v3, p0, Lcom/ankit/library_management/Librarian_Book_Info;->Number:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/Librarian_Book_Info;->quanity:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    :cond_0
    return-void
.end method
