.class Lcom/ankit/library_management/StudentHomeActivity$7;
.super Ljava/lang/Object;
.source "StudentHomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/StudentHomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/StudentHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 475
    iput-object p1, p0, Lcom/ankit/library_management/StudentHomeActivity$7;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 479
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$7;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/StudentHomeActivity;->access$500(Lcom/ankit/library_management/StudentHomeActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 480
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$7;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/StudentHomeActivity;->access$600(Lcom/ankit/library_management/StudentHomeActivity;)V

    .line 482
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$7;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/StudentHomeActivity;->access$800(Lcom/ankit/library_management/StudentHomeActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity$7;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v1}, Lcom/ankit/library_management/StudentHomeActivity;->access$700(Lcom/ankit/library_management/StudentHomeActivity;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 484
    return-void
.end method
