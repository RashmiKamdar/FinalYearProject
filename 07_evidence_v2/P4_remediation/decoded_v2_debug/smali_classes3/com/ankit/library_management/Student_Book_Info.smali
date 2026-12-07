.class public Lcom/ankit/library_management/Student_Book_Info;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Student_Book_Info.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field Author:Landroid/widget/TextView;

.field Book_Name:Landroid/widget/TextView;

.field Book_Now:Landroid/widget/Button;

.field Category:Landroid/widget/TextView;

.field Course:Ljava/lang/String;

.field Email:Ljava/lang/String;

.field Fullname:Ljava/lang/String;

.field Name:Ljava/lang/String;

.field Number:Landroid/widget/TextView;

.field Publication:Landroid/widget/TextView;

.field Sem:Ljava/lang/String;

.field Surname:Ljava/lang/String;

.field Urn:Ljava/lang/String;

.field Year:Ljava/lang/String;

.field author:Ljava/lang/String;

.field book_name:Ljava/lang/String;

.field category:Ljava/lang/String;

.field code:Ljava/lang/String;

.field date:Ljava/lang/String;

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field max:I

.field min:I

.field num:I

.field private pDialog:Landroid/app/ProgressDialog;

.field publication:Ljava/lang/String;

.field quanity:Ljava/lang/String;

.field random:I

.field time:Ljava/lang/String;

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

    .line 40
    const-class v0, Lcom/ankit/library_management/Student_Book_Info;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/Student_Book_Info;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 31
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput v0, p0, Lcom/ankit/library_management/Student_Book_Info;->min:I

    const v1, 0x3b9ac9ff

    iput v1, p0, Lcom/ankit/library_management/Student_Book_Info;->max:I

    iput v0, p0, Lcom/ankit/library_management/Student_Book_Info;->random:I

    iput v0, p0, Lcom/ankit/library_management/Student_Book_Info;->num:I

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/ankit/library_management/Student_Book_Info;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ankit/library_management/Student_Book_Info;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/Student_Book_Info;

    .line 31
    invoke-direct {p0}, Lcom/ankit/library_management/Student_Book_Info;->hideDialog()V

    return-void
.end method

.method private hideDialog()V
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 252
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 246
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 247
    :cond_0
    return-void
.end method


# virtual methods
.method public BookNow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 22
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "urn"    # Ljava/lang/String;
    .param p3, "email"    # Ljava/lang/String;
    .param p4, "course"    # Ljava/lang/String;
    .param p5, "year"    # Ljava/lang/String;
    .param p6, "sem"    # Ljava/lang/String;
    .param p7, "bookname"    # Ljava/lang/String;
    .param p8, "Author"    # Ljava/lang/String;
    .param p9, "publication"    # Ljava/lang/String;
    .param p10, "category"    # Ljava/lang/String;
    .param p11, "quantity"    # Ljava/lang/String;
    .param p12, "cod"    # Ljava/lang/String;

    move-object/from16 v2, p0

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    move-object/from16 v13, p8

    move-object/from16 v14, p9

    move-object/from16 v15, p10

    move-object/from16 v16, p11

    move-object/from16 v17, p12

    .line 180
    const-string v5, "req_register"

    .line 182
    .local v5, "tag_string_req":Ljava/lang/String;
    new-instance v18, Lcom/ankit/library_management/Student_Book_Info$7;

    move-object/from16 v0, v18

    sget-object v3, Lcom/ankit/library_management/helper/Functions;->Initiate_BOOK_URL:Ljava/lang/String;

    new-instance v4, Lcom/ankit/library_management/Student_Book_Info$5;

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v5, v19

    .end local v5    # "tag_string_req":Ljava/lang/String;
    .local v20, "tag_string_req":Ljava/lang/String;
    invoke-direct {v5, v2}, Lcom/ankit/library_management/Student_Book_Info$5;-><init>(Lcom/ankit/library_management/Student_Book_Info;)V

    new-instance v5, Lcom/ankit/library_management/Student_Book_Info$6;

    move-object/from16 v19, v5

    move-object/from16 v21, v20

    .end local v20    # "tag_string_req":Ljava/lang/String;
    .local v21, "tag_string_req":Ljava/lang/String;
    move-object/from16 v20, v0

    move-object/from16 v0, v19

    invoke-direct {v0, v2}, Lcom/ankit/library_management/Student_Book_Info$6;-><init>(Lcom/ankit/library_management/Student_Book_Info;)V

    const/4 v0, 0x1

    move v2, v0

    move-object/from16 v0, v20

    invoke-direct/range {v0 .. v17}, Lcom/ankit/library_management/Student_Book_Info$7;-><init>(Lcom/ankit/library_management/Student_Book_Info;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v18

    .line 241
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    move-object/from16 v2, v21

    .end local v21    # "tag_string_req":Ljava/lang/String;
    .local v2, "tag_string_req":Ljava/lang/String;
    invoke-virtual {v1, v0, v2}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 242
    return-void
.end method

.method public VerifyUser(Ljava/lang/String;)V
    .locals 10
    .param p1, "email"    # Ljava/lang/String;

    .line 119
    const-string v0, "req_register"

    .line 121
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Initiating your booking..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 122
    invoke-direct {p0}, Lcom/ankit/library_management/Student_Book_Info;->showDialog()V

    .line 124
    new-instance v1, Lcom/ankit/library_management/Student_Book_Info$4;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->VERIFY_USER_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/Student_Book_Info$2;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/Student_Book_Info$2;-><init>(Lcom/ankit/library_management/Student_Book_Info;)V

    new-instance v8, Lcom/ankit/library_management/Student_Book_Info$3;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/Student_Book_Info$3;-><init>(Lcom/ankit/library_management/Student_Book_Info;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/ankit/library_management/Student_Book_Info$4;-><init>(Lcom/ankit/library_management/Student_Book_Info;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 175
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 176
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 44
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    const v0, 0x7f0c002a

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Student_Book_Info;->setContentView(I)V

    .line 47
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 48
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/Student_Book_Info;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 49
    invoke-virtual {p0}, Lcom/ankit/library_management/Student_Book_Info;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 51
    const v1, 0x7f09002e

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Name:Landroid/widget/TextView;

    .line 52
    const v1, 0x7f090025

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->Author:Landroid/widget/TextView;

    .line 53
    const v1, 0x7f0900b9

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->Publication:Landroid/widget/TextView;

    .line 54
    const v1, 0x7f09003b

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->Category:Landroid/widget/TextView;

    .line 55
    const v1, 0x7f090028

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->Number:Landroid/widget/TextView;

    .line 56
    const v1, 0x7f09002f

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/Student_Book_Info;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Now:Landroid/widget/Button;

    .line 58
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/Student_Book_Info;->pDialog:Landroid/app/ProgressDialog;

    .line 59
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 61
    invoke-virtual {p0}, Lcom/ankit/library_management/Student_Book_Info;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 62
    .local v1, "in":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    .line 64
    .local v4, "b":Landroid/os/Bundle;
    if-eqz v4, :cond_0

    .line 66
    const-string v5, "book_name"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->book_name:Ljava/lang/String;

    .line 67
    const-string v5, "author"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->author:Ljava/lang/String;

    .line 68
    const-string v5, "publication"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->publication:Ljava/lang/String;

    .line 69
    const-string v5, "category"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->category:Ljava/lang/String;

    .line 70
    const-string v5, "quantity"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->quanity:Ljava/lang/String;

    .line 74
    :cond_0
    new-instance v5, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/Student_Book_Info;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 75
    invoke-virtual {v5}, Lcom/ankit/library_management/helper/DatabaseHandler;->getUserDetails()Ljava/util/HashMap;

    move-result-object v5

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    .line 78
    const-string v6, "name"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Name:Ljava/lang/String;

    .line 79
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    const-string v6, "surname"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Surname:Ljava/lang/String;

    .line 80
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    const-string v6, "email"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Email:Ljava/lang/String;

    .line 81
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    const-string v6, "urn_no"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Urn:Ljava/lang/String;

    .line 82
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    const-string v6, "course"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Course:Ljava/lang/String;

    .line 83
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    const-string v6, "year"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Year:Ljava/lang/String;

    .line 84
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->user:Ljava/util/HashMap;

    const-string v6, "semester"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Sem:Ljava/lang/String;

    .line 86
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/ankit/library_management/Student_Book_Info;->Name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/ankit/library_management/Student_Book_Info;->Surname:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->Fullname:Ljava/lang/String;

    .line 88
    new-instance v5, Ljava/security/SecureRandom;

    invoke-direct {v5}, Ljava/security/SecureRandom;-><init>()V

    iget v6, p0, Lcom/ankit/library_management/Student_Book_Info;->max:I

    iget v7, p0, Lcom/ankit/library_management/Student_Book_Info;->min:I

    sub-int/2addr v6, v7

    sub-int/2addr v6, v2

    invoke-virtual {v5, v6}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v5

    iget v6, p0, Lcom/ankit/library_management/Student_Book_Info;->min:I

    add-int/2addr v5, v6

    iput v5, p0, Lcom/ankit/library_management/Student_Book_Info;->random:I

    .line 90
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->code:Ljava/lang/String;

    .line 92
    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->quanity:Ljava/lang/String;

    iget v6, p0, Lcom/ankit/library_management/Student_Book_Info;->num:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 93
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Now:Landroid/widget/Button;

    const-string v5, "Out Of Stock"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Name:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->book_name:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Author:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->author:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Publication:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->publication:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Category:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->category:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Number:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->quanity:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Now:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 102
    :cond_1
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Name:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->book_name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info;->Author:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->author:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info;->Publication:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->publication:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info;->Category:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->category:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info;->Number:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ankit/library_management/Student_Book_Info;->quanity:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v3, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Now:Landroid/widget/Button;

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 109
    :goto_0
    iget-object v2, p0, Lcom/ankit/library_management/Student_Book_Info;->Book_Now:Landroid/widget/Button;

    new-instance v3, Lcom/ankit/library_management/Student_Book_Info$1;

    invoke-direct {v3, p0}, Lcom/ankit/library_management/Student_Book_Info$1;-><init>(Lcom/ankit/library_management/Student_Book_Info;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    return-void
.end method
