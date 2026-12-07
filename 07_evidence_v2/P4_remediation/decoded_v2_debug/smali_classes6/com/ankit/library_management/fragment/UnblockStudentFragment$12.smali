.class Lcom/ankit/library_management/fragment/UnblockStudentFragment$12;
.super Ljava/lang/Object;
.source "UnblockStudentFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Conformation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 347
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$12;->this$0:Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 350
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 351
    return-void
.end method
