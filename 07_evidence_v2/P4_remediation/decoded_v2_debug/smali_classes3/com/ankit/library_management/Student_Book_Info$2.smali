.class Lcom/ankit/library_management/Student_Book_Info$2;
.super Ljava/lang/Object;
.source "Student_Book_Info.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Student_Book_Info;->VerifyUser(Ljava/lang/String;)V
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

    .line 125
    iput-object p1, p0, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 125
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Student_Book_Info$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 20
    .param p1, "response"    # Ljava/lang/String;

    .line 129
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static {}, Lcom/ankit/library_management/Student_Book_Info;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Verify User Response: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v3, "{"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const-string v4, "}"

    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 132
    .local v0, "jObj":Lorg/json/JSONObject;
    const-string v3, "error"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 133
    .local v3, "error":Z
    if-nez v3, :cond_2

    .line 134
    const-string v4, "verify"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 135
    .local v4, "Msg":Ljava/lang/String;
    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 136
    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    const-string v6, "Sorry... your account is blocked \nContact admin"

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 137
    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v5}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    move/from16 v19, v3

    goto :goto_0

    .line 139
    :cond_0
    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 140
    iget-object v6, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v7, v6, Lcom/ankit/library_management/Student_Book_Info;->Fullname:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v8, v5, Lcom/ankit/library_management/Student_Book_Info;->Urn:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v9, v5, Lcom/ankit/library_management/Student_Book_Info;->Email:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v10, v5, Lcom/ankit/library_management/Student_Book_Info;->Course:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v11, v5, Lcom/ankit/library_management/Student_Book_Info;->Year:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v12, v5, Lcom/ankit/library_management/Student_Book_Info;->Sem:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v13, v5, Lcom/ankit/library_management/Student_Book_Info;->book_name:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v14, v5, Lcom/ankit/library_management/Student_Book_Info;->author:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v15, v5, Lcom/ankit/library_management/Student_Book_Info;->publication:Ljava/lang/String;

    iget-object v5, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v5, v5, Lcom/ankit/library_management/Student_Book_Info;->category:Ljava/lang/String;

    iget-object v2, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v2, v2, Lcom/ankit/library_management/Student_Book_Info;->quanity:Ljava/lang/String;

    move/from16 v19, v3

    .end local v3    # "error":Z
    .local v19, "error":Z
    iget-object v3, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v3, v3, Lcom/ankit/library_management/Student_Book_Info;->code:Ljava/lang/String;

    move-object/from16 v16, v5

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-virtual/range {v6 .. v18}, Lcom/ankit/library_management/Student_Book_Info;->BookNow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 139
    .end local v19    # "error":Z
    .restart local v3    # "error":Z
    :cond_1
    move/from16 v19, v3

    .line 142
    .end local v3    # "error":Z
    .end local v4    # "Msg":Ljava/lang/String;
    .restart local v19    # "error":Z
    :goto_0
    goto :goto_1

    .line 145
    .end local v19    # "error":Z
    .restart local v3    # "error":Z
    :cond_2
    move/from16 v19, v3

    .end local v3    # "error":Z
    .restart local v19    # "error":Z
    iget-object v2, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v2}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    .line 146
    const-string v2, "message"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 147
    .local v2, "errorMsg":Ljava/lang/String;
    iget-object v3, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-virtual {v3}, Lcom/ankit/library_management/Student_Book_Info;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    .end local v0    # "jObj":Lorg/json/JSONObject;
    .end local v2    # "errorMsg":Ljava/lang/String;
    .end local v19    # "error":Z
    :goto_1
    goto :goto_2

    .line 149
    :catch_0
    move-exception v0

    .line 150
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 151
    iget-object v2, v1, Lcom/ankit/library_management/Student_Book_Info$2;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v2}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    .line 154
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_2
    return-void
.end method
