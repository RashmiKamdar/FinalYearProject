.class Linfo/androidhive/barcode/BarcodeReader$3;
.super Ljava/lang/Object;
.source "BarcodeReader.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Linfo/androidhive/barcode/BarcodeReader;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Linfo/androidhive/barcode/BarcodeReader;


# direct methods
.method constructor <init>(Linfo/androidhive/barcode/BarcodeReader;)V
    .locals 0
    .param p1, "this$0"    # Linfo/androidhive/barcode/BarcodeReader;

    .line 163
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader$3;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 166
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 167
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader$3;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Linfo/androidhive/barcode/BarcodeReader;->access$302(Linfo/androidhive/barcode/BarcodeReader;Z)Z

    .line 168
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 169
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeReader$3;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-virtual {v1}, Linfo/androidhive/barcode/BarcodeReader;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package"

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 170
    .local v1, "uri":Landroid/net/Uri;
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 171
    iget-object v2, p0, Linfo/androidhive/barcode/BarcodeReader$3;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    const/16 v3, 0x66

    invoke-virtual {v2, v0, v3}, Linfo/androidhive/barcode/BarcodeReader;->startActivityForResult(Landroid/content/Intent;I)V

    .line 172
    return-void
.end method
