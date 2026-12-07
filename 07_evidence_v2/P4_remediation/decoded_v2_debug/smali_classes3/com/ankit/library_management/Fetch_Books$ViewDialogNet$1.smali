.class Lcom/ankit/library_management/Fetch_Books$ViewDialogNet$1;
.super Ljava/lang/Object;
.source "Fetch_Books.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;

    .line 242
    iput-object p1, p0, Lcom/ankit/library_management/Fetch_Books$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;

    iput-object p2, p0, Lcom/ankit/library_management/Fetch_Books$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 245
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 246
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 247
    return-void
.end method
