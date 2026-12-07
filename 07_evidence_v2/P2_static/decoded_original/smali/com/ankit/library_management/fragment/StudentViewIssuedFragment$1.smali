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

    .line 105
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 105
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 24
    .param p1, "response"    # Ljava/lang/String;

    .line 109
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "category"

    const-string v3, "semester"

    const-string v4, "year"

    const-string v5, "course"

    const-string v6, "date"

    const-string v7, "publication"

    const-string v8, "author_name"

    const-string v9, "book_name"

    const-string v10, "phone"

    const-string v11, "email"

    const-string v12, "urn"

    const-string v13, "name"

    invoke-static {}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$000()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v6

    const-string v6, "Search Response: "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v6}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$100(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    .line 112
    :try_start_0
    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 114
    .local v15, "jsonArray":Lorg/json/JSONArray;
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 116
    .local v6, "jsonObject":Lorg/json/JSONArray;
    if-eqz v2, :cond_1

    .line 117
    const/16 v17, 0x0

    move/from16 v14, v17

    .local v14, "i":I
    :goto_0
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v14, v2, :cond_0

    .line 120
    invoke-virtual {v15, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 122
    .local v2, "c":Lorg/json/JSONObject;
    move-object/from16 v17, v6

    .end local v6    # "jsonObject":Lorg/json/JSONArray;
    .local v17, "jsonObject":Lorg/json/JSONArray;
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    move-object/from16 v18, v15

    .end local v15    # "jsonArray":Lorg/json/JSONArray;
    .local v18, "jsonArray":Lorg/json/JSONArray;
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 123
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$302(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 124
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$402(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 125
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$502(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 126
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$602(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 127
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$702(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 128
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$802(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 129
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$902(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1002(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 131
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1102(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 132
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 133
    iget-object v6, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v15, v16

    move/from16 v16, v14

    .end local v14    # "i":I
    .local v16, "i":I
    :try_start_1
    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v6, v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1302(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 135
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 138
    .local v6, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$200(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v13, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$300(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v12, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v11, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$500(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v5, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$600(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v4, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$700(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v3, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$800(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v10, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$900(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v9, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1000(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v8, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1100(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v7, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1200(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v0, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v14}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1300(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v15, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object v14, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v14, v14, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    nop

    .end local v2    # "c":Lorg/json/JSONObject;
    .end local v6    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v14, v16, 0x1

    move-object/from16 v2, p1

    move-object/from16 v16, v15

    move-object/from16 v6, v17

    move-object/from16 v15, v18

    .end local v16    # "i":I
    .restart local v14    # "i":I
    goto/16 :goto_0

    .end local v17    # "jsonObject":Lorg/json/JSONArray;
    .end local v18    # "jsonArray":Lorg/json/JSONArray;
    .local v6, "jsonObject":Lorg/json/JSONArray;
    .restart local v15    # "jsonArray":Lorg/json/JSONArray;
    :cond_0
    move-object/from16 v17, v6

    move-object/from16 v18, v15

    move-object/from16 v15, v16

    move/from16 v16, v14

    .line 153
    .end local v6    # "jsonObject":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .end local v15    # "jsonArray":Lorg/json/JSONArray;
    .restart local v17    # "jsonObject":Lorg/json/JSONArray;
    .restart local v18    # "jsonArray":Lorg/json/JSONArray;
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 154
    iget-object v0, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 156
    .end local v17    # "jsonObject":Lorg/json/JSONArray;
    .end local v18    # "jsonArray":Lorg/json/JSONArray;
    :catch_0
    move-exception v0

    goto :goto_2

    .line 116
    .restart local v6    # "jsonObject":Lorg/json/JSONArray;
    .restart local v15    # "jsonArray":Lorg/json/JSONArray;
    :cond_1
    move-object/from16 v17, v6

    move-object/from16 v18, v15

    move-object/from16 v15, v16

    .line 162
    .end local v6    # "jsonObject":Lorg/json/JSONArray;
    .end local v15    # "jsonArray":Lorg/json/JSONArray;
    :goto_1
    goto :goto_3

    .line 156
    :catch_1
    move-exception v0

    move-object/from16 v15, v16

    .line 157
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 158
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-static {v2}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->access$1400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 159
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 160
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    const-string v3, "No data found try again !"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 163
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 164
    invoke-virtual {v2}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v19

    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    const v21, 0x7f0c0068

    const/16 v3, 0x8

    new-array v4, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v13, v4, v3

    const/4 v3, 0x1

    aput-object v12, v4, v3

    const/4 v3, 0x2

    aput-object v11, v4, v3

    const/4 v3, 0x3

    aput-object v10, v4, v3

    const/4 v3, 0x4

    aput-object v9, v4, v3

    const/4 v3, 0x5

    aput-object v8, v4, v3

    const/4 v3, 0x6

    aput-object v7, v4, v3

    const/4 v3, 0x7

    aput-object v15, v4, v3

    const/16 v3, 0x8

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    move-object/from16 v18, v0

    move-object/from16 v20, v2

    move-object/from16 v22, v4

    move-object/from16 v23, v3

    invoke-direct/range {v18 .. v23}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 167
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Book_details:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 169
    iget-object v2, v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    iget-object v2, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Book_details:Landroid/widget/ListView;

    new-instance v3, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;

    invoke-direct {v3, v1}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1$1;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 192
    return-void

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
