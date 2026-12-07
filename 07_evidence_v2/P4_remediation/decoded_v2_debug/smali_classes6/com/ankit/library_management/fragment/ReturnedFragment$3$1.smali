.class Lcom/ankit/library_management/fragment/ReturnedFragment$3$1;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment$3;->onErrorResponse(Lcom/android/volley/VolleyError;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$3;

.field final synthetic val$error:Lcom/android/volley/VolleyError;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment$3;Lcom/android/volley/VolleyError;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/ReturnedFragment$3;

    .line 137
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$3$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$3;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$3$1;->val$error:Lcom/android/volley/VolleyError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 140
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$3$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$3;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/ReturnedFragment$3;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$3$1;->val$error:Lcom/android/volley/VolleyError;

    invoke-virtual {v1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 141
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$3$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$3;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/ReturnedFragment$3;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$200(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    .line 142
    return-void
.end method
