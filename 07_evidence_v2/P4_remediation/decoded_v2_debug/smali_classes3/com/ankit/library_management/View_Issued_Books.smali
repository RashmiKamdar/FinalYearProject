.class public Lcom/ankit/library_management/View_Issued_Books;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "View_Issued_Books.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/View_Issued_Books$ViewDialogNet;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field public Book_details:Landroid/widget/ListView;

.field public Hint_res:Landroid/widget/TextView;

.field JsonList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private book:Ljava/lang/String;

.field private date:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;

.field private phone:Ljava/lang/String;

.field private progressBar:Landroid/widget/ProgressBar;

.field private urn:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/ankit/library_management/View_Issued_Books;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/View_Issued_Books;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 38
    sget-object v0, Lcom/ankit/library_management/View_Issued_Books;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ankit/library_management/View_Issued_Books;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    invoke-direct {p0}, Lcom/ankit/library_management/View_Issued_Books;->hideDialog()V

    return-void
.end method

.method static synthetic access$200(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->name:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->urn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books;->urn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->email:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$402(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books;->email:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->phone:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books;->phone:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->book:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books;->book:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/ankit/library_management/View_Issued_Books;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->date:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$702(Lcom/ankit/library_management/View_Issued_Books;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/ankit/library_management/View_Issued_Books;->date:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/ankit/library_management/View_Issued_Books;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/View_Issued_Books;

    .line 38
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method private hideDialog()V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 169
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 164
    :cond_0
    return-void
.end method


# virtual methods
.method public ViewIssuedBooks()V
    .locals 8

    .line 75
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 76
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 77
    iget-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->pDialog:Landroid/app/ProgressDialog;

    const-string v1, "Searching please wait..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 78
    invoke-direct {p0}, Lcom/ankit/library_management/View_Issued_Books;->showDialog()V

    .line 79
    new-instance v0, Lcom/ankit/library_management/View_Issued_Books$3;

    sget-object v5, Lcom/ankit/library_management/helper/Functions;->LIBRARIAN_VIEW_ISSUED_BOOKS_URL:Ljava/lang/String;

    new-instance v6, Lcom/ankit/library_management/View_Issued_Books$1;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/View_Issued_Books$1;-><init>(Lcom/ankit/library_management/View_Issued_Books;)V

    new-instance v7, Lcom/ankit/library_management/View_Issued_Books$2;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/View_Issued_Books$2;-><init>(Lcom/ankit/library_management/View_Issued_Books;)V

    const/4 v4, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/ankit/library_management/View_Issued_Books$3;-><init>(Lcom/ankit/library_management/View_Issued_Books;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 158
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;)V

    .line 159
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 50
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    const v0, 0x7f0c0020

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/View_Issued_Books;->setContentView(I)V

    .line 52
    const v0, 0x7f0900be

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/View_Issued_Books;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->Book_details:Landroid/widget/ListView;

    .line 53
    const v0, 0x7f090100

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/View_Issued_Books;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->Hint_res:Landroid/widget/TextView;

    .line 54
    const v0, 0x7f090006

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/View_Issued_Books;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/ankit/library_management/View_Issued_Books;->progressBar:Landroid/widget/ProgressBar;

    .line 55
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/View_Issued_Books;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 56
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/View_Issued_Books;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 57
    invoke-virtual {p0}, Lcom/ankit/library_management/View_Issued_Books;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ankit/library_management/View_Issued_Books;->JsonList:Ljava/util/ArrayList;

    .line 61
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/View_Issued_Books;->pDialog:Landroid/app/ProgressDialog;

    .line 62
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 64
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 65
    .local v1, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/ankit/library_management/View_Issued_Books;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 67
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 68
    new-instance v2, Lcom/ankit/library_management/View_Issued_Books$ViewDialogNet;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/View_Issued_Books$ViewDialogNet;-><init>(Lcom/ankit/library_management/View_Issued_Books;)V

    .line 69
    .local v2, "alert":Lcom/ankit/library_management/View_Issued_Books$ViewDialogNet;
    const-string v3, "Please, enable internet connection before using this app !!"

    invoke-virtual {v2, p0, v3}, Lcom/ankit/library_management/View_Issued_Books$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 71
    .end local v2    # "alert":Lcom/ankit/library_management/View_Issued_Books$ViewDialogNet;
    :cond_0
    invoke-virtual {p0}, Lcom/ankit/library_management/View_Issued_Books;->ViewIssuedBooks()V

    .line 72
    return-void
.end method
