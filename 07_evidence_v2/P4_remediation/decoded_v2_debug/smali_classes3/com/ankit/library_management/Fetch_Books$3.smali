.class Lcom/ankit/library_management/Fetch_Books$3;
.super Ljava/lang/Object;
.source "Fetch_Books.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Fetch_Books;->SearchStudents(Ljava/lang/String;)V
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

    .line 195
    iput-object p1, p0, Lcom/ankit/library_management/Fetch_Books$3;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 3
    .param p1, "error"    # Lcom/android/volley/VolleyError;

    .line 199
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$3;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v0, v0, Lcom/ankit/library_management/Fetch_Books;->contactJsonList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 200
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$3;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v0, v0, Lcom/ankit/library_management/Fetch_Books;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 201
    invoke-static {}, Lcom/ankit/library_management/Fetch_Books;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Login Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ankit/library_management/helper/AppLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$3;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v0}, Lcom/ankit/library_management/Fetch_Books;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 203
    return-void
.end method
