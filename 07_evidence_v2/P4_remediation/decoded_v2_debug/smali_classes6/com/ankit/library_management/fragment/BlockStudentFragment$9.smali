.class Lcom/ankit/library_management/fragment/BlockStudentFragment$9;
.super Ljava/lang/Object;
.source "BlockStudentFragment.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/BlockStudentFragment;->blockUser(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/BlockStudentFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/BlockStudentFragment;

    .line 309
    iput-object p1, p0, Lcom/ankit/library_management/fragment/BlockStudentFragment$9;->this$0:Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 0
    .param p1, "error"    # Lcom/android/volley/VolleyError;

    .line 315
    return-void
.end method
