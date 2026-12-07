.class Lcom/ankit/library_management/StudentAccount$7;
.super Ljava/lang/Object;
.source "StudentAccount.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentAccount;->logout_Conformation()V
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

    .line 319
    iput-object p1, p0, Lcom/ankit/library_management/StudentAccount$7;->this$0:Lcom/ankit/library_management/StudentAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 322
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 323
    return-void
.end method
