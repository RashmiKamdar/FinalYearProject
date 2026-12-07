.class public Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewDialogNet;
.super Ljava/lang/Object;
.source "Librarian_View_Issued_Return.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/Librarian_View_Issued_Return;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewDialogNet"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/Librarian_View_Issued_Return;


# direct methods
.method public constructor <init>(Lcom/ankit/library_management/Librarian_View_Issued_Return;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/Librarian_View_Issued_Return;

    .line 65
    iput-object p1, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewDialogNet;->this$0:Lcom/ankit/library_management/Librarian_View_Issued_Return;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method showDialog(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "msg"    # Ljava/lang/String;

    .line 68
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 69
    .local v0, "dialog":Landroid/app/Dialog;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 70
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 71
    const v1, 0x7f0c0030

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 73
    const v1, 0x7f0900fe

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 74
    .local v1, "text":Landroid/widget/TextView;
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    const v2, 0x7f090033

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 77
    .local v2, "dialogButton":Landroid/widget/Button;
    new-instance v3, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewDialogNet$1;

    invoke-direct {v3, p0, v0}, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewDialogNet$1;-><init>(Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewDialogNet;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 89
    return-void
.end method
