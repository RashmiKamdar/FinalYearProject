.class Lcom/ankit/library_management/Fetch_Books$2;
.super Ljava/lang/Object;
.source "Fetch_Books.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Fetch_Books;->SearchStudents(Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/Fetch_Books;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Fetch_Books;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/Fetch_Books;

    .line 122
    iput-object p1, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 122
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/Fetch_Books$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 14
    .param p1, "response"    # Ljava/lang/String;

    .line 126
    const-string v0, "quantity"

    const-string v1, "category"

    const-string v2, "publication"

    const-string v3, "author"

    const-string v4, "book_name"

    invoke-static {}, Lcom/ankit/library_management/Fetch_Books;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Fetch Response: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    const/16 v5, 0x8

    :try_start_0
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 130
    .local v6, "jsonArray":Lorg/json/JSONArray;
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 132
    .local v7, "jsonObject":Lorg/json/JSONArray;
    if-eqz p1, :cond_1

    .line 133
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 136
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 138
    .local v9, "c":Lorg/json/JSONObject;
    iget-object v10, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/ankit/library_management/Fetch_Books;->book_name:Ljava/lang/String;

    .line 139
    iget-object v10, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/ankit/library_management/Fetch_Books;->author:Ljava/lang/String;

    .line 140
    iget-object v10, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/ankit/library_management/Fetch_Books;->publication:Ljava/lang/String;

    .line 141
    iget-object v10, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/ankit/library_management/Fetch_Books;->category:Ljava/lang/String;

    .line 142
    iget-object v10, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/ankit/library_management/Fetch_Books;->quantity:Ljava/lang/String;

    .line 144
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 147
    .local v10, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v11, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v11, v11, Lcom/ankit/library_management/Fetch_Books;->book_name:Ljava/lang/String;

    invoke-virtual {v10, v4, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    iget-object v11, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v11, v11, Lcom/ankit/library_management/Fetch_Books;->author:Ljava/lang/String;

    invoke-virtual {v10, v3, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object v11, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v11, v11, Lcom/ankit/library_management/Fetch_Books;->publication:Ljava/lang/String;

    invoke-virtual {v10, v2, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object v11, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v11, v11, Lcom/ankit/library_management/Fetch_Books;->category:Ljava/lang/String;

    invoke-virtual {v10, v1, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object v11, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v11, v11, Lcom/ankit/library_management/Fetch_Books;->quantity:Ljava/lang/String;

    invoke-virtual {v10, v0, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v11, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v11, v11, Lcom/ankit/library_management/Fetch_Books;->contactJsonList:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    nop

    .end local v9    # "c":Lorg/json/JSONObject;
    .end local v10    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 155
    .end local v8    # "i":I
    :cond_0
    iget-object v8, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v8, v8, Lcom/ankit/library_management/Fetch_Books;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v8, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 156
    iget-object v8, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v8, v8, Lcom/ankit/library_management/Fetch_Books;->Result_Lable:Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    .end local v6    # "jsonArray":Lorg/json/JSONArray;
    .end local v7    # "jsonObject":Lorg/json/JSONArray;
    :cond_1
    goto :goto_1

    .line 159
    :catch_0
    move-exception v6

    .line 160
    .local v6, "e":Ljava/lang/Exception;
    iget-object v7, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v7, v7, Lcom/ankit/library_management/Fetch_Books;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v7, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 161
    invoke-virtual {v6}, Ljava/lang/Exception;->printStackTrace()V

    .line 163
    .end local v6    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v5, Landroid/widget/SimpleAdapter;

    iget-object v9, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v10, v9, Lcom/ankit/library_management/Fetch_Books;->contactJsonList:Ljava/util/ArrayList;

    const v11, 0x7f0c0041

    const/4 v6, 0x5

    new-array v12, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v4, v12, v7

    const/4 v4, 0x1

    aput-object v3, v12, v4

    const/4 v3, 0x2

    aput-object v2, v12, v3

    const/4 v2, 0x3

    aput-object v1, v12, v2

    const/4 v1, 0x4

    aput-object v0, v12, v1

    new-array v13, v6, [I

    fill-array-data v13, :array_0

    move-object v8, v5

    invoke-direct/range {v8 .. v13}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    move-object v0, v5

    .line 167
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v1, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v1, v1, Lcom/ankit/library_management/Fetch_Books;->DetailsListView:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 168
    iget-object v1, p0, Lcom/ankit/library_management/Fetch_Books$2;->this$0:Lcom/ankit/library_management/Fetch_Books;

    iget-object v1, v1, Lcom/ankit/library_management/Fetch_Books;->DetailsListView:Landroid/widget/ListView;

    new-instance v2, Lcom/ankit/library_management/Fetch_Books$2$1;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/Fetch_Books$2$1;-><init>(Lcom/ankit/library_management/Fetch_Books$2;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 192
    return-void

    nop

    :array_0
    .array-data 4
        0x7f09002e
        0x7f090025
        0x7f0900b9
        0x7f09003b
        0x7f090028
    .end array-data
.end method
