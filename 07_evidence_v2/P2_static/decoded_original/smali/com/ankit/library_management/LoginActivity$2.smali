.class Lcom/ankit/library_management/LoginActivity$2;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LoginActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LoginActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LoginActivity;

    .line 261
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$2;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 264
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$2;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LoginActivity;->access$400(Lcom/ankit/library_management/LoginActivity;)V

    .line 265
    return-void
.end method
