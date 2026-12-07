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

    .line 78
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 78
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/View_Issued_Books$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 18
    .param p1, "response"    # Ljava/lang/String;

    .line 82
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "date"

    const-string v4, "book_name"

    const-string v5, "phone"

    const-string v6, "email"

    const-string v7, "urn"

    const-string v8, "name"

    invoke-static {}, Lcom/ankit/library_management/View_Issued_Books;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Search Response: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    iget-object v0, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v0}, Lcom/ankit/library_management/View_Issued_Books;->access$100(Lcom/ankit/library_management/View_Issued_Books;)V

    .line 85
    const/4 v9, 0x0

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 87
    .local v0, "jsonArray":Lorg/json/JSONArray;
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 89
    .local v10, "jsonObject":Lorg/json/JSONArray;
    if-eqz v2, :cond_0

    .line 90
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_0

    .line 93
    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 95
    .local v12, "c":Lorg/json/JSONObject;
    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/ankit/library_management/View_Issued_Books;->access$202(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 96
    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/ankit/library_management/View_Issued_Books;->access$302(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 97
    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/ankit/library_management/View_Issued_Books;->access$402(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/ankit/library_management/View_Issued_Books;->access$502(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 99
    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/ankit/library_management/View_Issued_Books;->access$602(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 100
    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/ankit/library_management/View_Issued_Books;->access$702(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 105
    .local v13, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v14}, Lcom/ankit/library_management/View_Issued_Books;->access$200(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v8, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v14}, Lcom/ankit/library_management/View_Issued_Books;->access$300(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v7, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v14}, Lcom/ankit/library_management/View_Issued_Books;->access$400(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v6, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v14}, Lcom/ankit/library_management/View_Issued_Books;->access$500(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v5, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v14}, Lcom/ankit/library_management/View_Issued_Books;->access$600(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v4, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v14}, Lcom/ankit/library_management/View_Issued_Books;->access$700(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v3, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v14, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v14, v14, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    nop

    .end local v12    # "c":Lorg/json/JSONObject;
    .end local v13    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 122
    .end local v0    # "jsonArray":Lorg/json/JSONArray;
    .end local v10    # "jsonObject":Lorg/json/JSONArray;
    .end local v11    # "i":I
    :cond_0
    goto :goto_1

    .line 116
    :catch_0
    move-exception v0

    .line 117
    .local v0, "e":Ljava/lang/Exception;
    iget-object v10, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v10, v10, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    .line 118
    iget-object v10, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    invoke-static {v10}, Lcom/ankit/library_management/View_Issued_Books;->access$800(Lcom/ankit/library_management/View_Issued_Books;)Landroid/widget/ProgressBar;

    move-result-object v10

    const/16 v11, 0x8

    invoke-virtual {v10, v11}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 119
    iget-object v10, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v10, v10, Lcom/ankit/library_management/View_Issued_Books;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 120
    iget-object v10, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v10, v10, Lcom/ankit/library_management/View_Issued_Books;->Hint_res:Landroid/widget/TextView;

    const-string v11, "No data found try again !"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 123
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v0, Landroid/widget/SimpleAdapter;

    iget-object v13, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v14, v13, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    const v15, 0x7f0c006a

    const/4 v10, 0x6

    new-array v11, v10, [Ljava/lang/String;

    aput-object v8, v11, v9

    const/4 v8, 0x1

    aput-object v7, v11, v8

    const/4 v7, 0x2

    aput-object v6, v11, v7

    const/4 v6, 0x3

    aput-object v5, v11, v6

    const/4 v5, 0x4

    aput-object v4, v11, v5

    const/4 v4, 0x5

    aput-object v3, v11, v4

    new-array v3, v10, [I

    fill-array-data v3, :array_0

    move-object v12, v0

    move-object/from16 v16, v11

    move-object/from16 v17, v3

    invoke-direct/range {v12 .. v17}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    .line 127
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v3, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v3, v3, Lcom/ankit/library_management/View_Issued_Books;->Book_details:Landroid/widget/ListView;

    invoke-virtual {v3, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 129
    iget-object v3, v1, Lcom/ankit/library_management/View_Issued_Books$1;->this$0:Lcom/ankit/library_management/View_Issued_Books;

    iget-object v3, v3, Lcom/ankit/library_management/View_Issued_Books;->Book_details:Landroid/widget/ListView;

    new-instance v4, Lcom/ankit/library_management/View_Issued_Books$1$1;

    invoke-direct {v4, v1}, Lcom/ankit/library_management/View_Issued_Books$1$1;-><init>(Lcom/ankit/library_management/View_Issued_Books$1;)V

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 135
    return-void

    nop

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
