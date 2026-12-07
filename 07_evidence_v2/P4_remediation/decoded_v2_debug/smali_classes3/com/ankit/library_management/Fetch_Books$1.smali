.class Lcom/ankit/library_management/Fetch_Books$1;
.super Ljava/lang/Object;
.source "Fetch_Books.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Fetch_Books;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/Fetch_Books;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Fetch_Books;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/Fetch_Books;

    .line 81
    iput-object p1, p0, Lcom/ankit/library_management/Fetch_Books$1;->this$0:Lcom/ankit/library_management/Fetch_Books;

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

    .line 84
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$1;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ankit/library_management/Fetch_Books;->book_category:Ljava/lang/String;

    .line 85
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$1;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v0, v0, Lcom/ankit/library_management/Fetch_Books;->contactJsonList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 86
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$1;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v0, v0, Lcom/ankit/library_management/Fetch_Books;->Result_Lable:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$1;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v1, v0, Lcom/ankit/library_management/Fetch_Books;->book_category:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/Fetch_Books;->SearchStudents(Ljava/lang/String;)V

    .line 88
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

    .line 93
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method
