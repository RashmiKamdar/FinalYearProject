.class Lcom/ankit/library_management/LibrarianAccount$1;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianAccount;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianAccount;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianAccount;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianAccount;

    .line 100
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$1;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 103
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianAccount$1;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianAccount;->access$000(Lcom/ankit/library_management/LibrarianAccount;)V

    .line 104
    return-void
.end method
