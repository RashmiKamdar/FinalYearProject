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

    .line 94
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 94
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 22
    .param p1, "response"    # Ljava/lang/String;

    .line 98
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "date"

    const-string v4, "publication"

    const-string v5, "author_name"

    const-string v6, "book_name"

    const-string v7, "phone"

    const-string v8, "email"

    const-string v9, "urn"

    const-string v10, "name"

    invoke-static {}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Search Response: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v0, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v0}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$100(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)V

    .line 101
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 103
    .local v0, "jsonArray":Lorg/json/JSONArray;
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 105
    .local v13, "jsonObject":Lorg/json/JSONArray;
    if-eqz v2, :cond_1

    .line 106
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_0

    .line 109
    invoke-virtual {v0, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 111
    .local v15, "c":Lorg/json/JSONObject;
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$202(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 112
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$302(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 113
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$402(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$502(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 115
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$602(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 116
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$702(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 117
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$802(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 118
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$902(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 123
    .local v11, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$200(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$300(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v9, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$400(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v8, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$500(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v7, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$600(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v6, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$700(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$800(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v4, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v12}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$900(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v3, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v12, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v12, v12, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    nop

    .end local v11    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v15    # "c":Lorg/json/JSONObject;
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_0

    .line 134
    .end local v14    # "i":I
    :cond_0
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v11}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$1000(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Landroid/widget/ProgressBar;

    move-result-object v11

    const/16 v12, 0x8

    invoke-virtual {v11, v12}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 135
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v11, v11, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    .end local v0    # "jsonArray":Lorg/json/JSONArray;
    .end local v13    # "jsonObject":Lorg/json/JSONArray;
    :cond_1
    goto :goto_1

    .line 137
    :catch_0
    move-exception v0

    .line 138
    .local v0, "e":Ljava/lang/Exception;
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v11, v11, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    .line 139
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    invoke-static {v11}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->access$1000(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;)Landroid/widget/ProgressBar;

    move-result-object v11

    const/16 v12, 0x8

    invoke-virtual {v11, v12}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 140
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v11, v11, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Hint_res:Landroid/widget/TextView;

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 141
    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v11, v11, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Hint_res:Landroid/widget/TextView;

    const-string v12, "No data found try again !"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 144
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    .line 145
    invoke-virtual {v11}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v17

    iget-object v11, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v11, v11, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->JsonList:Ljava/util/ArrayList;

    const v19, 0x7f0c0068

    const/16 v12, 0x8

    new-array v13, v12, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v10, v13, v12

    const/4 v10, 0x1

    aput-object v9, v13, v10

    const/4 v9, 0x2

    aput-object v8, v13, v9

    const/4 v8, 0x3

    aput-object v7, v13, v8

    const/4 v7, 0x4

    aput-object v6, v13, v7

    const/4 v6, 0x5

    aput-object v5, v13, v6

    const/4 v5, 0x6

    aput-object v4, v13, v5

    const/4 v4, 0x7

    aput-object v3, v13, v4

    const/16 v3, 0x8

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    move-object/from16 v16, v0

    move-object/from16 v18, v11

    move-object/from16 v20, v13

    move-object/from16 v21, v3

    invoke-direct/range {v16 .. v21}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 148
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Book_details:Landroid/widget/ListView;

    invoke-virtual {v3, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 150
    iget-object v3, v1, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;->this$0:Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;

    iget-object v3, v3, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment;->Book_details:Landroid/widget/ListView;

    new-instance v4, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;

    invoke-direct {v4, v1}, Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1$1;-><init>(Lcom/ankit/library_management/fragment/LibrarianViewReturnedFragment$1;)V

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 165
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
