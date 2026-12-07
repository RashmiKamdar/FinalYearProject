.class Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;
.super Ljava/lang/Object;
.source "StudentViewIssuedFragment.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->ViewIssuedBooks(Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 107
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 19
    .param p1, "response"    # Ljava/lang/String;

    .line 111
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "date"

    const-string v3, "category"

    const-string v4, "publication"

    const-string v5, "author_name"

    const-string v6, "book_name"

    const-string v7, "phone"

    const-string v8, "semester"

    const-string v9, "year"

    const-string v10, "course"

    const-string v11, "email"

    const-string v12, "urn"

    const-string v13, "name"

    invoke-static {}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$000()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    const-string v0, "Search Response: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$100(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    .line 114
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 116
    .local v0, "jsonArray":Lorg/json/JSONArray;
    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 118
    .local v15, "jsonObject":Lorg/json/JSONArray;
    if-eqz v2, :cond_1

    .line 119
    const/16 v17, 0x0

    move/from16 v14, v17

    .local v14, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v14, v2, :cond_0

    .line 122
    invoke-virtual {v0, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 124
    .local v2, "c":Lorg/json/JSONObject;
    move-object/from16 v17, v0

    .end local v0    # "jsonArray":Lorg/json/JSONArray;
    .local v17, "jsonArray":Lorg/json/JSONArray;
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    move-object/from16 v18, v15

    .end local v15    # "jsonObject":Lorg/json/JSONArray;
    .local v18, "jsonObject":Lorg/json/JSONArray;
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 125
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$302(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 126
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$402(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 127
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$502(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 128
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$602(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 129
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$702(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$802(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 131
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$902(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 132
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1002(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 133
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1102(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 134
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 135
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    move-object/from16 v15, v16

    move/from16 v16, v14

    .end local v14    # "i":I
    .local v16, "i":I
    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1302(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 137
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 140
    .local v0, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$200(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v13, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$300(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v12, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v11, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$500(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v10, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$600(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v9, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$700(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$800(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v7, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$900(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v6, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1000(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v5, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1100(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v4, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1200(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v3, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1300(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v15, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v14, v14, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    nop

    .end local v0    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v2    # "c":Lorg/json/JSONObject;
    add-int/lit8 v14, v16, 0x1

    move-object/from16 v2, p1

    move-object/from16 v16, v15

    move-object/from16 v0, v17

    move-object/from16 v15, v18

    .end local v16    # "i":I
    .restart local v14    # "i":I
    goto/16 :goto_0

    .end local v17    # "jsonArray":Lorg/json/JSONArray;
    .end local v18    # "jsonObject":Lorg/json/JSONArray;
    .local v0, "jsonArray":Lorg/json/JSONArray;
    .restart local v15    # "jsonObject":Lorg/json/JSONArray;
    :cond_0
    move-object/from16 v17, v0

    move/from16 v16, v14

    move-object/from16 v18, v15

    .line 155
    .end local v0    # "jsonArray":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .end local v15    # "jsonObject":Lorg/json/JSONArray;
    .restart local v17    # "jsonArray":Lorg/json/JSONArray;
    .restart local v18    # "jsonObject":Lorg/json/JSONArray;
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 156
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 118
    .end local v17    # "jsonArray":Lorg/json/JSONArray;
    .end local v18    # "jsonObject":Lorg/json/JSONArray;
    .restart local v0    # "jsonArray":Lorg/json/JSONArray;
    .restart local v15    # "jsonObject":Lorg/json/JSONArray;
    :cond_1
    move-object/from16 v17, v0

    move-object/from16 v18, v15

    .line 164
    .end local v0    # "jsonArray":Lorg/json/JSONArray;
    .end local v15    # "jsonObject":Lorg/json/JSONArray;
    :goto_1
    goto :goto_2

    .line 158
    :catch_0
    move-exception v0

    .line 159
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 160
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 161
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    const-string v3, "No data found try again !"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 165
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 166
    invoke-virtual {v2}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v6, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    const v7, 0x7f0c0068

    const-string v8, "name"

    const-string v9, "urn"

    const-string v10, "email"

    const-string v11, "phone"

    const-string v12, "book_name"

    const-string v13, "author_name"

    const-string v14, "publication"

    const-string v15, "date"

    filled-new-array/range {v8 .. v15}, [Ljava/lang/String;

    move-result-object v8

    const/16 v2, 0x8

    new-array v9, v2, [I

    fill-array-data v9, :array_0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 169
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Book_details:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 171
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Book_details:Landroid/widget/ListView;

    new-instance v3, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;

    invoke-direct {v3, v1}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 194
    return-void

    nop

    :array_0
    .array-data 4
        0x7f0900a0
        0x7f090115
        0x7f09005c
        0x7f0900b2
        0x7f09002e
        0x7f090026
        0x7f0900b9
        0x7f09004e
    .end array-data
.end method
