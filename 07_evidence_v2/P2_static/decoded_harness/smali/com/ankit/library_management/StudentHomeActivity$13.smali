.class Lcom/ankit/library_management/StudentHomeActivity$13;
.super Ljava/lang/Object;
.source "StudentHomeActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentHomeActivity;->exit_Conformation()V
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

    .line 587
    iput-object p1, p0, Lcom/ankit/library_management/StudentHomeActivity$13;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 590
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 591
    return-void
.end method
