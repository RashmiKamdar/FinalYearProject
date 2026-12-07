.class public Lcom/ankit/library_management/fragment/UnblockStudentFragment;
.super Landroidx/fragment/app/Fragment;
.source "UnblockStudentFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private Course:Landroid/widget/Spinner;

.field private DetailsListView:Landroid/widget/ListView;

.field private Fullname:Ljava/lang/String;

.field private JsonList:Ljava/util/ArrayList;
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

.field private Result_Lable:Landroid/widget/TextView;

.field private Search:Landroid/widget/Button;

.field private Sem:Landroid/widget/Spinner;

.field private Year:Landroid/widget/Spinner;

.field private course:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private first:Ljava/lang/String;

.field private full:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;

.field private progressBar:Landroid/widget/ProgressBar;

.field private sem:Ljava/lang/String;

.field private status:Ljava/lang/String;

.field private surname:Ljava/lang/String;

.field private urn:Ljava/lang/String;

.field private yr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 52
    const-string v0, "1"

    iput-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->status:Ljava/lang/String;

    .line 57
    return-void
.end method

.method private Conformation()V
    .locals 3

    .line 333
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 335
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    const-string v1, "Block User"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->full:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nEmail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->email:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 337
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 340
    new-instance v1, Lcom/ankit/library_management/fragment/UnblockStudentFragment$11;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$11;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    const-string v2, "Unblock"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 347
    new-instance v1, Lcom/ankit/library_management/fragment/UnblockStudentFragment$12;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$12;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 354
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 356
    .local v1, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    new-instance v2, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;

    invoke-direct {v2, p0, v1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$13;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 371
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 372
    return-void
.end method

.method private UnblockUser(Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    .param p1, "email"    # Ljava/lang/String;
    .param p2, "status"    # Ljava/lang/String;

    .line 281
    const-string v0, "req_register"

    .line 283
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Please wait ..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 284
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->showDialog()V

    .line 286
    new-instance v1, Lcom/ankit/library_management/fragment/UnblockStudentFragment$10;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->UNBLOCK_STUDNETS_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$8;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    new-instance v8, Lcom/ankit/library_management/fragment/UnblockStudentFragment$9;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$9;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    move-object v10, p2

    invoke-direct/range {v3 .. v10}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$10;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 330
    return-void
.end method

.method private ViewStudent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    .param p1, "course"    # Ljava/lang/String;
    .param p2, "yr"    # Ljava/lang/String;
    .param p3, "sem"    # Ljava/lang/String;

    .line 190
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 191
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Result_Lable:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 192
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 193
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v1, "Please wait..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 194
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->showDialog()V

    .line 195
    new-instance v0, Lcom/ankit/library_management/fragment/UnblockStudentFragment$7;

    sget-object v5, Lcom/ankit/library_management/helper/Functions;->VIEW_UNBLOCK_STUDNETS_URL:Ljava/lang/String;

    new-instance v6, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$5;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    new-instance v7, Lcom/ankit/library_management/fragment/UnblockStudentFragment$6;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$6;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    const/4 v4, 0x1

    move-object v2, v0

    move-object v3, p0

    move-object v8, p1

    move-object v9, p2

    move-object v10, p3

    invoke-direct/range {v2 .. v10}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$7;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;)V

    .line 278
    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->course:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->course:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->yr:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->urn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->urn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->yr:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->email:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1102(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->email:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Fullname:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Result_Lable:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/ListView;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->DetailsListView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->first:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1502(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->first:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1602(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->full:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Conformation()V

    return-void
.end method

.method static synthetic access$1800(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->status:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->UnblockUser(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->sem:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->sem:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->JsonList:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$400(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$500(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->ViewStudent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->hideDialog()V

    return-void
.end method

.method static synthetic access$700()Ljava/lang/String;
    .locals 1

    .line 43
    sget-object v0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->name:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->surname:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$902(Lcom/ankit/library_management/fragment/UnblockStudentFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/UnblockStudentFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->surname:Ljava/lang/String;

    return-object p1
.end method

.method private hideDialog()V
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 381
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 382
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 375
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 376
    iget-object v0, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 377
    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 61
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 62
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 10
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 66
    const v0, 0x7f0c004b

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 68
    .local v0, "view":Landroid/view/View;
    const v2, 0x7f090092

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->DetailsListView:Landroid/widget/ListView;

    .line 69
    const v2, 0x7f0900b8

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->progressBar:Landroid/widget/ProgressBar;

    .line 70
    const v2, 0x7f0900cb

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Search:Landroid/widget/Button;

    .line 71
    const v2, 0x7f0900bd

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Result_Lable:Landroid/widget/TextView;

    .line 72
    const v2, 0x7f09004a

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Course:Landroid/widget/Spinner;

    .line 73
    const v2, 0x7f090120

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Year:Landroid/widget/Spinner;

    .line 74
    const v2, 0x7f0900d8

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Sem:Landroid/widget/Spinner;

    .line 76
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->JsonList:Ljava/util/ArrayList;

    .line 79
    new-instance v2, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->pDialog:Landroid/app/ProgressDialog;

    .line 80
    invoke-virtual {v2, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 82
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 83
    .local v2, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 85
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Course:Landroid/widget/Spinner;

    new-instance v4, Lcom/ankit/library_management/fragment/UnblockStudentFragment$1;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$1;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 97
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Year:Landroid/widget/Spinner;

    new-instance v4, Lcom/ankit/library_management/fragment/UnblockStudentFragment$2;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$2;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 109
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Sem:Landroid/widget/Spinner;

    new-instance v4, Lcom/ankit/library_management/fragment/UnblockStudentFragment$3;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$3;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 121
    iget-object v3, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Search:Landroid/widget/Button;

    new-instance v4, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment$4;-><init>(Lcom/ankit/library_management/fragment/UnblockStudentFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 143
    .local v3, "Cour":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v4, "Select Course"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    const-string v4, "B.Tech CTIS"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    const-string v4, "B.Tech MACT"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    const-string v4, "B.Tech ITDS"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    const-string v4, "B.C.A CTIS"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    const-string v4, "B.C.A MACT"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    const-string v4, "B.C.A ITDS"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 152
    .local v4, "year":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v5, "Select Year"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    const-string v5, "1st Year"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    const-string v5, "2nd Year"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    const-string v5, "3rd Year"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    const-string v5, "4th Year"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 159
    .local v5, "seme":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v6, "Select Semester"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    const-string v6, "I"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    const-string v6, "II"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    const-string v6, "III"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    const-string v6, "IV"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    const-string v6, "V"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    const-string v6, "VI"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    const-string v6, "VII"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    const-string v6, "VIII"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v6, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Course:Landroid/widget/Spinner;

    invoke-virtual {v6, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 170
    iget-object v6, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Year:Landroid/widget/Spinner;

    invoke-virtual {v6, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 171
    iget-object v6, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Sem:Landroid/widget/Spinner;

    invoke-virtual {v6, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 174
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    const v7, 0x1090008

    invoke-direct {v1, v6, v7, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 175
    .local v1, "LectureAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    new-instance v6, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v8

    invoke-direct {v6, v8, v7, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 176
    .local v6, "BatchAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    new-instance v8, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    invoke-direct {v8, v9, v7, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    move-object v7, v8

    .line 179
    .local v7, "SemAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    const v8, 0x1090009

    invoke-virtual {v1, v8}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 180
    invoke-virtual {v6, v8}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 181
    invoke-virtual {v7, v8}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 184
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Course:Landroid/widget/Spinner;

    invoke-virtual {v8, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 185
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Year:Landroid/widget/Spinner;

    invoke-virtual {v8, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 186
    iget-object v8, p0, Lcom/ankit/library_management/fragment/UnblockStudentFragment;->Sem:Landroid/widget/Spinner;

    invoke-virtual {v8, v7}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 187
    return-object v0
.end method
