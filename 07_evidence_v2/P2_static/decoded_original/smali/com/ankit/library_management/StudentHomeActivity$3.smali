.class Lcom/ankit/library_management/StudentHomeActivity$3;
.super Ljava/lang/Object;
.source "StudentHomeActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentHomeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/StudentHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 212
    iput-object p1, p0, Lcom/ankit/library_management/StudentHomeActivity$3;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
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

    .line 215
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$3;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ankit/library_management/StudentHomeActivity;->book_category:Ljava/lang/String;

    .line 216
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$3;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v0, v0, Lcom/ankit/library_management/StudentHomeActivity;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 217
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$3;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v0, v0, Lcom/ankit/library_management/StudentHomeActivity;->Result_Lable:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 218
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$3;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v0, v0, Lcom/ankit/library_management/StudentHomeActivity;->book_category:Ljava/lang/String;

    const-string v1, "Select Category"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$3;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v1, v0, Lcom/ankit/library_management/StudentHomeActivity;->book_category:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->SearchBooks(Ljava/lang/String;)V

    .line 224
    :goto_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 229
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method
