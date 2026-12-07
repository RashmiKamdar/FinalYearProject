.class Lcom/ankit/library_management/fragment/IssuedFragment$9;
.super Ljava/lang/Object;
.source "IssuedFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/IssuedFragment;->cancel_Conformation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/IssuedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/IssuedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/IssuedFragment;

    .line 307
    iput-object p1, p0, Lcom/ankit/library_management/fragment/IssuedFragment$9;->this$0:Lcom/ankit/library_management/fragment/IssuedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 310
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 311
    return-void
.end method
