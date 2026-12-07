.class public Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
.super Landroidx/fragment/app/Fragment;
.source "StudentViewIssuedFragment.java"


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

.field private category:Ljava/lang/String;

.field private code:Ljava/lang/String;

.field private course:Ljava/lang/String;

.field private date:Ljava/lang/String;

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field max:I

.field min:I

.field private name:Ljava/lang/String;

.field private pDialog:Landroid/app/ProgressDialog;

.field private phone:Ljava/lang/String;

.field private progressBar:Landroid/widget/ProgressBar;

.field private publication:Ljava/lang/String;

.field random:I

.field private sem:Ljava/lang/String;

.field private session:Lcom/ankit/library_management/helper/SessionManager;

.field private urn_no:Ljava/lang/String;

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

.field private year:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/ankit/library_management/fragment/StudentViewReturnedFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 58
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 53
    const/4 v0, 0x0

    iput v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->min:I

    const v1, 0x3b9ac9ff

    iput v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->max:I

    iput v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->random:I

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->user:Ljava/util/HashMap;

    .line 60
    return-void
.end method

.method private Conformation()V
    .locals 3

    .line 282
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 284
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    const-string v1, "Return Book"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Book Name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->book:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nAuthor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->author:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 286
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 289
    new-instance v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$7;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$7;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    const-string v2, "Return"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 296
    new-instance v1, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$8;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$8;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 303
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 305
    .local v1, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    new-instance v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;

    invoke-direct {v2, p0, v1}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$9;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 321
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 322
    return-void
.end method

.method private ReturnBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 23
    .param p1, "Name"    # Ljava/lang/String;
    .param p2, "Urn"    # Ljava/lang/String;
    .param p3, "Email"    # Ljava/lang/String;
    .param p4, "Course"    # Ljava/lang/String;
    .param p5, "Year"    # Ljava/lang/String;
    .param p6, "Semester"    # Ljava/lang/String;
    .param p7, "Phone"    # Ljava/lang/String;
    .param p8, "Book"    # Ljava/lang/String;
    .param p9, "Author"    # Ljava/lang/String;
    .param p10, "Publication"    # Ljava/lang/String;
    .param p11, "Category"    # Ljava/lang/String;
    .param p12, "Code"    # Ljava/lang/String;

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

    .line 219
    const-string v5, "req_register"

    .line 221
    .local v5, "tag_string_req":Ljava/lang/String;
    iget-object v0, v2, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v3, "Initiating return please wait ..."

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 222
    invoke-direct/range {p0 .. p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->showDialog()V

    .line 224
    new-instance v18, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;

    move-object/from16 v0, v18

    sget-object v3, Lcom/ankit/library_management/helper/Functions;->STUDNET_RETURN_BOOK_URL:Ljava/lang/String;

    new-instance v4, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$4;

    move-object/from16 v19, v4

    move-object/from16 v20, v0

    move-object/from16 v21, v5

    move-object/from16 v5, v19

    move-object/from16 v0, p2

    move-object/from16 v19, v1

    move-object/from16 v1, p3

    .end local v5    # "tag_string_req":Ljava/lang/String;
    .local v21, "tag_string_req":Ljava/lang/String;
    invoke-direct {v5, v2, v1, v0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$4;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$5;

    move-object/from16 v22, v21

    move-object/from16 v21, v5

    .end local v21    # "tag_string_req":Ljava/lang/String;
    .local v22, "tag_string_req":Ljava/lang/String;
    move-object/from16 v0, v21

    invoke-direct {v0, v2}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$5;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    const/4 v0, 0x1

    move v2, v0

    move-object/from16 v1, v19

    move-object/from16 v0, v20

    invoke-direct/range {v0 .. v17}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$6;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v18

    .line 279
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    move-object/from16 v2, v22

    .end local v22    # "tag_string_req":Ljava/lang/String;
    .local v2, "tag_string_req":Ljava/lang/String;
    invoke-virtual {v1, v0, v2}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 280
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 43
    sget-object v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->hideDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->author:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->author:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->publication:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1102(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->publication:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->category:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->category:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->date:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1302(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->date:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$1502(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->urn_no:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Conformation()V

    return-void
.end method

.method static synthetic access$1700(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->code:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;
    .param p4, "x4"    # Ljava/lang/String;
    .param p5, "x5"    # Ljava/lang/String;
    .param p6, "x6"    # Ljava/lang/String;
    .param p7, "x7"    # Ljava/lang/String;
    .param p8, "x8"    # Ljava/lang/String;
    .param p9, "x9"    # Ljava/lang/String;
    .param p10, "x10"    # Ljava/lang/String;
    .param p11, "x11"    # Ljava/lang/String;
    .param p12, "x12"    # Ljava/lang/String;

    .line 43
    invoke-direct/range {p0 .. p12}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->ReturnBook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->name:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Urn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Urn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Email:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$402(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Email:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->course:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->course:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->year:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->year:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->sem:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$702(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->sem:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->phone:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->phone:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;

    .line 43
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->book:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$902(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->book:Ljava/lang/String;

    return-object p1
.end method

.method private hideDialog()V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 330
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 331
    :cond_0
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 325
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 326
    :cond_0
    return-void
.end method


# virtual methods
.method public ViewIssuedBooks(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "email"    # Ljava/lang/String;
    .param p2, "urn"    # Ljava/lang/String;

    .line 101
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 102
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 103
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 104
    iget-object v0, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    const-string v1, "Searching please wait..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 105
    invoke-direct {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->showDialog()V

    .line 106
    new-instance v0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$3;

    sget-object v5, Lcom/ankit/library_management/helper/Functions;->STUDENT_VIEW_ISSUED_BOOKS_URL:Ljava/lang/String;

    new-instance v6, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$1;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    new-instance v7, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$2;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$2;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;)V

    const/4 v4, 0x1

    move-object v2, v0

    move-object v3, p0

    move-object v8, p1

    move-object v9, p2

    invoke-direct/range {v2 .. v9}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment$3;-><init>(Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;)V

    .line 217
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
    const v0, 0x7f0c004a

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 71
    .local v0, "view":Landroid/view/View;
    const v2, 0x7f0900be

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Book_details:Landroid/widget/ListView;

    .line 72
    const v2, 0x7f090100

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Hint_res:Landroid/widget/TextView;

    .line 73
    const v2, 0x7f090006

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->progressBar:Landroid/widget/ProgressBar;

    .line 75
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->JsonList:Ljava/util/ArrayList;

    .line 77
    new-instance v2, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->pDialog:Landroid/app/ProgressDialog;

    .line 78
    invoke-virtual {v2, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 80
    new-instance v1, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 81
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/DatabaseHandler;->getUserDetails()Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->user:Ljava/util/HashMap;

    .line 83
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    iget v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->max:I

    iget v3, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->min:I

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v1

    iget v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->min:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->random:I

    .line 85
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->code:Ljava/lang/String;

    .line 88
    new-instance v1, Lcom/ankit/library_management/helper/SessionManager;

    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/SessionManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->session:Lcom/ankit/library_management/helper/SessionManager;

    .line 90
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->user:Ljava/util/HashMap;

    const-string v2, "email"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Email:Ljava/lang/String;

    .line 91
    iget-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->user:Ljava/util/HashMap;

    const-string v2, "urn_no"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Urn:Ljava/lang/String;

    .line 93
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 94
    .local v1, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 96
    iget-object v2, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Email:Ljava/lang/String;

    iget-object v3, p0, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->Urn:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/ankit/library_management/fragment/StudentViewIssuedFragment;->ViewIssuedBooks(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    return-object v0
.end method
