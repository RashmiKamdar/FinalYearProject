.class public Lcom/ankit/library_management/StudentAccount;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "StudentAccount.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/StudentAccount$ViewDialogNet;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field public Batch:Ljava/lang/String;

.field public Course:Ljava/lang/String;

.field public Email:Ljava/lang/String;

.field public Fullname:Ljava/lang/String;

.field public Name:Ljava/lang/String;

.field public Phone:Ljava/lang/String;

.field public Sem:Ljava/lang/String;

.field public Surname:Ljava/lang/String;

.field public Urn:Ljava/lang/String;

.field public Year:Ljava/lang/String;

.field private btnChangePass:Landroid/widget/Button;

.field private btnLogout:Landroid/widget/Button;

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field private pDialog:Landroid/app/ProgressDialog;

.field private session:Lcom/ankit/library_management/helper/SessionManager;

.field txtCourse:Landroid/widget/TextView;

.field txtEmail:Landroid/widget/TextView;

.field txtMobile:Landroid/widget/TextView;

.field txtName:Landroid/widget/TextView;

.field txtSem:Landroid/widget/TextView;

.field txtUrn:Landroid/widget/TextView;

.field txtYear:Landroid/widget/TextView;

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

    .line 44
    const-class v0, Lcom/ankit/library_management/StudentAccount;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/StudentAccount;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/StudentAccount;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentAccount;

    .line 42
    invoke-direct {p0}, Lcom/ankit/library_management/StudentAccount;->logout_Conformation()V

    return-void
.end method

.method static synthetic access$100(Lcom/ankit/library_management/StudentAccount;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/StudentAccount;

    .line 42
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$200(Lcom/ankit/library_management/StudentAccount;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentAccount;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;

    .line 42
    invoke-direct {p0, p1, p2, p3}, Lcom/ankit/library_management/StudentAccount;->changePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lcom/ankit/library_management/StudentAccount;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/ankit/library_management/StudentAccount;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentAccount;

    .line 42
    invoke-direct {p0}, Lcom/ankit/library_management/StudentAccount;->hideDialog()V

    return-void
.end method

.method static synthetic access$500(Lcom/ankit/library_management/StudentAccount;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentAccount;

    .line 42
    invoke-direct {p0}, Lcom/ankit/library_management/StudentAccount;->logoutUser()V

    return-void
.end method

.method private changePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .param p1, "email"    # Ljava/lang/String;
    .param p2, "old_pass"    # Ljava/lang/String;
    .param p3, "new_pass"    # Ljava/lang/String;

    .line 229
    const-string v0, "req_reset_pass"

    .line 231
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Please wait..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 232
    invoke-direct {p0}, Lcom/ankit/library_management/StudentAccount;->showDialog()V

    .line 234
    new-instance v1, Lcom/ankit/library_management/StudentAccount$5;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->RESET_PASS_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/StudentAccount$3;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/StudentAccount$3;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    new-instance v8, Lcom/ankit/library_management/StudentAccount$4;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/StudentAccount$4;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    move-object v10, p2

    move-object v11, p3

    invoke-direct/range {v3 .. v11}, Lcom/ankit/library_management/StudentAccount$5;-><init>(Lcom/ankit/library_management/StudentAccount;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    new-instance v2, Lcom/android/volley/DefaultRetryPolicy;

    const/16 v3, 0x30d4

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/android/volley/DefaultRetryPolicy;-><init>(IIF)V

    invoke-virtual {v1, v2}, Lcom/android/volley/toolbox/StringRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)V

    .line 293
    new-instance v2, Lcom/android/volley/DefaultRetryPolicy;

    invoke-direct {v2, v4, v4, v5}, Lcom/android/volley/DefaultRetryPolicy;-><init>(IIF)V

    invoke-virtual {v1, v2}, Lcom/android/volley/toolbox/StringRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)V

    .line 294
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 295
    return-void
.end method

.method private hideDialog()V
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 358
    :cond_0
    return-void
.end method

.method private init()V
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->btnLogout:Landroid/widget/Button;

    new-instance v1, Lcom/ankit/library_management/StudentAccount$1;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentAccount$1;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->btnChangePass:Landroid/widget/Button;

    new-instance v1, Lcom/ankit/library_management/StudentAccount$2;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentAccount$2;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 225
    return-void
.end method

.method private logoutUser()V
    .locals 3

    .line 298
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {v0}, Lcom/ankit/library_management/helper/DatabaseHandler;->resetTables()V

    .line 299
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->session:Lcom/ankit/library_management/helper/SessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/helper/SessionManager;->setLogin(Z)V

    .line 301
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/ankit/library_management/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 302
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentAccount;->startActivity(Landroid/content/Intent;)V

    .line 303
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentAccount;->finish()V

    .line 304
    return-void
.end method

.method private logout_Conformation()V
    .locals 3

    .line 307
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 309
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    const-string v1, "Logout"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 310
    const-string v2, "Do you want to logout?"

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 311
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 314
    new-instance v2, Lcom/ankit/library_management/StudentAccount$6;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/StudentAccount$6;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 321
    new-instance v1, Lcom/ankit/library_management/StudentAccount$7;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentAccount$7;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 328
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 330
    .local v1, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    new-instance v2, Lcom/ankit/library_management/StudentAccount$8;

    invoke-direct {v2, p0, v1}, Lcom/ankit/library_management/StudentAccount$8;-><init>(Lcom/ankit/library_management/StudentAccount;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 346
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 347
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 352
    iget-object v0, p0, Lcom/ankit/library_management/StudentAccount;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 353
    :cond_0
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .line 362
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 363
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentAccount;->startActivity(Landroid/content/Intent;)V

    .line 364
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentAccount;->finish()V

    .line 365
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 55
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    const v0, 0x7f0c0029

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentAccount;->setContentView(I)V

    .line 58
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 59
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentAccount;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 61
    const v1, 0x7f090005

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtName:Landroid/widget/TextView;

    .line 62
    const v1, 0x7f09005c

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtEmail:Landroid/widget/TextView;

    .line 63
    const v1, 0x7f090116

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtUrn:Landroid/widget/TextView;

    .line 64
    const v1, 0x7f09004a

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtCourse:Landroid/widget/TextView;

    .line 65
    const v1, 0x7f090120

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtYear:Landroid/widget/TextView;

    .line 66
    const v1, 0x7f0900d8

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtSem:Landroid/widget/TextView;

    .line 67
    const v1, 0x7f090040

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->btnChangePass:Landroid/widget/Button;

    .line 68
    const v1, 0x7f090094

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->btnLogout:Landroid/widget/Button;

    .line 69
    const v1, 0x7f09009c

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentAccount;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtMobile:Landroid/widget/TextView;

    .line 72
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->pDialog:Landroid/app/ProgressDialog;

    .line 73
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 75
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 76
    new-instance v1, Lcom/ankit/library_management/StudentAccount$ViewDialogNet;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentAccount$ViewDialogNet;-><init>(Lcom/ankit/library_management/StudentAccount;)V

    .line 77
    .local v1, "alert":Lcom/ankit/library_management/StudentAccount$ViewDialogNet;
    const-string v2, "Please, enable internet connection before using this app !!"

    invoke-virtual {v1, p0, v2}, Lcom/ankit/library_management/StudentAccount$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 80
    .end local v1    # "alert":Lcom/ankit/library_management/StudentAccount$ViewDialogNet;
    :cond_0
    new-instance v1, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 81
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/DatabaseHandler;->getUserDetails()Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    .line 84
    new-instance v1, Lcom/ankit/library_management/helper/SessionManager;

    invoke-virtual {p0}, Lcom/ankit/library_management/StudentAccount;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/SessionManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->session:Lcom/ankit/library_management/helper/SessionManager;

    .line 86
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/SessionManager;->isLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    .line 87
    invoke-direct {p0}, Lcom/ankit/library_management/StudentAccount;->logoutUser()V

    .line 91
    :cond_1
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "name"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Name:Ljava/lang/String;

    .line 92
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "surname"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Surname:Ljava/lang/String;

    .line 93
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "email"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Email:Ljava/lang/String;

    .line 94
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "urn_no"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Urn:Ljava/lang/String;

    .line 95
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "course"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Course:Ljava/lang/String;

    .line 96
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "year"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Year:Ljava/lang/String;

    .line 97
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "semester"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Sem:Ljava/lang/String;

    .line 98
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->user:Ljava/util/HashMap;

    const-string v2, "phone"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Phone:Ljava/lang/String;

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Surname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/StudentAccount;->Fullname:Ljava/lang/String;

    .line 102
    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->txtName:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtEmail:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Email:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtUrn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Urn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtCourse:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Course:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtYear:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Year:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtSem:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Sem:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    iget-object v1, p0, Lcom/ankit/library_management/StudentAccount;->txtMobile:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ankit/library_management/StudentAccount;->Phone:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-direct {p0}, Lcom/ankit/library_management/StudentAccount;->init()V

    .line 111
    return-void
.end method
