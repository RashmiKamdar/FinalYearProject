.class Linfo/androidhive/barcode/BarcodeReader$6;
.super Ljava/lang/Object;
.source "BarcodeReader.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Linfo/androidhive/barcode/BarcodeReader;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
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

    .line 335
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader$6;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 338
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 339
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader$6;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-static {v0}, Linfo/androidhive/barcode/BarcodeReader;->access$200(Linfo/androidhive/barcode/BarcodeReader;)Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;

    move-result-object v0

    invoke-interface {v0}, Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;->onCameraPermissionDenied()V

    .line 340
    return-void
.end method
