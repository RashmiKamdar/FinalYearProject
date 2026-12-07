.class public Lcom/ankit/library_management/Sucessfully_Issued;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Sucessfully_Issued.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field Qr_Result:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/ankit/library_management/Sucessfully_Issued;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/Sucessfully_Issued;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private IssueBook(Ljava/lang/String;)V
    .locals 10
    .param p1, "code"    # Ljava/lang/String;

    .line 57
    const-string v0, "req_register"

    .line 59
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/Sucessfully_Issued;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Please Wait ..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 60
    invoke-direct {p0}, Lcom/ankit/library_management/Sucessfully_Issued;->showDialog()V

    .line 62
    new-instance v1, Lcom/ankit/library_management/Sucessfully_Issued$3;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->Issue_Book_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/Sucessfully_Issued$1;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/Sucessfully_Issued$1;-><init>(Lcom/ankit/library_management/Sucessfully_Issued;)V

    new-instance v8, Lcom/ankit/library_management/Sucessfully_Issued$2;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/Sucessfully_Issued$2;-><init>(Lcom/ankit/library_management/Sucessfully_Issued;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/ankit/library_management/Sucessfully_Issued$3;-><init>(Lcom/ankit/library_management/Sucessfully_Issued;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 106
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 107
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 26
    sget-object v0, Lcom/ankit/library_management/Sucessfully_Issued;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ankit/library_management/Sucessfully_Issued;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/Sucessfully_Issued;

    .line 26
    invoke-direct {p0}, Lcom/ankit/library_management/Sucessfully_Issued;->hideDialog()V

    return-void
.end method

.method private hideDialog()V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/ankit/library_management/Sucessfully_Issued;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/ankit/library_management/Sucessfully_Issued;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 117
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/ankit/library_management/Sucessfully_Issued;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 111
    iget-object v0, p0, Lcom/ankit/library_management/Sucessfully_Issued;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 112
    :cond_0
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .line 121
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 122
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Sucessfully_Issued;->startActivity(Landroid/content/Intent;)V

    .line 123
    invoke-virtual {p0}, Lcom/ankit/library_management/Sucessfully_Issued;->finish()V

    .line 124
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 34
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    const v0, 0x7f0c002e

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Sucessfully_Issued;->setContentView(I)V

    .line 37
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Sucessfully_Issued;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 38
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Sucessfully_Issued;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 39
    invoke-virtual {p0}, Lcom/ankit/library_management/Sucessfully_Issued;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 41
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/Sucessfully_Issued;->pDialog:Landroid/app/ProgressDialog;

    .line 42
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 44
    invoke-virtual {p0}, Lcom/ankit/library_management/Sucessfully_Issued;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 45
    .local v1, "in":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 47
    .local v3, "b":Landroid/os/Bundle;
    if-eqz v3, :cond_0

    .line 48
    const-string v4, "code"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iput-object v4, p0, Lcom/ankit/library_management/Sucessfully_Issued;->Qr_Result:Ljava/lang/String;

    .line 49
    invoke-static {p0, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 51
    :cond_0
    iget-object v2, p0, Lcom/ankit/library_management/Sucessfully_Issued;->Qr_Result:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/ankit/library_management/Sucessfully_Issued;->IssueBook(Ljava/lang/String;)V

    .line 52
    return-void
.end method
