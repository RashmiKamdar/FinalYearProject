.class Lcom/ankit/library_management/fragment/ReturnedFragment$6;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment;->FetchQR(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 224
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$6;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 3
    .param p1, "error"    # Lcom/android/volley/VolleyError;

    .line 228
    invoke-static {}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cancel Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/ankit/library_management/helper/AppLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 229
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$6;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;

    invoke-direct {v1, p0, p1}, Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment$6;Lcom/android/volley/VolleyError;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 235
    return-void
.end method
