.class public Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
.super Landroidx/fragment/app/Fragment;
.source "LibrarianViewIssuedFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$ViewDialogNet;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field public Book_details:Landroid/widget/ListView;

.field private Email:Ljava/lang/String;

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

.field private Urn:Ljava/lang/String;

.field private author:Ljava/lang/String;

.field private book:Ljava/lang/String;

.field private date:Ljava/lang/String;

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field private email:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;

.field private phone:Ljava/lang/String;

.field private progressBar:Landroid/widget/ProgressBar;

.field private publication:Ljava/lang/String;

.field private session:Lcom/ankit/library_management/helper/SessionManager;

.field private urn:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 60
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->hideDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$200(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->name:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->urn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->urn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->email:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$402(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->email:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->phone:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->phone:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->book:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->book:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->author:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$702(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->author:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->publication:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->publication:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;

    .line 46
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->date:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$902(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->date:Ljava/lang/String;

    return-object p1
.end method

.method private hideDialog()V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 194
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 189
    :cond_0
    return-void
.end method


# virtual methods
.method public ViewIssuedBooks()V
    .locals 8

    .line 87
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 88
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v1, "Searching please wait..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 90
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->showDialog()V

    .line 91
    new-instance v0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$3;

    sget-object v5, Lcom/ankit/library_management/helper/Functions;->LIBRARIAN_VIEW_ISSUED_BOOKS_URL:Ljava/lang/String;

    new-instance v6, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$1;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$1;-><init>(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)V

    new-instance v7, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$2;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$2;-><init>(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;)V

    const/4 v4, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment$3;-><init>(Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 183
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;)V

    .line 184
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 64
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 65
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 69
    const v0, 0x7f0c0045

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 71
    .local v0, "view":Landroid/view/View;
    const v2, 0x7f0900be

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->Book_details:Landroid/widget/ListView;

    .line 72
    const v2, 0x7f090100

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    .line 73
    const v2, 0x7f090006

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->progressBar:Landroid/widget/ProgressBar;

    .line 74
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    .line 76
    new-instance v2, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    .line 77
    invoke-virtual {v2, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 80
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 81
    .local v1, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 83
    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/LibrarianViewIssuedFragment;->ViewIssuedBooks()V

    .line 84
    return-object v0
.end method
