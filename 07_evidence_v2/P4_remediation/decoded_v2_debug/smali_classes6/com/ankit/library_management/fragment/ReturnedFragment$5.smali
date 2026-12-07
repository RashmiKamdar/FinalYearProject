.class Lcom/ankit/library_management/fragment/ReturnedFragment$5;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment;->FetchQR(Ljava/lang/String;)V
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


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 170
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 170
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 16
    .param p1, "response"    # Ljava/lang/String;

    .line 174
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "_"

    invoke-static {}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cancel Response: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object v3, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v3}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$200(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    .line 177
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "{"

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const-string v5, "}"

    invoke-virtual {v2, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 178
    .local v3, "jObj":Lorg/json/JSONObject;
    const-string v4, "error"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/zxing/WriterException; {:try_start_0 .. :try_end_0} :catch_0

    .line 179
    .local v4, "error":Z
    const-string v5, "message"

    const/4 v6, 0x0

    if-nez v4, :cond_0

    .line 180
    :try_start_1
    iget-object v7, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v7}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$400(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 181
    iget-object v7, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v7}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$500(Lcom/ankit/library_management/fragment/ReturnedFragment;)Lcom/ankit/library_management/QrView;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/ankit/library_management/QrView;->setVisibility(I)V

    .line 183
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 184
    .local v5, "resp":Ljava/lang/String;
    iget-object v6, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v6}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    new-instance v7, Lcom/ankit/library_management/fragment/ReturnedFragment$5$1;

    invoke-direct {v7, v1, v5}, Lcom/ankit/library_management/fragment/ReturnedFragment$5$1;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment$5;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 190
    const-string v6, "name"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 191
    .local v6, "name":Ljava/lang/String;
    const-string v7, "urn"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 192
    .local v7, "urn":Ljava/lang/String;
    const-string v8, "email"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 193
    .local v8, "email":Ljava/lang/String;
    const-string v9, "course"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 194
    .local v9, "course":Ljava/lang/String;
    const-string v10, "year"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 195
    .local v10, "year":Ljava/lang/String;
    const-string v11, "semester"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 196
    .local v11, "semester":Ljava/lang/String;
    const-string v12, "author_name"

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 197
    .local v12, "author":Ljava/lang/String;
    const-string v13, "book_name"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 198
    .local v13, "book_name":Ljava/lang/String;
    const-string v14, "approval_code"

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 199
    .local v14, "errorMsg":Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 201
    .local v0, "batch":Ljava/lang/String;
    iget-object v15, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v15, v14}, Lcom/ankit/library_management/fragment/ReturnedFragment;->TextToImageEncode(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {v15, v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$602(Lcom/ankit/library_management/fragment/ReturnedFragment;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 202
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$700(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/ImageView;

    move-result-object v2

    iget-object v15, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$600(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/graphics/Bitmap;

    move-result-object v15

    invoke-virtual {v2, v15}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 204
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$800(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$900(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1000(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1100(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1200(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1300(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    .end local v0    # "batch":Ljava/lang/String;
    .end local v5    # "resp":Ljava/lang/String;
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "urn":Ljava/lang/String;
    .end local v8    # "email":Ljava/lang/String;
    .end local v9    # "course":Ljava/lang/String;
    .end local v10    # "year":Ljava/lang/String;
    .end local v11    # "semester":Ljava/lang/String;
    .end local v12    # "author":Ljava/lang/String;
    .end local v13    # "book_name":Ljava/lang/String;
    .end local v14    # "errorMsg":Ljava/lang/String;
    goto :goto_0

    .line 212
    :cond_0
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 214
    .local v0, "resp":Ljava/lang/String;
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1400(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 215
    iget-object v2, v1, Lcom/ankit/library_management/fragment/ReturnedFragment$5;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/ReturnedFragment;->access$1400(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;

    move-result-object v2

    const-string v5, "No pending approval found!"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/google/zxing/WriterException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 219
    .end local v0    # "resp":Ljava/lang/String;
    .end local v3    # "jObj":Lorg/json/JSONObject;
    .end local v4    # "error":Z
    :catch_0
    move-exception v0

    .line 220
    .local v0, "e":Lcom/google/zxing/WriterException;
    invoke-virtual {v0}, Lcom/google/zxing/WriterException;->printStackTrace()V

    goto :goto_1

    .line 217
    .end local v0    # "e":Lcom/google/zxing/WriterException;
    :catch_1
    move-exception v0

    .line 218
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 221
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    nop

    .line 223
    :goto_1
    return-void
.end method
