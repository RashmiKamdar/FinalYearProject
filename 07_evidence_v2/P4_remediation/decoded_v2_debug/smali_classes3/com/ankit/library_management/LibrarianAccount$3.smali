.class Lcom/ankit/library_management/LibrarianAccount$3;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianAccount;->changePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianAccount;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianAccount;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianAccount;

    .line 232
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$3;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 232
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/LibrarianAccount$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5
    .param p1, "response"    # Ljava/lang/String;

    .line 236
    invoke-static {}, Lcom/ankit/library_management/LibrarianAccount;->access$300()Ljava/lang/String;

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

    .line 237
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$3;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianAccount;->access$400(Lcom/ankit/library_management/LibrarianAccount;)V

    .line 240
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

    .line 241
    .local v1, "jObj":Lorg/json/JSONObject;
    const-string v2, "error"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 243
    .local v2, "error":Z
    const-string v3, "message"

    if-nez v2, :cond_0

    .line 244
    :try_start_1
    iget-object v4, p0, Lcom/ankit/library_management/LibrarianAccount$3;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-virtual {v4}, Lcom/ankit/library_management/LibrarianAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 246
    :cond_0
    iget-object v4, p0, Lcom/ankit/library_management/LibrarianAccount$3;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-virtual {v4}, Lcom/ankit/library_management/LibrarianAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 253
    .end local v1    # "jObj":Lorg/json/JSONObject;
    .end local v2    # "error":Z
    :goto_0
    goto :goto_1

    .line 249
    :catch_0
    move-exception v1

    .line 251
    .local v1, "e":Lorg/json/JSONException;
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 252
    iget-object v2, p0, Lcom/ankit/library_management/LibrarianAccount$3;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-virtual {v2}, Lcom/ankit/library_management/LibrarianAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 255
    .end local v1    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method
