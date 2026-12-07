.class Lcom/ankit/library_management/Student_Book_Info$7;
.super Lcom/android/volley/toolbox/StringRequest;
.source "Student_Book_Info.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Student_Book_Info;->BookNow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/Student_Book_Info;

.field final synthetic val$Author:Ljava/lang/String;

.field final synthetic val$bookname:Ljava/lang/String;

.field final synthetic val$category:Ljava/lang/String;

.field final synthetic val$cod:Ljava/lang/String;

.field final synthetic val$course:Ljava/lang/String;

.field final synthetic val$email:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$publication:Ljava/lang/String;

.field final synthetic val$quantity:Ljava/lang/String;

.field final synthetic val$sem:Ljava/lang/String;

.field final synthetic val$urn:Ljava/lang/String;

.field final synthetic val$year:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Student_Book_Info;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "this$0"    # Lcom/ankit/library_management/Student_Book_Info;
    .param p2, "method"    # I
    .param p3, "url"    # Ljava/lang/String;
    .param p5, "errorListener"    # Lcom/android/volley/Response$ErrorListener;

    .line 218
    .local p4, "listener":Lcom/android/volley/Response$Listener;, "Lcom/android/volley/Response$Listener<Ljava/lang/String;>;"
    move-object v0, p0

    move-object v1, p1

    iput-object v1, v0, Lcom/ankit/library_management/Student_Book_Info$7;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    move-object v2, p6

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$name:Ljava/lang/String;

    move-object v2, p7

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$urn:Ljava/lang/String;

    move-object v2, p8

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$email:Ljava/lang/String;

    move-object v2, p9

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$course:Ljava/lang/String;

    move-object/from16 v2, p10

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$year:Ljava/lang/String;

    move-object/from16 v2, p11

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$sem:Ljava/lang/String;

    move-object/from16 v2, p12

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$bookname:Ljava/lang/String;

    move-object/from16 v2, p13

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$Author:Ljava/lang/String;

    move-object/from16 v2, p14

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$publication:Ljava/lang/String;

    move-object/from16 v2, p15

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$category:Ljava/lang/String;

    move-object/from16 v2, p16

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$quantity:Ljava/lang/String;

    move-object/from16 v2, p17

    iput-object v2, v0, Lcom/ankit/library_management/Student_Book_Info$7;->val$cod:Ljava/lang/String;

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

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

    .line 223
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 224
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$name:Ljava/lang/String;

    const-string v2, "name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$urn:Ljava/lang/String;

    const-string v2, "urn"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$email:Ljava/lang/String;

    const-string v2, "email"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$course:Ljava/lang/String;

    const-string v2, "course"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$year:Ljava/lang/String;

    const-string v2, "year"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$sem:Ljava/lang/String;

    const-string v2, "sem"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$bookname:Ljava/lang/String;

    const-string v2, "book_name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$Author:Ljava/lang/String;

    const-string v2, "author"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$publication:Ljava/lang/String;

    const-string v2, "publication"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$category:Ljava/lang/String;

    const-string v2, "category"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$quantity:Ljava/lang/String;

    const-string v2, "quantity"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info$7;->val$cod:Ljava/lang/String;

    const-string v2, "code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    return-object v0
.end method
