.class public Lcom/ankit/library_management/AddBooks;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AddBooks.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private Author:Lcom/google/android/material/textfield/TextInputEditText;

.field private Category:Landroid/widget/Spinner;

.field private Name:Lcom/google/android/material/textfield/TextInputEditText;

.field private Publication:Lcom/google/android/material/textfield/TextInputEditText;

.field private Quantity:Landroid/widget/Spinner;

.field private Submit:Landroid/widget/Button;

.field private cate:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;

.field private quant:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/ankit/library_management/AddBooks;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/AddBooks;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private AddBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 14
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "author"    # Ljava/lang/String;
    .param p3, "publication"    # Ljava/lang/String;
    .param p4, "cate"    # Ljava/lang/String;
    .param p5, "quant"    # Ljava/lang/String;

    .line 165
    move-object v11, p0

    const-string v12, "req_register"

    .line 166
    .local v12, "tag_string_req":Ljava/lang/String;
    iget-object v0, v11, Lcom/ankit/library_management/AddBooks;->pDialog:Landroid/app/ProgressDialog;

    const-string v1, "Uploading Book..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 167
    invoke-direct {p0}, Lcom/ankit/library_management/AddBooks;->showDialog()V

    .line 169
    new-instance v13, Lcom/ankit/library_management/AddBooks$6;

    sget-object v3, Lcom/ankit/library_management/helper/Functions;->Add_BOOK_URL:Ljava/lang/String;

    new-instance v4, Lcom/ankit/library_management/AddBooks$4;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/AddBooks$4;-><init>(Lcom/ankit/library_management/AddBooks;)V

    new-instance v5, Lcom/ankit/library_management/AddBooks$5;

    invoke-direct {v5, p0}, Lcom/ankit/library_management/AddBooks$5;-><init>(Lcom/ankit/library_management/AddBooks;)V

    const/4 v2, 0x1

    move-object v0, v13

    move-object v1, p0

    move-object v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/ankit/library_management/AddBooks$6;-><init>(Lcom/ankit/library_management/AddBooks;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0, v12}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 224
    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/AddBooks;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->cate:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Lcom/ankit/library_management/AddBooks;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;
    .param p1, "x1"    # Ljava/lang/String;

    .line 36
    iput-object p1, p0, Lcom/ankit/library_management/AddBooks;->cate:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/ankit/library_management/AddBooks;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->quant:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Lcom/ankit/library_management/AddBooks;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;
    .param p1, "x1"    # Ljava/lang/String;

    .line 36
    iput-object p1, p0, Lcom/ankit/library_management/AddBooks;->quant:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->Name:Lcom/google/android/material/textfield/TextInputEditText;

    return-object v0
.end method

.method static synthetic access$300(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->Author:Lcom/google/android/material/textfield/TextInputEditText;

    return-object v0
.end method

.method static synthetic access$400(Lcom/ankit/library_management/AddBooks;)Lcom/google/android/material/textfield/TextInputEditText;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->Publication:Lcom/google/android/material/textfield/TextInputEditText;

    return-object v0
.end method

.method static synthetic access$500(Lcom/ankit/library_management/AddBooks;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;
    .param p4, "x4"    # Ljava/lang/String;
    .param p5, "x5"    # Ljava/lang/String;

    .line 36
    invoke-direct/range {p0 .. p5}, Lcom/ankit/library_management/AddBooks;->AddBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 36
    sget-object v0, Lcom/ankit/library_management/AddBooks;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lcom/ankit/library_management/AddBooks;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    invoke-direct {p0}, Lcom/ankit/library_management/AddBooks;->hideDialog()V

    return-void
.end method

.method static synthetic access$800(Lcom/ankit/library_management/AddBooks;)Landroid/widget/Spinner;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->Category:Landroid/widget/Spinner;

    return-object v0
.end method

.method static synthetic access$900(Lcom/ankit/library_management/AddBooks;)Landroid/widget/Spinner;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/AddBooks;

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->Quantity:Landroid/widget/Spinner;

    return-object v0
.end method

.method private hideDialog()V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 234
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 228
    iget-object v0, p0, Lcom/ankit/library_management/AddBooks;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 229
    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 46
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    const v0, 0x7f0c001c

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/AddBooks;->setContentView(I)V

    .line 49
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 50
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/AddBooks;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 51
    invoke-virtual {p0}, Lcom/ankit/library_management/AddBooks;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 53
    const v1, 0x7f0900f0

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->Submit:Landroid/widget/Button;

    .line 54
    const v1, 0x7f09003a

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->Category:Landroid/widget/Spinner;

    .line 55
    const v1, 0x7f0900bb

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->Quantity:Landroid/widget/Spinner;

    .line 56
    const v1, 0x7f090080

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/textfield/TextInputEditText;

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->Name:Lcom/google/android/material/textfield/TextInputEditText;

    .line 57
    const v1, 0x7f09007f

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/textfield/TextInputEditText;

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->Author:Lcom/google/android/material/textfield/TextInputEditText;

    .line 58
    const v1, 0x7f090082

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/AddBooks;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/textfield/TextInputEditText;

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->Publication:Lcom/google/android/material/textfield/TextInputEditText;

    .line 60
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/AddBooks;->pDialog:Landroid/app/ProgressDialog;

    .line 61
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 64
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks;->Category:Landroid/widget/Spinner;

    new-instance v3, Lcom/ankit/library_management/AddBooks$1;

    invoke-direct {v3, p0}, Lcom/ankit/library_management/AddBooks$1;-><init>(Lcom/ankit/library_management/AddBooks;)V

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 76
    iget-object v1, p0, Lcom/ankit/library_management/AddBooks;->Quantity:Landroid/widget/Spinner;

    new-instance v3, Lcom/ankit/library_management/AddBooks$2;

    invoke-direct {v3, p0}, Lcom/ankit/library_management/AddBooks$2;-><init>(Lcom/ankit/library_management/AddBooks;)V

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 88
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 89
    .local v1, "category":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v3, "Select Category"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    const-string v3, "Storage"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 91
    const-string v3, "Architecture"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    const-string v3, "Cloud Computing"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    const-string v3, "Data Science"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    const-string v3, "Machine Learning"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    const-string v3, "Artificial Intelligence"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    const-string v3, "Soft Skills"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    const-string v3, "Novels"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 100
    .local v3, "quantity":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v4, "Select Quantity"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    const-string v4, "1"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    const-string v4, "2"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    const-string v4, "3"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    const-string v4, "4"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    const-string v4, "5"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    const-string v4, "6"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    const-string v4, "7"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    const-string v4, "8"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    const-string v4, "9"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    const-string v4, "10"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    const-string v4, "11"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    const-string v4, "12"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    const-string v4, "13"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    const-string v4, "14"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    const-string v4, "15"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    const-string v4, "16"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    const-string v4, "17"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    const-string v4, "18"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    const-string v4, "19"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    const-string v4, "20"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object v4, p0, Lcom/ankit/library_management/AddBooks;->Category:Landroid/widget/Spinner;

    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 123
    iget-object v4, p0, Lcom/ankit/library_management/AddBooks;->Quantity:Landroid/widget/Spinner;

    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 125
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v4, 0x1090008

    invoke-direct {v2, p0, v4, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 126
    .local v2, "CategoryAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    new-instance v5, Landroid/widget/ArrayAdapter;

    invoke-direct {v5, p0, v4, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    move-object v4, v5

    .line 128
    .local v4, "QuantityAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    const v5, 0x1090009

    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 129
    invoke-virtual {v4, v5}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 131
    iget-object v5, p0, Lcom/ankit/library_management/AddBooks;->Category:Landroid/widget/Spinner;

    invoke-virtual {v5, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 132
    iget-object v5, p0, Lcom/ankit/library_management/AddBooks;->Quantity:Landroid/widget/Spinner;

    invoke-virtual {v5, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 134
    iget-object v5, p0, Lcom/ankit/library_management/AddBooks;->Submit:Landroid/widget/Button;

    new-instance v6, Lcom/ankit/library_management/AddBooks$3;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/AddBooks$3;-><init>(Lcom/ankit/library_management/AddBooks;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    return-void
.end method
