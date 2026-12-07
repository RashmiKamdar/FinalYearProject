.class public Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewDialogNet;
.super Ljava/lang/Object;
.source "Student_Cancel_Book_Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/Student_Cancel_Book_Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewDialogNet"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/Student_Cancel_Book_Request;


# direct methods
.method public constructor <init>(Lcom/ankit/library_management/Student_Cancel_Book_Request;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/Student_Cancel_Book_Request;

    .line 118
    iput-object p1, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewDialogNet;->this$0:Lcom/ankit/library_management/Student_Cancel_Book_Request;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method showDialog(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "msg"    # Ljava/lang/String;

    .line 121
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 122
    .local v0, "dialog":Landroid/app/Dialog;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 123
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 124
    const v1, 0x7f0c0030

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 126
    const v1, 0x7f0900fe

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 127
    .local v1, "text":Landroid/widget/TextView;
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    const v2, 0x7f090033

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 130
    .local v2, "dialogButton":Landroid/widget/Button;
    new-instance v3, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewDialogNet$1;

    invoke-direct {v3, p0, v0}, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewDialogNet$1;-><init>(Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewDialogNet;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 142
    return-void
.end method
