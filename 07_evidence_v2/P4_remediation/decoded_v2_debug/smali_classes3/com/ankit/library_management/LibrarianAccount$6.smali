.class Lcom/ankit/library_management/LibrarianAccount$6;
.super Ljava/lang/Object;
.source "LibrarianAccount.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianAccount;->logout_Conformation()V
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

    .line 310
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianAccount$6;->this$0:Lcom/ankit/library_management/LibrarianAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 314
    return-void
.end method
