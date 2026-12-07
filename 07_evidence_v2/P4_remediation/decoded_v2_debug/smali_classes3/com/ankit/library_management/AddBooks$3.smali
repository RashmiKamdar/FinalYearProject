.class Lcom/ankit/library_management/AddBooks$3;
.super Ljava/lang/Object;
.source "AddBooks.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/AddBooks;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/AddBooks;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/AddBooks;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/AddBooks;

    .line 134
    iput-object p1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9
    .param p1, "v"    # Landroid/view/View;

    .line 137
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v0}, Lcom/ankit/library_management/AddBooks;->access$200(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 138
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v1}, Lcom/ankit/library_management/AddBooks;->access$300(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 139
    .local v7, "author":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v1}, Lcom/ankit/library_management/AddBooks;->access$400(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 140
    .local v8, "publication":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 141
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v1}, Lcom/ankit/library_management/AddBooks;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "Please enter book name !"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 143
    :cond_0
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 144
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v1}, Lcom/ankit/library_management/AddBooks;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "Please enter author name !"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 146
    :cond_1
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 147
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v1}, Lcom/ankit/library_management/AddBooks;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "Please enter publication name !"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 149
    :cond_2
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v1}, Lcom/ankit/library_management/AddBooks;->access$000(Lcom/ankit/library_management/AddBooks;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Select Category"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "Please select quantity !"

    if-eqz v1, :cond_3

    .line 150
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v1}, Lcom/ankit/library_management/AddBooks;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 152
    :cond_3
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v1}, Lcom/ankit/library_management/AddBooks;->access$100(Lcom/ankit/library_management/AddBooks;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "Select Quantity"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 153
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v1}, Lcom/ankit/library_management/AddBooks;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 156
    :cond_4
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v1}, Lcom/ankit/library_management/AddBooks;->access$000(Lcom/ankit/library_management/AddBooks;)Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v2}, Lcom/ankit/library_management/AddBooks;->access$100(Lcom/ankit/library_management/AddBooks;)Ljava/lang/String;

    move-result-object v6

    move-object v2, v0

    move-object v3, v7

    move-object v4, v8

    invoke-static/range {v1 .. v6}, Lcom/ankit/library_management/AddBooks;->access$500(Lcom/ankit/library_management/AddBooks;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$3;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v1}, Lcom/ankit/library_management/AddBooks;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    .line 159
    :goto_0
    return-void
.end method
