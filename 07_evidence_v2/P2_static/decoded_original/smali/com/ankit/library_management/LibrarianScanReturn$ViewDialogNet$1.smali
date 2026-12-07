.class Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet$1;
.super Ljava/lang/Object;
.source "LibrarianScanReturn.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;

    .line 83
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet$1;->this$1:Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;

    iput-object p2, p0, Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 86
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 87
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 88
    return-void
.end method
