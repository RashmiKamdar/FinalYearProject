.class public Lcom/ankit/library_management/LibrarianScanReturn;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LibrarianScanReturn.java"

# interfaces
.implements Linfo/androidhive/barcode/BarcodeReader$BarcodeReaderListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;
    }
.end annotation


# instance fields
.field barcodeReader:Linfo/androidhive/barcode/BarcodeReader;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .line 98
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 99
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/LibrarianScanReturn;->startActivity(Landroid/content/Intent;)V

    .line 100
    invoke-virtual {p0}, Lcom/ankit/library_management/LibrarianScanReturn;->finish()V

    .line 101
    return-void
.end method

.method public onBitmapScanned(Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;)V"
        }
    .end annotation

    .line 59
    .local p1, "sparseArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    return-void
.end method

.method public onCameraPermissionDenied()V
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/ankit/library_management/LibrarianScanReturn;->finish()V

    .line 69
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 28
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 29
    const v0, 0x7f0c0027

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/LibrarianScanReturn;->setContentView(I)V

    .line 30
    invoke-virtual {p0}, Lcom/ankit/library_management/LibrarianScanReturn;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f090029

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Linfo/androidhive/barcode/BarcodeReader;

    iput-object v0, p0, Lcom/ankit/library_management/LibrarianScanReturn;->barcodeReader:Linfo/androidhive/barcode/BarcodeReader;

    .line 32
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;

    invoke-direct {v0, p0}, Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;-><init>(Lcom/ankit/library_management/LibrarianScanReturn;)V

    .line 34
    .local v0, "alert":Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;
    const-string v1, "Please, enable internet connection before using this app !!"

    invoke-virtual {v0, p0, v1}, Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 36
    .end local v0    # "alert":Lcom/ankit/library_management/LibrarianScanReturn$ViewDialogNet;
    :cond_0
    return-void
.end method

.method public onScanError(Ljava/lang/String;)V
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 63
    invoke-virtual {p0}, Lcom/ankit/library_management/LibrarianScanReturn;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error occurred while scanning "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 64
    return-void
.end method

.method public onScanned(Lcom/google/android/gms/vision/barcode/Barcode;)V
    .locals 3
    .param p1, "barcode"    # Lcom/google/android/gms/vision/barcode/Barcode;

    .line 42
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianScanReturn;->barcodeReader:Linfo/androidhive/barcode/BarcodeReader;

    invoke-virtual {v0}, Linfo/androidhive/barcode/BarcodeReader;->playBeep()V

    .line 45
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/ankit/library_management/LibrarianScanReturn;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-class v2, Lcom/ankit/library_management/SucessfullyReturn;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 46
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p1, Lcom/google/android/gms/vision/barcode/Barcode;->displayValue:Ljava/lang/String;

    const-string v2, "code"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 47
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/LibrarianScanReturn;->startActivity(Landroid/content/Intent;)V

    .line 48
    invoke-virtual {p0}, Lcom/ankit/library_management/LibrarianScanReturn;->finish()V

    .line 49
    return-void
.end method

.method public onScannedMultiple(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/vision/barcode/Barcode;",
            ">;)V"
        }
    .end annotation

    .line 54
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/vision/barcode/Barcode;>;"
    return-void
.end method
