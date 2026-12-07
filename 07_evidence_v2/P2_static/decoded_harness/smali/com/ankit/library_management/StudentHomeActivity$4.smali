.class Lcom/ankit/library_management/StudentHomeActivity$4;
.super Ljava/lang/Object;
.source "StudentHomeActivity.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentHomeActivity;->SearchBooks(Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/StudentHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 261
    iput-object p1, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 261
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/StudentHomeActivity$4;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 12
    .param p1, "response"    # Ljava/lang/String;

    .line 265
    const-string v0, "quantity"

    const-string v1, "category"

    const-string v2, "publication"

    const-string v3, "author"

    const-string v4, "book_name"

    iget-object v5, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v5}, Lcom/ankit/library_management/StudentHomeActivity;->access$300(Lcom/ankit/library_management/StudentHomeActivity;)V

    .line 266
    invoke-static {}, Lcom/ankit/library_management/StudentHomeActivity;->access$400()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Fetch Books Response: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    :try_start_0
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 270
    .local v5, "jsonArray":Lorg/json/JSONArray;
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 272
    .local v6, "jsonObject":Lorg/json/JSONArray;
    if-eqz p1, :cond_1

    .line 273
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_0

    .line 276
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 278
    .local v8, "c":Lorg/json/JSONObject;
    iget-object v9, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/StudentHomeActivity;->book_name:Ljava/lang/String;

    .line 279
    iget-object v9, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/StudentHomeActivity;->author:Ljava/lang/String;

    .line 280
    iget-object v9, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/StudentHomeActivity;->publication:Ljava/lang/String;

    .line 281
    iget-object v9, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/StudentHomeActivity;->category:Ljava/lang/String;

    .line 282
    iget-object v9, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/StudentHomeActivity;->quantity:Ljava/lang/String;

    .line 284
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 287
    .local v9, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v10, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/StudentHomeActivity;->book_name:Ljava/lang/String;

    invoke-virtual {v9, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    iget-object v10, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/StudentHomeActivity;->author:Ljava/lang/String;

    invoke-virtual {v9, v3, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    iget-object v10, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/StudentHomeActivity;->publication:Ljava/lang/String;

    invoke-virtual {v9, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    iget-object v10, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/StudentHomeActivity;->category:Ljava/lang/String;

    invoke-virtual {v9, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iget-object v10, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/StudentHomeActivity;->quantity:Ljava/lang/String;

    invoke-virtual {v9, v0, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    iget-object v10, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/StudentHomeActivity;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    nop

    .end local v8    # "c":Lorg/json/JSONObject;
    .end local v9    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 295
    .end local v7    # "i":I
    :cond_0
    iget-object v7, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v7, v7, Lcom/ankit/library_management/StudentHomeActivity;->Result_Lable:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 300
    .end local v5    # "jsonArray":Lorg/json/JSONArray;
    .end local v6    # "jsonObject":Lorg/json/JSONArray;
    :cond_1
    goto :goto_1

    .line 298
    :catch_0
    move-exception v5

    .line 299
    .local v5, "e":Ljava/lang/Exception;
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 301
    .end local v5    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v5, Landroid/widget/SimpleAdapter;

    iget-object v7, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v8, v7, Lcom/ankit/library_management/StudentHomeActivity;->JsonList:Ljava/util/ArrayList;

    const v9, 0x7f0c0041

    const/4 v6, 0x5

    new-array v10, v6, [Ljava/lang/String;

    const/4 v11, 0x0

    aput-object v4, v10, v11

    const/4 v4, 0x1

    aput-object v3, v10, v4

    const/4 v3, 0x2

    aput-object v2, v10, v3

    const/4 v2, 0x3

    aput-object v1, v10, v2

    const/4 v1, 0x4

    aput-object v0, v10, v1

    new-array v11, v6, [I

    fill-array-data v11, :array_0

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    move-object v0, v5

    .line 304
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v1, v1, Lcom/ankit/library_management/StudentHomeActivity;->DetailsListView:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 305
    iget-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity$4;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    iget-object v1, v1, Lcom/ankit/library_management/StudentHomeActivity;->DetailsListView:Landroid/widget/ListView;

    new-instance v2, Lcom/ankit/library_management/StudentHomeActivity$4$1;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/StudentHomeActivity$4$1;-><init>(Lcom/ankit/library_management/StudentHomeActivity$4;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 330
    return-void

    :array_0
    .array-data 4
        0x7f09002e
        0x7f090025
        0x7f0900b9
        0x7f09003b
        0x7f090028
    .end array-data
.end method
