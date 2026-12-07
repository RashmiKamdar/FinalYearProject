.class Lcom/ankit/library_management/StudentAccount$3;
.super Ljava/lang/Object;
.source "StudentAccount.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentAccount;->changePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/StudentAccount;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentAccount;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/StudentAccount;

    .line 235
    iput-object p1, p0, Lcom/ankit/library_management/StudentAccount$3;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 235
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/StudentAccount$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5
    .param p1, "response"    # Ljava/lang/String;

    .line 239
    invoke-static {}, Lcom/ankit/library_management/StudentAccount;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reset Password Response: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount$3;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-static {v0}, Lcom/ankit/library_management/StudentAccount;->access$400(Lcom/ankit/library_management/StudentAccount;)V

    .line 243
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "{"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const-string v3, "}"

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 244
    .local v1, "jObj":Lorg/json/JSONObject;
    const-string v2, "error"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 246
    .local v2, "error":Z
    const-string v3, "message"

    if-nez v2, :cond_0

    .line 247
    :try_start_1
    iget-object v4, p0, Lcom/ankit/library_management/StudentAccount$3;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-virtual {v4}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 249
    :cond_0
    iget-object v4, p0, Lcom/ankit/library_management/StudentAccount$3;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-virtual {v4}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 256
    .end local v1    # "jObj":Lorg/json/JSONObject;
    .end local v2    # "error":Z
    :goto_0
    goto :goto_1

    .line 252
    :catch_0
    move-exception v1

    .line 254
    .local v1, "e":Lorg/json/JSONException;
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 255
    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount$3;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-virtual {v2}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 258
    .end local v1    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method
