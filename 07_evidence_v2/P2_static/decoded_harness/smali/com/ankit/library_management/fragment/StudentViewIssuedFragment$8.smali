.class Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$8;
.super Ljava/lang/Object;
.source "StudentViewIssuedFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Conformation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 294
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$8;->this$0:Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 297
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 298
    return-void
.end method
