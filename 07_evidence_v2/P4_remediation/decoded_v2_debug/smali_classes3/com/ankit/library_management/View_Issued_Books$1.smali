.class Lcom/ankit/library_management/View_Issued_Books$1;
.super Ljava/lang/Object;
.source "View_Issued_Books.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/View_Issued_Books;->ViewIssuedBooks()V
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
.field final synthetic this$0:Lcom/ankit/library_management/View_Issued_Books;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/View_Issued_Books;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 80
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 80
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/View_Issued_Books$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 13
    .param p1, "response"    # Ljava/lang/String;

    .line 84
    const-string v0, "date"

    const-string v1, "book_name"

    const-string v2, "phone"

    const-string v3, "email"

    const-string v4, "urn"

    const-string v5, "name"

    invoke-static {}, Lcom/ankit/library_management/View_Issued_Books;->access$000()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Search Response: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    iget-object v6, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v6}, Lcom/ankit/library_management/View_Issued_Books;->access$100(Lcom/ankit/library_management/View_Issued_Books;)V

    .line 87
    :try_start_0
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 89
    .local v6, "jsonArray":Lorg/json/JSONArray;
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 91
    .local v7, "jsonObject":Lorg/json/JSONArray;
    if-eqz p1, :cond_0

    .line 92
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 95
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 97
    .local v9, "c":Lorg/json/JSONObject;
    iget-object v10, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/View_Issued_Books;->access$202(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    iget-object v10, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/View_Issued_Books;->access$302(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 99
    iget-object v10, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/View_Issued_Books;->access$402(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 100
    iget-object v10, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/View_Issued_Books;->access$502(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 101
    iget-object v10, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/View_Issued_Books;->access$602(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    iget-object v10, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/ankit/library_management/View_Issued_Books;->access$702(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 104
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 107
    .local v10, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v11}, Lcom/ankit/library_management/View_Issued_Books;->access$200(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v5, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v11}, Lcom/ankit/library_management/View_Issued_Books;->access$300(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v4, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v11}, Lcom/ankit/library_management/View_Issued_Books;->access$400(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v3, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v11}, Lcom/ankit/library_management/View_Issued_Books;->access$500(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v2, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v11}, Lcom/ankit/library_management/View_Issued_Books;->access$600(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v1, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v11}, Lcom/ankit/library_management/View_Issued_Books;->access$700(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v0, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    iget-object v11, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v11, v11, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    nop

    .end local v9    # "c":Lorg/json/JSONObject;
    .end local v10    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 124
    .end local v6    # "jsonArray":Lorg/json/JSONArray;
    .end local v7    # "jsonObject":Lorg/json/JSONArray;
    .end local v8    # "i":I
    :cond_0
    goto :goto_1

    .line 118
    :catch_0
    move-exception v0

    .line 119
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v1, v1, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 120
    iget-object v1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v1}, Lcom/ankit/library_management/View_Issued_Books;->access$800(Lcom/ankit/library_management/View_Issued_Books;)Landroid/widget/ProgressBar;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 121
    iget-object v1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v1, v1, Lcom/ankit/library_management/View_Issued_Books;->Hint_res:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 122
    iget-object v1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v1, v1, Lcom/ankit/library_management/View_Issued_Books;->Hint_res:Landroid/widget/TextView;

    const-string v2, "No data found try again !"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 125
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v4, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v5, v4, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    const v6, 0x7f0c006a

    const-string v7, "name"

    const-string v8, "urn"

    const-string v9, "email"

    const-string v10, "phone"

    const-string v11, "book_name"

    const-string v12, "date"

    filled-new-array/range {v7 .. v12}, [Ljava/lang/String;

    move-result-object v7

    const/4 v1, 0x6

    new-array v8, v1, [I

    fill-array-data v8, :array_0

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 129
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v1, v1, Lcom/ankit/library_management/View_Issued_Books;->Book_details:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 131
    iget-object v1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v1, v1, Lcom/ankit/library_management/View_Issued_Books;->Book_details:Landroid/widget/ListView;

    new-instance v2, Lcom/ankit/library_management/View_Issued_Books$1$1;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/View_Issued_Books$1$1;-><init>(Lcom/ankit/library_management/View_Issued_Books$1;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 137
    return-void

    :array_0
    .array-data 4
        0x7f0900a0
        0x7f090115
        0x7f09005c
        0x7f0900b2
        0x7f09002e
        0x7f09004e
    .end array-data
.end method
