.class Lcom/ankit/library_management/LoginActivity$ViewDialog;
.super Ljava/lang/Object;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewDialog"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LoginActivity;


# direct methods
.method private constructor <init>(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$ViewDialog;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private showDialog(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "msg"    # Ljava/lang/String;

    .line 180
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 181
    .local v0, "dialog":Landroid/app/Dialog;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 182
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 183
    const v1, 0x7f0c0030

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 185
    const v1, 0x7f0900fe

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 186
    .local v1, "text":Landroid/widget/TextView;
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 188
    const v2, 0x7f090033

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 189
    .local v2, "dialogButton":Landroid/widget/Button;
    new-instance v3, Lcom/ankit/library_management/LoginActivity$ViewDialog$1;

    invoke-direct {v3, p0, v0}, Lcom/ankit/library_management/LoginActivity$ViewDialog$1;-><init>(Lcom/ankit/library_management/LoginActivity$ViewDialog;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 199
    return-void
.end method
