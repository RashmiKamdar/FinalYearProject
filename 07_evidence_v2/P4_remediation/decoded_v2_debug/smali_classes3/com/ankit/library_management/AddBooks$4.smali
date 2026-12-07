.class Lcom/ankit/library_management/AddBooks$4;
.super Ljava/lang/Object;
.source "AddBooks.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/AddBooks;->AddBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/AddBooks;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/AddBooks;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/AddBooks;

    .line 170
    iput-object p1, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 170
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/AddBooks$4;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 6
    .param p1, "response"    # Ljava/lang/String;

    .line 174
    const-string v0, ""

    invoke-static {}, Lcom/ankit/library_management/AddBooks;->access$600()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Register Response: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v1}, Lcom/ankit/library_management/AddBooks;->access$700(Lcom/ankit/library_management/AddBooks;)V

    .line 178
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "{"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const-string v3, "}"

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 179
    .local v1, "jObj":Lorg/json/JSONObject;
    const-string v2, "error"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    .local v2, "error":Z
    const-string v3, "message"

    if-nez v2, :cond_0

    .line 181
    :try_start_1
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 182
    .local v3, "resp":Ljava/lang/String;
    iget-object v4, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    const/4 v5, 0x0

    invoke-static {v4, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 183
    iget-object v4, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v4}, Lcom/ankit/library_management/AddBooks;->access$200(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v4, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v4}, Lcom/ankit/library_management/AddBooks;->access$300(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object v4, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v4}, Lcom/ankit/library_management/AddBooks;->access$400(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v0}, Lcom/ankit/library_management/AddBooks;->access$800(Lcom/ankit/library_management/AddBooks;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 187
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-static {v0}, Lcom/ankit/library_management/AddBooks;->access$900(Lcom/ankit/library_management/AddBooks;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 188
    .end local v3    # "resp":Ljava/lang/String;
    goto :goto_0

    .line 191
    :cond_0
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 192
    .local v0, "errorMsg":Ljava/lang/String;
    iget-object v3, p0, Lcom/ankit/library_management/AddBooks$4;->this$0:Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v3}, Lcom/ankit/library_management/AddBooks;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 196
    .end local v0    # "errorMsg":Ljava/lang/String;
    .end local v1    # "jObj":Lorg/json/JSONObject;
    .end local v2    # "error":Z
    :goto_0
    goto :goto_1

    .line 194
    :catch_0
    move-exception v0

    .line 195
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 198
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method
