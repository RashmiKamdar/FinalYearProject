.class Lcom/ankit/library_management/LibrarianHomeActivity$4;
.super Ljava/lang/Object;
.source "LibrarianHomeActivity.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianHomeActivity;->SearchBooks(Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianHomeActivity;

    .line 264
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 264
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/LibrarianHomeActivity$4;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 12
    .param p1, "response"    # Ljava/lang/String;

    .line 268
    const-string v0, "quantity"

    const-string v1, "category"

    const-string v2, "publication"

    const-string v3, "author"

    const-string v4, "book_name"

    iget-object v5, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v5}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$300(Lcom/ankit/library_management/LibrarianHomeActivity;)V

    .line 269
    invoke-static {}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$400()Ljava/lang/String;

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

    invoke-static {v5, v6}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    :try_start_0
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 273
    .local v5, "jsonArray":Lorg/json/JSONArray;
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 275
    .local v6, "jsonObject":Lorg/json/JSONArray;
    if-eqz p1, :cond_1

    .line 276
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_0

    .line 279
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 281
    .local v8, "c":Lorg/json/JSONObject;
    iget-object v9, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/LibrarianHomeActivity;->book_name:Ljava/lang/String;

    .line 282
    iget-object v9, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/LibrarianHomeActivity;->author:Ljava/lang/String;

    .line 283
    iget-object v9, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/LibrarianHomeActivity;->publication:Ljava/lang/String;

    .line 284
    iget-object v9, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/LibrarianHomeActivity;->category:Ljava/lang/String;

    .line 285
    iget-object v9, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/ankit/library_management/LibrarianHomeActivity;->quantity:Ljava/lang/String;

    .line 287
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 290
    .local v9, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v10, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/LibrarianHomeActivity;->book_name:Ljava/lang/String;

    invoke-virtual {v9, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iget-object v10, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/LibrarianHomeActivity;->author:Ljava/lang/String;

    invoke-virtual {v9, v3, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    iget-object v10, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/LibrarianHomeActivity;->publication:Ljava/lang/String;

    invoke-virtual {v9, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    iget-object v10, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/LibrarianHomeActivity;->category:Ljava/lang/String;

    invoke-virtual {v9, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-object v10, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/LibrarianHomeActivity;->quantity:Ljava/lang/String;

    invoke-virtual {v9, v0, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    iget-object v10, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v10, v10, Lcom/ankit/library_management/LibrarianHomeActivity;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    nop

    .end local v8    # "c":Lorg/json/JSONObject;
    .end local v9    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 297
    .end local v7    # "i":I
    :cond_0
    iget-object v7, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v7, v7, Lcom/ankit/library_management/LibrarianHomeActivity;->Result_Lable:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 302
    .end local v5    # "jsonArray":Lorg/json/JSONArray;
    .end local v6    # "jsonObject":Lorg/json/JSONArray;
    :cond_1
    goto :goto_1

    .line 300
    :catch_0
    move-exception v5

    .line 301
    .local v5, "e":Ljava/lang/Exception;
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 303
    .end local v5    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v5, Landroid/widget/SimpleAdapter;

    iget-object v7, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v8, v7, Lcom/ankit/library_management/LibrarianHomeActivity;->JsonList:Ljava/util/ArrayList;

    const v9, 0x7f0c0041

    filled-new-array {v4, v3, v2, v1, v0}, [Ljava/lang/String;

    move-result-object v10

    const/4 v0, 0x5

    new-array v11, v0, [I

    fill-array-data v11, :array_0

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    move-object v0, v5

    .line 307
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v1, v1, Lcom/ankit/library_management/LibrarianHomeActivity;->DetailsListView:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 308
    iget-object v1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$4;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    iget-object v1, v1, Lcom/ankit/library_management/LibrarianHomeActivity;->DetailsListView:Landroid/widget/ListView;

    new-instance v2, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/LibrarianHomeActivity$4$1;-><init>(Lcom/ankit/library_management/LibrarianHomeActivity$4;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 333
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
