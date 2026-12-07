.class Lcom/ankit/library_management/fragment/ReturnedFragment$2;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment;->cancel(Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

.field final synthetic val$urn:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 107
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->val$urn:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5
    .param p1, "response"    # Ljava/lang/String;

    .line 111
    invoke-static {}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cancel Response: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$200(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    .line 115
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "{"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, "}"

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 116
    .local v0, "jObj":Lorg/json/JSONObject;
    const-string v1, "error"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 117
    .local v1, "error":Z
    if-nez v1, :cond_0

    .line 118
    const-string v2, "message"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 119
    .local v2, "resp":Ljava/lang/String;
    iget-object v3, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v3}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    new-instance v4, Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;

    invoke-direct {v4, p0, v2}, Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment$2;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 125
    iget-object v3, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    iget-object v4, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->val$urn:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$300(Lcom/ankit/library_management/fragment/ReturnedFragment;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    .end local v0    # "jObj":Lorg/json/JSONObject;
    .end local v1    # "error":Z
    .end local v2    # "resp":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 127
    :catch_0
    move-exception v0

    .line 128
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 131
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    return-void
.end method
