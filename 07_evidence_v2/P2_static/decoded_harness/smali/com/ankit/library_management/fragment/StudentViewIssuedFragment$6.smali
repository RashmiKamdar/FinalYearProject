.class Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;
.super Lcom/android/volley/toolbox/StringRequest;
.source "StudentViewIssuedFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->ReturnBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

.field final synthetic val$Author:Ljava/lang/String;

.field final synthetic val$Book:Ljava/lang/String;

.field final synthetic val$Category:Ljava/lang/String;

.field final synthetic val$Code:Ljava/lang/String;

.field final synthetic val$Course:Ljava/lang/String;

.field final synthetic val$Email:Ljava/lang/String;

.field final synthetic val$Name:Ljava/lang/String;

.field final synthetic val$Phone:Ljava/lang/String;

.field final synthetic val$Publication:Ljava/lang/String;

.field final synthetic val$Semester:Ljava/lang/String;

.field final synthetic val$Urn:Ljava/lang/String;

.field final synthetic val$Year:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p2, "method"    # I
    .param p3, "url"    # Ljava/lang/String;
    .param p5, "errorListener"    # Lcom/android/volley/Response$ErrorListener;

    .line 254
    .local p4, "listener":Lcom/android/volley/Response$Listener;, "Lcom/android/volley/Response$Listener<Ljava/lang/String;>;"
    move-object v0, p0

    move-object v1, p1

    iput-object v1, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    move-object v2, p6

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Name:Ljava/lang/String;

    move-object v2, p7

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Urn:Ljava/lang/String;

    move-object v2, p8

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Email:Ljava/lang/String;

    move-object v2, p9

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Course:Ljava/lang/String;

    move-object/from16 v2, p10

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Year:Ljava/lang/String;

    move-object/from16 v2, p11

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Semester:Ljava/lang/String;

    move-object/from16 v2, p12

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Phone:Ljava/lang/String;

    move-object/from16 v2, p13

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Book:Ljava/lang/String;

    move-object/from16 v2, p14

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Author:Ljava/lang/String;

    move-object/from16 v2, p15

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Publication:Ljava/lang/String;

    move-object/from16 v2, p16

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Category:Ljava/lang/String;

    move-object/from16 v2, p17

    iput-object v2, v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Code:Ljava/lang/String;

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

    .line 259
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 260
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Name:Ljava/lang/String;

    const-string v2, "name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Urn:Ljava/lang/String;

    const-string v2, "urn"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Email:Ljava/lang/String;

    const-string v2, "email"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Course:Ljava/lang/String;

    const-string v2, "course"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Year:Ljava/lang/String;

    const-string v2, "year"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Semester:Ljava/lang/String;

    const-string v2, "sem"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Phone:Ljava/lang/String;

    const-string v2, "phone"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Book:Ljava/lang/String;

    const-string v2, "book_name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Author:Ljava/lang/String;

    const-string v2, "author"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Publication:Ljava/lang/String;

    const-string v2, "publication"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Category:Ljava/lang/String;

    const-string v2, "category"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;->val$Code:Ljava/lang/String;

    const-string v2, "code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    return-object v0
.end method
