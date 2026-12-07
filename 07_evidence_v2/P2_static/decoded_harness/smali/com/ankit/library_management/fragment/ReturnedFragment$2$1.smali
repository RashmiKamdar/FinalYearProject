.class Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;
.super Ljava/lang/Object;
.source "ReturnedFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/ReturnedFragment$2;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$2;

.field final synthetic val$resp:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/ReturnedFragment$2;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/ReturnedFragment$2;

    .line 117
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$2;

    iput-object p2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;->val$resp:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 120
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;->this$1:Lcom/ankit/library_management/fragment/ReturnedFragment$2;

    iget-object v0, v0, Lcom/ankit/library_management/fragment/ReturnedFragment$2;->this$0:Lcom/ankit/library_management/fragment/ReturnedFragment;

    invoke-virtual {v0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment$2$1;->val$resp:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 121
    return-void
.end method
