.class Lcom/ankit/library_management/Student_Book_Info$5;
.super Ljava/lang/Object;
.source "Student_Book_Info.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Student_Book_Info;->BookNow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/Student_Book_Info;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Student_Book_Info;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/Student_Book_Info;

    .line 183
    iput-object p1, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 183
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Student_Book_Info$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 7
    .param p1, "response"    # Ljava/lang/String;

    .line 187
    invoke-static {}, Lcom/ankit/library_management/Student_Book_Info;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Booking Response: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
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

    .line 190
    .local v0, "jObj":Lorg/json/JSONObject;
    const-string v1, "error"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    .local v1, "error":Z
    const-string v2, "message"

    if-nez v1, :cond_0

    .line 192
    :try_start_1
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v3}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    .line 193
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 194
    .local v2, "resp":Ljava/lang/String;
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    const/4 v4, 0x0

    invoke-static {v3, v2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 195
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-virtual {v5}, Lcom/ankit/library_management/Student_Book_Info;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-class v6, Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v4}, Lcom/ankit/library_management/Student_Book_Info;->startActivity(Landroid/content/Intent;)V

    .line 196
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-virtual {v3}, Lcom/ankit/library_management/Student_Book_Info;->finish()V

    .line 197
    .end local v2    # "resp":Ljava/lang/String;
    goto :goto_0

    .line 200
    :cond_0
    iget-object v4, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v4}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    .line 201
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 202
    .local v2, "errorMsg":Ljava/lang/String;
    iget-object v4, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-virtual {v4}, Lcom/ankit/library_management/Student_Book_Info;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 207
    .end local v0    # "jObj":Lorg/json/JSONObject;
    .end local v1    # "error":Z
    .end local v2    # "errorMsg":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 204
    :catch_0
    move-exception v0

    .line 205
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 206
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$5;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v1}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    .line 209
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method
