.class Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;
.super Ljava/lang/Object;
.source "UnblockStudentFragment.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/UnblockStudentFragment;->ViewStudent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 194
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 194
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 13
    .param p1, "response"    # Ljava/lang/String;

    .line 197
    const-string v0, "email"

    const-string v1, "urn_no"

    const-string v2, "surname"

    const-string v3, "name"

    iget-object v4, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v4}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$600(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    .line 198
    invoke-static {}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$700()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Search user Response: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 202
    .local v4, "jsonArray":Lorg/json/JSONArray;
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 204
    .local v5, "jsonObject":Lorg/json/JSONArray;
    if-eqz p1, :cond_0

    .line 205
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_0

    .line 208
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 210
    .local v7, "c":Lorg/json/JSONObject;
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$802(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 211
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$902(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 212
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1002(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 213
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1102(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 215
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 218
    .local v8, "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v9, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$800(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    iget-object v9, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$900(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v2, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    iget-object v9, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1000(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    iget-object v9, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v0, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    iget-object v9, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v11}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$800(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v11}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$900(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1202(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 223
    iget-object v9, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v9}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    nop

    .end local v7    # "c":Lorg/json/JSONObject;
    .end local v8    # "fetchOrders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 233
    .end local v4    # "jsonArray":Lorg/json/JSONArray;
    .end local v5    # "jsonObject":Lorg/json/JSONArray;
    .end local v6    # "i":I
    :cond_0
    goto :goto_1

    .line 228
    :catch_0
    move-exception v4

    .line 229
    .local v4, "e":Ljava/lang/Exception;
    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 230
    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$400(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/ProgressBar;

    move-result-object v5

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 231
    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "No block user found try again !"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 234
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v4, Landroid/widget/SimpleAdapter;

    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 235
    invoke-virtual {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v8

    iget-object v5, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v5}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/util/ArrayList;

    move-result-object v9

    const v10, 0x7f0c0063

    const/4 v5, 0x4

    new-array v11, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v3, v11, v6

    const/4 v3, 0x1

    aput-object v2, v11, v3

    const/4 v2, 0x2

    aput-object v1, v11, v2

    const/4 v1, 0x3

    aput-object v0, v11, v1

    new-array v12, v5, [I

    fill-array-data v12, :array_0

    move-object v7, v4

    invoke-direct/range {v7 .. v12}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    move-object v0, v4

    .line 238
    .local v0, "adapter":Landroid/widget/ListAdapter;
    iget-object v1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1400(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 240
    iget-object v1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-static {v1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->access$1400(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/ListView;

    move-result-object v1

    new-instance v2, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5$1;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 253
    return-void

    nop

    :array_0
    .array-data 4
        0x7f0900a0
        0x7f0900f2
        0x7f090115
        0x7f09005c
    .end array-data
.end method
