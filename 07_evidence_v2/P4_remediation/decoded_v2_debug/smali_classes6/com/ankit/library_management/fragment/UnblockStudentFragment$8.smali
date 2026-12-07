.class Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;
.super Ljava/lang/Object;
.source "UnblockStudentFragment.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/UnblockStudentFragment;->UnblockUser(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/volley/Response$Listener<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 287
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 287
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 6
    .param p1, "response"    # Ljava/lang/String;

    .line 291
    invoke-static {}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$700()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unblock user Response: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$600(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    .line 295
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "{"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, "}"

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 296
    .local v0, "jObj":Lorg/json/JSONObject;
    const-string v1, "error"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 297
    .local v1, "error":Z
    if-nez v1, :cond_0

    .line 298
    iget-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v2}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-string v4, "User unblocked successfully !"

    invoke-static {v2, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 299
    iget-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$000(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$200(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$500(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 301
    :cond_0
    const-string v2, "message"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 302
    .local v2, "errorMsg":Ljava/lang/String;
    iget-object v4, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 306
    .end local v0    # "jObj":Lorg/json/JSONObject;
    .end local v1    # "error":Z
    .end local v2    # "errorMsg":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 304
    :catch_0
    move-exception v0

    .line 305
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 308
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method
