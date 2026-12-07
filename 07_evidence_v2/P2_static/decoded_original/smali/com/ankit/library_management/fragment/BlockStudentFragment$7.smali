.class Lcom/ankit/library_management/fragment/BlockStudentFragment$7;
.super Lcom/android/volley/toolbox/StringRequest;
.source "BlockStudentFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/BlockStudentFragment;->ViewStudent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

.field final synthetic val$course:Ljava/lang/String;

.field final synthetic val$sem:Ljava/lang/String;

.field final synthetic val$yr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/BlockStudentFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/BlockStudentFragment;
    .param p2, "method"    # I
    .param p3, "url"    # Ljava/lang/String;
    .param p5, "errorListener"    # Lcom/android/volley/Response$ErrorListener;

    .line 259
    .local p4, "listener":Lcom/android/volley/Response$Listener;, "Lcom/android/volley/Response$Listener<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    iput-object p6, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->val$course:Ljava/lang/String;

    iput-object p7, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->val$yr:Ljava/lang/String;

    iput-object p8, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->val$sem:Ljava/lang/String;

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

    .line 263
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 264
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->val$course:Ljava/lang/String;

    const-string v2, "course"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    iget-object v1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->val$yr:Ljava/lang/String;

    const-string v2, "year"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    iget-object v1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$7;->val$sem:Ljava/lang/String;

    const-string v2, "semester"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    return-object v0
.end method
