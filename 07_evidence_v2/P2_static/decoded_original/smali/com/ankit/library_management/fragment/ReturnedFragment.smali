.class public Lcom/ankit/library_management/fragment/ReturnedFragment;
.super Landroidx/fragment/app/Fragment;
.source "ReturnedFragment.java"


# static fields
.field private static final QRcodeWidth:I = 0x1f4

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private AuthorName:Landroid/widget/TextView;

.field private Batch:Landroid/widget/TextView;

.field private BookName:Landroid/widget/TextView;

.field private Cancel:Landroid/widget/Button;

.field private Emial:Landroid/widget/TextView;

.field private Hint_Res:Landroid/widget/TextView;

.field private QrImage:Landroid/widget/ImageView;

.field private StudentName:Landroid/widget/TextView;

.field private URN:Landroid/widget/TextView;

.field private bitmap:Landroid/graphics/Bitmap;

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field private pDialog:Landroid/app/ProgressDialog;

.field private qrView:Lcom/ankit/library_management/QrView;

.field private urn:Ljava/lang/String;

.field private user:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lcom/ankit/library_management/fragment/IssuedFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/fragment/ReturnedFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->user:Ljava/util/HashMap;

    .line 56
    return-void
.end method

.method private FetchQR(Ljava/lang/String;)V
    .locals 10
    .param p1, "urn"    # Ljava/lang/String;

    .line 161
    const-string v0, "req_register"

    .line 162
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->qrView:Lcom/ankit/library_management/QrView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/ankit/library_management/QrView;->setVisibility(I)V

    .line 163
    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Cancel:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 164
    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Hint_Res:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 165
    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Searching please wait..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 166
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->showDialog()V

    .line 167
    new-instance v1, Lcom/ankit/library_management/fragment/ReturnedFragment$7;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->Search_Pending_Return_BOOK_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/fragment/ReturnedFragment$5;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/fragment/ReturnedFragment$5;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    new-instance v8, Lcom/ankit/library_management/fragment/ReturnedFragment$6;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/fragment/ReturnedFragment$6;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/ankit/library_management/fragment/ReturnedFragment$7;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 246
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 247
    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/fragment/ReturnedFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->cancel_Conformation()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lcom/ankit/library_management/fragment/ReturnedFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Emial:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Batch:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->AuthorName:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->BookName:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Hint_Res:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/ankit/library_management/fragment/ReturnedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->urn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/ankit/library_management/fragment/ReturnedFragment;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 40
    invoke-direct {p0, p1}, Lcom/ankit/library_management/fragment/ReturnedFragment;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/ankit/library_management/fragment/ReturnedFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->hideDialog()V

    return-void
.end method

.method static synthetic access$300(Lcom/ankit/library_management/fragment/ReturnedFragment;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 40
    invoke-direct {p0, p1}, Lcom/ankit/library_management/fragment/ReturnedFragment;->FetchQR(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/Button;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Cancel:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic access$500(Lcom/ankit/library_management/fragment/ReturnedFragment;)Lcom/ankit/library_management/QrView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->qrView:Lcom/ankit/library_management/QrView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/graphics/Bitmap;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$602(Lcom/ankit/library_management/fragment/ReturnedFragment;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;
    .param p1, "x1"    # Landroid/graphics/Bitmap;

    .line 40
    iput-object p1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->bitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$700(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->QrImage:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$800(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->StudentName:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$900(Lcom/ankit/library_management/fragment/ReturnedFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/ReturnedFragment;

    .line 40
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->URN:Landroid/widget/TextView;

    return-object v0
.end method

.method private cancel(Ljava/lang/String;)V
    .locals 10
    .param p1, "urn"    # Ljava/lang/String;

    .line 100
    const-string v0, "req_register"

    .line 101
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Cancelling request..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 102
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->showDialog()V

    .line 104
    new-instance v1, Lcom/ankit/library_management/fragment/ReturnedFragment$4;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->Cancel_Return_BOOK_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/fragment/ReturnedFragment$2;

    invoke-direct {v7, p0, p1}, Lcom/ankit/library_management/fragment/ReturnedFragment$2;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;Ljava/lang/String;)V

    new-instance v8, Lcom/ankit/library_management/fragment/ReturnedFragment$3;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/fragment/ReturnedFragment$3;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/ankit/library_management/fragment/ReturnedFragment$4;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 156
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 157
    return-void
.end method

.method private cancel_Conformation()V
    .locals 3

    .line 293
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 295
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    const-string v1, "Cancellation"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 296
    const-string v1, "Do you want to cancel request?"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 297
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 300
    new-instance v1, Lcom/ankit/library_management/fragment/ReturnedFragment$8;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/fragment/ReturnedFragment$8;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    const-string v2, "Confirm"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 307
    new-instance v1, Lcom/ankit/library_management/fragment/ReturnedFragment$9;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/fragment/ReturnedFragment$9;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 314
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 316
    .local v1, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    new-instance v2, Lcom/ankit/library_management/fragment/ReturnedFragment$10;

    invoke-direct {v2, p0, v1}, Lcom/ankit/library_management/fragment/ReturnedFragment$10;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 332
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 333
    return-void
.end method

.method private hideDialog()V
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 291
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 285
    iget-object v0, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 286
    :cond_0
    return-void
.end method


# virtual methods
.method TextToImageEncode(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 13
    .param p1, "Value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    .line 252
    :try_start_0
    new-instance v0, Lcom/google/zxing/MultiFormatWriter;

    invoke-direct {v0}, Lcom/google/zxing/MultiFormatWriter;-><init>()V

    sget-object v1, Lcom/google/zxing/BarcodeFormat;->DATA_MATRIX:Lcom/google/zxing/BarcodeFormat;

    sget-object v2, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    const/16 v3, 0x1f4

    const/16 v4, 0x1f4

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/google/zxing/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    .local v0, "bitMatrix":Lcom/google/zxing/common/BitMatrix;
    nop

    .line 262
    invoke-virtual {v0}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v9

    .line 264
    .local v9, "bitMatrixWidth":I
    invoke-virtual {v0}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v10

    .line 266
    .local v10, "bitMatrixHeight":I
    mul-int v1, v9, v10

    new-array v11, v1, [I

    .line 268
    .local v11, "pixels":[I
    const/4 v1, 0x0

    .local v1, "y":I
    :goto_0
    if-ge v1, v10, :cond_2

    .line 269
    mul-int v2, v1, v9

    .line 271
    .local v2, "offset":I
    const/4 v3, 0x0

    .local v3, "x":I
    :goto_1
    if-ge v3, v9, :cond_1

    .line 273
    add-int v4, v2, v3

    invoke-virtual {v0, v3, v1}, Lcom/google/zxing/common/BitMatrix;->get(II)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 274
    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f06001e

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0600a2

    :goto_2
    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    aput v5, v11, v4

    .line 271
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 268
    .end local v2    # "offset":I
    .end local v3    # "x":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 277
    .end local v1    # "y":I
    :cond_2
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v9, v10, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 279
    .local v12, "bitmap":Landroid/graphics/Bitmap;
    const/4 v3, 0x0

    const/16 v4, 0x1f4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v12

    move-object v2, v11

    move v7, v9

    move v8, v10

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 280
    return-object v12

    .line 258
    .end local v0    # "bitMatrix":Lcom/google/zxing/common/BitMatrix;
    .end local v9    # "bitMatrixWidth":I
    .end local v10    # "bitMatrixHeight":I
    .end local v11    # "pixels":[I
    .end local v12    # "bitmap":Landroid/graphics/Bitmap;
    :catch_0
    move-exception v0

    .line 260
    .local v0, "Illegalargumentexception":Ljava/lang/IllegalArgumentException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 60
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 61
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 65
    const v0, 0x7f0c0046

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 67
    .local v0, "view":Landroid/view/View;
    const v2, 0x7f0900ba

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->QrImage:Landroid/widget/ImageView;

    .line 68
    const v2, 0x7f09008b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/ankit/library_management/QrView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->qrView:Lcom/ankit/library_management/QrView;

    .line 69
    const v2, 0x7f090072

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Hint_Res:Landroid/widget/TextView;

    .line 70
    const v2, 0x7f090037

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Cancel:Landroid/widget/Button;

    .line 71
    const v2, 0x7f090026

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->AuthorName:Landroid/widget/TextView;

    .line 72
    const v2, 0x7f090001

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->BookName:Landroid/widget/TextView;

    .line 73
    const v2, 0x7f0900a0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->StudentName:Landroid/widget/TextView;

    .line 74
    const v2, 0x7f090115

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->URN:Landroid/widget/TextView;

    .line 75
    const v2, 0x7f09005c

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Emial:Landroid/widget/TextView;

    .line 76
    const v2, 0x7f09002b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Batch:Landroid/widget/TextView;

    .line 80
    new-instance v2, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->pDialog:Landroid/app/ProgressDialog;

    .line 81
    invoke-virtual {v2, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 83
    new-instance v1, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/ReturnedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 84
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/DatabaseHandler;->getUserDetails()Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->user:Ljava/util/HashMap;

    .line 86
    const-string v2, "urn_no"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->urn:Ljava/lang/String;

    .line 88
    invoke-direct {p0, v1}, Lcom/ankit/library_management/fragment/ReturnedFragment;->FetchQR(Ljava/lang/String;)V

    .line 90
    iget-object v1, p0, Lcom/ankit/library_management/fragment/ReturnedFragment;->Cancel:Landroid/widget/Button;

    new-instance v2, Lcom/ankit/library_management/fragment/ReturnedFragment$1;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/fragment/ReturnedFragment$1;-><init>(Lcom/ankit/library_management/fragment/ReturnedFragment;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    return-object v0
.end method
