.class Lcom/ankit/library_management/StudentHomeActivity$2;
.super Ljava/lang/Object;
.source "StudentHomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentHomeActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 207
    iput-object p1, p0, Lcom/ankit/library_management/StudentHomeActivity$2;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 210
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$2;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/StudentHomeActivity;->access$200(Lcom/ankit/library_management/StudentHomeActivity;)V

    .line 211
    return-void
.end method
