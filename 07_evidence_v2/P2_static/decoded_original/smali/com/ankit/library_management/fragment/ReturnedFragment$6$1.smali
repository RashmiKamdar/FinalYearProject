.class Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment$6;->onErrorResponse(Lcom/android/volley/VolleyError;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$6;

.field final synthetic val$error:Lcom/android/volley/VolleyError;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment$6;Lcom/android/volley/VolleyError;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/ReturnedFragment$6;

    .line 227
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$6;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;->val$error:Lcom/android/volley/VolleyError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 230
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$6;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/ReturnedFragment$6;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$6$1;->val$error:Lcom/android/volley/VolleyError;

    invoke-virtual {v2}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 231
    return-void
.end method
