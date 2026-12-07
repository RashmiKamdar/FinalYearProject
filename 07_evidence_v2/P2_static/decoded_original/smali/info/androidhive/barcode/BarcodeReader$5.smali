.class Linfo/androidhive/barcode/BarcodeReader$5;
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

    .line 328
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeReader$5;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 331
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 332
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeReader$5;->this$0:Linfo/androidhive/barcode/BarcodeReader;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.CAMERA"

    aput-object v3, v1, v2

    const/16 v2, 0x65

    invoke-virtual {v0, v1, v2}, Linfo/androidhive/barcode/BarcodeReader;->requestPermissions([Ljava/lang/String;I)V

    .line 333
    return-void
.end method
