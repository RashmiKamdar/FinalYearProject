.class public Lcom/ankit/library_management/LoginActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/LoginActivity$ViewDialog;,
        Lcom/ankit/library_management/LoginActivity$ViewDialogNet;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static KEY_COURSE:Ljava/lang/String;

.field private static KEY_EMAIL:Ljava/lang/String;

.field private static KEY_ID:Ljava/lang/String;

.field private static KEY_LAST:Ljava/lang/String;

.field private static KEY_NAME:Ljava/lang/String;

.field private static KEY_PHONE:Ljava/lang/String;

.field private static KEY_Role:Ljava/lang/String;

.field private static KEY_SEMESTER:Ljava/lang/String;

.field private static KEY_UID:Ljava/lang/String;

.field private static KEY_URN:Ljava/lang/String;

.field private static KEY_VERIFY:Ljava/lang/String;

.field private static KEY_YEAR:Ljava/lang/String;

.field public static Permission_All:I

.field public static final Permissions:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private btnForgotPass:Landroid/widget/Button;

.field private btnLogin:Landroid/widget/Button;

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field ime:Landroid/telephony/TelephonyManager;

.field imei_num:Ljava/lang/String;

.field private inputEmail:Lcom/google/android/material/textfield/TextInputLayout;

.field private inputPassword:Lcom/google/android/material/textfield/TextInputLayout;

.field private lastBackPressTime:J

.field private pDialog:Landroid/app/ProgressDialog;

.field private session:Lcom/ankit/library_management/helper/SessionManager;

.field private toast:Landroid/widget/Toast;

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
    .locals 4

    .line 50
    nop

    .line 52
    const-class v0, Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->TAG:Ljava/lang/String;

    .line 53
    const-string v0, "uid"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_UID:Ljava/lang/String;

    .line 54
    const-string v0, "id_no"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_ID:Ljava/lang/String;

    .line 55
    const-string v0, "urn_no"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_URN:Ljava/lang/String;

    .line 56
    const-string v0, "name"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_NAME:Ljava/lang/String;

    .line 57
    const-string v0, "surname"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_LAST:Ljava/lang/String;

    .line 58
    const-string v0, "course"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_COURSE:Ljava/lang/String;

    .line 59
    const-string v0, "year"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_YEAR:Ljava/lang/String;

    .line 60
    const-string v0, "semester"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_SEMESTER:Ljava/lang/String;

    .line 61
    const-string v0, "phone"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_PHONE:Ljava/lang/String;

    .line 62
    const-string v0, "email"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_EMAIL:Ljava/lang/String;

    .line 63
    const-string v0, "role"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_Role:Ljava/lang/String;

    .line 64
    const-string v0, "verify"

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_VERIFY:Ljava/lang/String;

    .line 77
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v3, "android.permission.READ_PHONE_STATE"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "android.permission.CAMERA"

    aput-object v3, v0, v1

    sput-object v0, Lcom/ankit/library_management/LoginActivity;->Permissions:[Ljava/lang/String;

    .line 82
    sput v2, Lcom/ankit/library_management/LoginActivity;->Permission_All:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 68
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ankit/library_management/LoginActivity;->lastBackPressTime:J

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/LoginActivity;->user:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    invoke-direct {p0}, Lcom/ankit/library_management/LoginActivity;->permiss()V

    return-void
.end method

.method static synthetic access$100(Lcom/ankit/library_management/LoginActivity;)Lcom/google/android/material/textfield/TextInputLayout;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->inputEmail:Lcom/google/android/material/textfield/TextInputLayout;

    return-object v0
.end method

.method static synthetic access$1000()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_URN:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_NAME:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_LAST:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_COURSE:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_YEAR:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1500()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_SEMESTER:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_PHONE:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1700()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_EMAIL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_Role:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_VERIFY:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/ankit/library_management/LoginActivity;)Lcom/google/android/material/textfield/TextInputLayout;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->inputPassword:Lcom/google/android/material/textfield/TextInputLayout;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/ankit/library_management/LoginActivity;)Lcom/ankit/library_management/helper/DatabaseHandler;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/ankit/library_management/LoginActivity;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->user:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$2102(Lcom/ankit/library_management/LoginActivity;Ljava/util/HashMap;)Ljava/util/HashMap;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;
    .param p1, "x1"    # Ljava/util/HashMap;

    .line 50
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity;->user:Ljava/util/HashMap;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/ankit/library_management/LoginActivity;)Lcom/ankit/library_management/helper/SessionManager;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    return-object v0
.end method

.method static synthetic access$2202(Lcom/ankit/library_management/LoginActivity;Lcom/ankit/library_management/helper/SessionManager;)Lcom/ankit/library_management/helper/SessionManager;
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;
    .param p1, "x1"    # Lcom/ankit/library_management/helper/SessionManager;

    .line 50
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    return-object p1
.end method

.method static synthetic access$300(Lcom/ankit/library_management/LoginActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/ankit/library_management/LoginActivity;->loginProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    invoke-direct {p0}, Lcom/ankit/library_management/LoginActivity;->forgotPasswordDialog()V

    return-void
.end method

.method static synthetic access$500(Lcom/ankit/library_management/LoginActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0, p1}, Lcom/ankit/library_management/LoginActivity;->resetPassword(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/LoginActivity;

    .line 50
    invoke-direct {p0}, Lcom/ankit/library_management/LoginActivity;->hideDialog()V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_UID:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/ankit/library_management/LoginActivity;->KEY_ID:Ljava/lang/String;

    return-object v0
.end method

.method private forgotPasswordDialog()V
    .locals 7

    .line 270
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 271
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    .line 272
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f0c0061

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 274
    .local v2, "dialogView":Landroid/view/View;
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 275
    const-string v3, "Forgot Password"

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 276
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 278
    const v3, 0x7f09005a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/textfield/TextInputLayout;

    .line 280
    .local v3, "mEditEmail":Lcom/google/android/material/textfield/TextInputLayout;
    new-instance v4, Lcom/ankit/library_management/LoginActivity$3;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/LoginActivity$3;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    const-string v5, "Reset"

    invoke-virtual {v0, v5, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 287
    new-instance v4, Lcom/ankit/library_management/LoginActivity$4;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/LoginActivity$4;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    const-string v5, "Cancel"

    invoke-virtual {v0, v5, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 294
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v4

    .line 296
    .local v4, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v5

    new-instance v6, Lcom/ankit/library_management/LoginActivity$5;

    invoke-direct {v6, p0, v3, v4}, Lcom/ankit/library_management/LoginActivity$5;-><init>(Lcom/ankit/library_management/LoginActivity;Lcom/google/android/material/textfield/TextInputLayout;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 315
    new-instance v5, Lcom/ankit/library_management/LoginActivity$6;

    invoke-direct {v5, p0, v4, v3}, Lcom/ankit/library_management/LoginActivity$6;-><init>(Lcom/ankit/library_management/LoginActivity;Landroidx/appcompat/app/AlertDialog;Lcom/google/android/material/textfield/TextInputLayout;)V

    invoke-virtual {v4, v5}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 342
    invoke-virtual {v4}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 343
    return-void
.end method

.method public static varargs hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "permissions"    # [Ljava/lang/String;

    .line 139
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 140
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 141
    .local v3, "permission":Ljava/lang/String;
    invoke-static {p0, v3}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_0

    .line 142
    return v1

    .line 140
    .end local v3    # "permission":Ljava/lang/String;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 146
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private hideDialog()V
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 503
    :cond_0
    return-void
.end method

.method private init()V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->btnLogin:Landroid/widget/Button;

    new-instance v1, Lcom/ankit/library_management/LoginActivity$1;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/LoginActivity$1;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->btnForgotPass:Landroid/widget/Button;

    new-instance v1, Lcom/ankit/library_management/LoginActivity$2;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/LoginActivity$2;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    return-void
.end method

.method private loginProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .param p1, "email"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "imei"    # Ljava/lang/String;

    .line 347
    const-string v0, "req_login"

    .line 349
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Logging in ..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 350
    invoke-direct {p0}, Lcom/ankit/library_management/LoginActivity;->showDialog()V

    .line 352
    new-instance v1, Lcom/ankit/library_management/LoginActivity$9;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->LOGIN_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/LoginActivity$7;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/LoginActivity$7;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    new-instance v8, Lcom/ankit/library_management/LoginActivity$8;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/LoginActivity$8;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    move-object v10, p2

    move-object v11, p3

    invoke-direct/range {v3 .. v11}, Lcom/ankit/library_management/LoginActivity$9;-><init>(Lcom/ankit/library_management/LoginActivity;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 426
    return-void
.end method

.method private permiss()V
    .locals 4

    .line 203
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "android.permission.READ_PHONE_STATE"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v1, v0}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 206
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v1, v3

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 209
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.CAMERA"

    aput-object v1, v0, v3

    const/4 v1, 0x3

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 212
    return-void
.end method

.method private resetPassword(Ljava/lang/String;)V
    .locals 10
    .param p1, "email"    # Ljava/lang/String;

    .line 430
    const-string v0, "req_reset_pass"

    .line 432
    .local v0, "tag_string_req":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    const-string v2, "Please wait..."

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 433
    invoke-direct {p0}, Lcom/ankit/library_management/LoginActivity;->showDialog()V

    .line 435
    new-instance v1, Lcom/ankit/library_management/LoginActivity$12;

    sget-object v6, Lcom/ankit/library_management/helper/Functions;->RESET_PASS_URL:Ljava/lang/String;

    new-instance v7, Lcom/ankit/library_management/LoginActivity$10;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/LoginActivity$10;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    new-instance v8, Lcom/ankit/library_management/LoginActivity$11;

    invoke-direct {v8, p0}, Lcom/ankit/library_management/LoginActivity$11;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    const/4 v5, 0x1

    move-object v3, v1

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/ankit/library_management/LoginActivity$12;-><init>(Lcom/ankit/library_management/LoginActivity;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 490
    .local v1, "strReq":Lcom/android/volley/toolbox/StringRequest;
    new-instance v2, Lcom/android/volley/DefaultRetryPolicy;

    const/16 v3, 0x30d4

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/android/volley/DefaultRetryPolicy;-><init>(IIF)V

    invoke-virtual {v1, v2}, Lcom/android/volley/toolbox/StringRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)V

    .line 491
    new-instance v2, Lcom/android/volley/DefaultRetryPolicy;

    invoke-direct {v2, v4, v4, v5}, Lcom/android/volley/DefaultRetryPolicy;-><init>(IIF)V

    invoke-virtual {v1, v2}, Lcom/android/volley/toolbox/StringRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)V

    .line 492
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V

    .line 493
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 497
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 498
    :cond_0
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 6

    .line 506
    iget-wide v0, p0, Lcom/ankit/library_management/LoginActivity;->lastBackPressTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xfa0

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 507
    const/4 v0, 0x1

    const-string v1, "Press back again to close this app"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/ankit/library_management/LoginActivity;->toast:Landroid/widget/Toast;

    .line 508
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 509
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ankit/library_management/LoginActivity;->lastBackPressTime:J

    goto :goto_0

    .line 512
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_1

    .line 513
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 514
    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->finish()V

    .line 516
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 518
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 87
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 88
    const v0, 0x7f0c0025

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/LoginActivity;->setContentView(I)V

    .line 90
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 91
    .local v0, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 93
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 94
    new-instance v1, Lcom/ankit/library_management/LoginActivity$ViewDialogNet;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/LoginActivity$ViewDialogNet;-><init>(Lcom/ankit/library_management/LoginActivity;)V

    .line 95
    .local v1, "alert":Lcom/ankit/library_management/LoginActivity$ViewDialogNet;
    const-string v2, "Please, enable internet connection before using this app !!"

    invoke-virtual {v1, p0, v2}, Lcom/ankit/library_management/LoginActivity$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 97
    .end local v1    # "alert":Lcom/ankit/library_management/LoginActivity$ViewDialogNet;
    :cond_0
    sget-object v1, Lcom/ankit/library_management/LoginActivity;->Permissions:[Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/ankit/library_management/LoginActivity;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 98
    sget v2, Lcom/ankit/library_management/LoginActivity;->Permission_All:I

    invoke-static {p0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 101
    :cond_1
    const v1, 0x7f090085

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/textfield/TextInputLayout;

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->inputEmail:Lcom/google/android/material/textfield/TextInputLayout;

    .line 102
    const v1, 0x7f090086

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/textfield/TextInputLayout;

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->inputPassword:Lcom/google/android/material/textfield/TextInputLayout;

    .line 103
    const v1, 0x7f090032

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->btnLogin:Landroid/widget/Button;

    .line 104
    const v1, 0x7f090031

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->btnForgotPass:Landroid/widget/Button;

    .line 107
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->pDialog:Landroid/app/ProgressDialog;

    .line 108
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 111
    new-instance v1, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 112
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/DatabaseHandler;->getUserDetails()Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->user:Ljava/util/HashMap;

    .line 114
    new-instance v1, Lcom/ankit/library_management/helper/SessionManager;

    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/SessionManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/LoginActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    .line 116
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/SessionManager;->isLoggedIn()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 117
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity;->user:Ljava/util/HashMap;

    const-string v2, "role"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 118
    .local v1, "role":Ljava/lang/String;
    if-eqz v1, :cond_3

    .line 119
    const-string v2, "Librarian"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 120
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 121
    .local v2, "i":Landroid/content/Intent;
    invoke-virtual {p0, v2}, Lcom/ankit/library_management/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 122
    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->finish()V

    .line 123
    .end local v2    # "i":Landroid/content/Intent;
    :cond_2
    const-string v2, "Student"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 124
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 125
    .restart local v2    # "i":Landroid/content/Intent;
    invoke-virtual {p0, v2}, Lcom/ankit/library_management/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 126
    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->finish()V

    goto :goto_0

    .line 118
    .end local v2    # "i":Landroid/content/Intent;
    :cond_3
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 132
    .end local v1    # "role":Ljava/lang/String;
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/ankit/library_management/LoginActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 134
    invoke-direct {p0}, Lcom/ankit/library_management/LoginActivity;->init()V

    .line 135
    return-void
.end method
