.class Lcom/ankit/library_management/LibrarianHomeActivity$5;
.super Ljava/lang/Object;
.source "LibrarianHomeActivity.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianHomeActivity;->SearchBooks(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianHomeActivity;

    .line 332
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$5;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 3
    .param p1, "error"    # Lcom/android/volley/VolleyError;

    .line 336
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$5;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$300(Lcom/ankit/library_management/LibrarianHomeActivity;)V

    .line 337
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$5;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v0, v0, Lcom/ankit/library_management/LibrarianHomeActivity;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 338
    invoke-static {}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fetch Books Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$5;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 340
    return-void
.end method
