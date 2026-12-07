.class Lcom/ankit/library_management/StudentAccount$1;
.super Ljava/lang/Object;
.source "StudentAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentAccount;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/StudentAccount;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentAccount;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/StudentAccount;

    .line 137
    iput-object p1, p0, Lcom/ankit/library_management/StudentAccount$1;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 140
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount$1;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-static {v0}, Lcom/ankit/library_management/StudentAccount;->access$000(Lcom/ankit/library_management/StudentAccount;)V

    .line 141
    return-void
.end method
