.class Lcom/ankit/library_management/AddBooks$6;
.super Lcom/android/volley/toolbox/StringRequest;
.source "AddBooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/AddBooks;->AddBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/AddBooks;

.field final synthetic val$author:Ljava/lang/String;

.field final synthetic val$cate:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$publication:Ljava/lang/String;

.field final synthetic val$quant:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/AddBooks;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/AddBooks;
    .param p2, "method"    # I
    .param p3, "url"    # Ljava/lang/String;
    .param p5, "errorListener"    # Lcom/android/volley/Response$ErrorListener;

    .line 207
    .local p4, "listener":Lcom/android/volley/Response$Listener;, "Lcom/android/volley/Response$Listener<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/ankit/library_management/AddBooks$6;->this$0:Lcom/ankit/library_management/AddBooks;

    iput-object p6, p0, Lcom/ankit/library_management/AddBooks$6;->val$name:Ljava/lang/String;

    iput-object p7, p0, Lcom/ankit/library_management/AddBooks$6;->val$author:Ljava/lang/String;

    iput-object p8, p0, Lcom/ankit/library_management/AddBooks$6;->val$publication:Ljava/lang/String;

    iput-object p9, p0, Lcom/ankit/library_management/AddBooks$6;->val$cate:Ljava/lang/String;

    iput-object p10, p0, Lcom/ankit/library_management/AddBooks$6;->val$quant:Ljava/lang/String;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/android/volley/toolbox/StringRequest;-><init>(ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    return-void
.end method


# virtual methods
.method protected getParams()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 212
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 213
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$6;->val$name:Ljava/lang/String;

    const-string v2, "name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$6;->val$author:Ljava/lang/String;

    const-string v2, "author"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$6;->val$publication:Ljava/lang/String;

    const-string v2, "publication"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$6;->val$cate:Ljava/lang/String;

    const-string v2, "cate"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks$6;->val$quant:Ljava/lang/String;

    const-string v2, "qunat"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    return-object v0
.end method
