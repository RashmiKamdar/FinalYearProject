.class public Lcom/ankit/library_management/Fetch_Books;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Fetch_Books.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field public Book_Category:Landroid/widget/Spinner;

.field DetailsListView:Landroid/widget/ListView;

.field Result_Lable:Landroid/widget/TextView;

.field author:Ljava/lang/String;

.field public book_category:Ljava/lang/String;

.field book_name:Ljava/lang/String;

.field category:Ljava/lang/String;

.field contactJsonList:Ljava/util/ArrayList;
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

.field private pDialog:Landroid/app/ProgressDialog;

.field progressBar:Landroid/widget/ProgressBar;

.field publication:Ljava/lang/String;

.field quantity:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-class v0, Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/Fetch_Books;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lcom/ankit/library_management/Fetch_Books;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private hideDialog()V
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 228
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 223
    :cond_0
    return-void
.end method


# virtual methods
.method public SearchStudents(Ljava/lang/String;)V
    .locals 9
    .param p1, "book_category"    # Ljava/lang/String;

    .line 122
    iget-object v0, p0, Lcom/ankit/library_management/Fetch_Books;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 123
    new-instance v0, Lcom/ankit/library_management/Fetch_Books$4;

    sget-object v5, Lcom/ankit/library_management/helper/Functions;->FETCH_BOOKS_URL:Ljava/lang/String;

    new-instance v6, Lcom/ankit/library_management/Fetch_Books$2;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/Fetch_Books$2;-><init>(Lcom/ankit/library_management/Fetch_Books;)V

    new-instance v7, Lcom/ankit/library_management/Fetch_Books$3;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/Fetch_Books$3;-><init>(Lcom/ankit/library_management/Fetch_Books;)V

    const/4 v4, 0x1

    move-object v2, v0

    move-object v3, p0

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/ankit/library_management/Fetch_Books$4;-><init>(Lcom/ankit/library_management/Fetch_Books;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 217
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;)V

    .line 218
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 56
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 57
    const v0, 0x7f0c001f

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Fetch_Books;->setContentView(I)V

    .line 58
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Fetch_Books;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 59
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Fetch_Books;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 60
    invoke-virtual {p0}, Lcom/ankit/library_management/Fetch_Books;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 62
    const v1, 0x7f0900be

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Fetch_Books;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lcom/ankit/library_management/Fetch_Books;->DetailsListView:Landroid/widget/ListView;

    .line 63
    const v1, 0x7f090006

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Fetch_Books;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/ankit/library_management/Fetch_Books;->progressBar:Landroid/widget/ProgressBar;

    .line 64
    const v1, 0x7f090100

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Fetch_Books;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Fetch_Books;->Result_Lable:Landroid/widget/TextView;

    .line 65
    const v1, 0x7f09003b

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Fetch_Books;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/ankit/library_management/Fetch_Books;->Book_Category:Landroid/widget/Spinner;

    .line 67
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ankit/library_management/Fetch_Books;->contactJsonList:Ljava/util/ArrayList;

    .line 70
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/Fetch_Books;->pDialog:Landroid/app/ProgressDialog;

    .line 71
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 73
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 74
    .local v1, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/ankit/library_management/Fetch_Books;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 76
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 77
    new-instance v3, Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;

    invoke-direct {v3, p0}, Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;-><init>(Lcom/ankit/library_management/Fetch_Books;)V

    .line 78
    .local v3, "alert":Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;
    const-string v4, "Please, enable internet connection before using this app !!"

    invoke-virtual {v3, p0, v4}, Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 81
    .end local v3    # "alert":Lcom/ankit/library_management/Fetch_Books$ViewDialogNet;
    :cond_0
    iget-object v3, p0, Lcom/ankit/library_management/Fetch_Books;->Book_Category:Landroid/widget/Spinner;

    new-instance v4, Lcom/ankit/library_management/Fetch_Books$1;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/Fetch_Books$1;-><init>(Lcom/ankit/library_management/Fetch_Books;)V

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 97
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .local v3, "category":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v4, "Select Category"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    const-string v4, "Storage"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    const-string v4, "Architecture"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    const-string v4, "Cloud Computing"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    const-string v4, "Data Science"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    const-string v4, "Machine Learning"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    const-string v4, "Artificial Intelligence"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    const-string v4, "Soft Skills"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    const-string v4, "Novels"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    iget-object v4, p0, Lcom/ankit/library_management/Fetch_Books;->Book_Category:Landroid/widget/Spinner;

    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 111
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v4, 0x1090008

    invoke-direct {v2, p0, v4, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 114
    .local v2, "dataAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    const v4, 0x1090009

    invoke-virtual {v2, v4}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 117
    iget-object v4, p0, Lcom/ankit/library_management/Fetch_Books;->Book_Category:Landroid/widget/Spinner;

    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 119
    return-void
.end method
