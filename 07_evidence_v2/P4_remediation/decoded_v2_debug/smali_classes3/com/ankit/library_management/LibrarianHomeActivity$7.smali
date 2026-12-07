.class Lcom/ankit/library_management/LibrarianHomeActivity$7;
.super Ljava/lang/Object;
.source "LibrarianHomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/LibrarianHomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianHomeActivity;

    .line 497
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$7;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 501
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$7;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$500(Lcom/ankit/library_management/LibrarianHomeActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$7;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$600(Lcom/ankit/library_management/LibrarianHomeActivity;)V

    .line 504
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$7;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$800(Lcom/ankit/library_management/LibrarianHomeActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$7;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v1}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$700(Lcom/ankit/library_management/LibrarianHomeActivity;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 506
    return-void
.end method
