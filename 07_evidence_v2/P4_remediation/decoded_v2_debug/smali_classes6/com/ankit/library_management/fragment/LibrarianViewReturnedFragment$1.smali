.class Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;
.super Ljava/lang/Object;
.source "LibrarianViewReturnedFragment.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->ViewIssuedBooks()V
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
.field final synthetic this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    .line 96
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 96
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 24
    .param p1, "response"    # Ljava/lang/String;

    .line 100
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "date"

    const-string v3, "publication"

    const-string v4, "author_name"

    const-string v5, "book_name"

    const-string v6, "phone"

    const-string v7, "email"

    const-string v8, "urn"

    const-string v9, "name"

    invoke-static {}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$000()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Search Response: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v10}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$100(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)V

    .line 103
    :try_start_0
    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 105
    .local v11, "jsonArray":Lorg/json/JSONArray;
    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 107
    .local v12, "jsonObject":Lorg/json/JSONArray;
    if-eqz v2, :cond_1

    .line 108
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_0

    .line 111
    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 113
    .local v14, "c":Lorg/json/JSONObject;
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v15, v10}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$202(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$302(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 115
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$402(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 116
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$502(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 117
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$602(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 118
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$702(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 119
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$802(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    iget-object v10, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$902(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 122
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 125
    .local v10, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$200(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v9, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$300(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v8, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$400(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v7, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$500(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v6, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$600(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v5, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$700(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v4, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$800(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v3, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v15}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$900(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v0, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    iget-object v15, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v15, v15, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    nop

    .end local v10    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v14    # "c":Lorg/json/JSONObject;
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_0

    .line 136
    .end local v13    # "i":I
    :cond_0
    iget-object v0, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$1000(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 137
    iget-object v0, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    .end local v11    # "jsonArray":Lorg/json/JSONArray;
    .end local v12    # "jsonObject":Lorg/json/JSONArray;
    :cond_1
    goto :goto_1

    .line 139
    :catch_0
    move-exception v0

    .line 140
    .local v0, "e":Ljava/lang/Exception;
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 141
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v3}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$1000(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Landroid/widget/ProgressBar;

    move-result-object v3

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 142
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Hint_res:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 143
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Hint_res:Landroid/widget/TextView;

    const-string v4, "No data found try again !"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 146
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    .line 147
    invoke-virtual {v3}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v7, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->JsonList:Ljava/util/ArrayList;

    const v8, 0x7f0c0068

    const-string v16, "name"

    const-string v17, "urn"

    const-string v18, "email"

    const-string v19, "phone"

    const-string v20, "book_name"

    const-string v21, "author_name"

    const-string v22, "publication"

    const-string v23, "date"

    filled-new-array/range {v16 .. v23}, [Ljava/lang/String;

    move-result-object v9

    const/16 v3, 0x8

    new-array v10, v3, [I

    fill-array-data v10, :array_0

    move-object v5, v0

    invoke-direct/range {v5 .. v10}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 150
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Book_details:Landroid/widget/ListView;

    invoke-virtual {v3, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 152
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Book_details:Landroid/widget/ListView;

    new-instance v4, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;

    invoke-direct {v4, v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;-><init>(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;)V

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 167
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
