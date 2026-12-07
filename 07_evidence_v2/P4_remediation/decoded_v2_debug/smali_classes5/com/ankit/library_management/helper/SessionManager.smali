.class public Lcom/ankit/library_management/helper/SessionManager;
.super Ljava/lang/Object;
.source "SessionManager.java"


# static fields
.field private static final KEY_IS_LOGGEDIN:Ljava/lang/String; = "isLoggedIn"

.field private static final PREF_NAME:Ljava/lang/String; = "Shopping"

.field private static TAG:Ljava/lang/String;


# instance fields
.field PRIVATE_MODE:I

.field _context:Landroid/content/Context;

.field editor:Landroid/content/SharedPreferences$Editor;

.field pref:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/ankit/library_management/helper/SessionManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/helper/SessionManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/4 v0, 0x0

    iput v0, p0, Lcom/ankit/library_management/helper/SessionManager;->PRIVATE_MODE:I

    .line 29
    iput-object p1, p0, Lcom/ankit/library_management/helper/SessionManager;->_context:Landroid/content/Context;

    .line 30
    const-string v1, "Shopping"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/ankit/library_management/helper/SessionManager;->pref:Landroid/content/SharedPreferences;

    .line 31
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iput-object v0, p0, Lcom/ankit/library_management/helper/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    .line 32
    return-void
.end method


# virtual methods
.method public isLoggedIn()Z
    .locals 3

    .line 45
    iget-object v0, p0, Lcom/ankit/library_management/helper/SessionManager;->pref:Landroid/content/SharedPreferences;

    const-string v1, "isLoggedIn"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public setLogin(Z)V
    .locals 2
    .param p1, "isLoggedIn"    # Z

    .line 36
    iget-object v0, p0, Lcom/ankit/library_management/helper/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "isLoggedIn"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 39
    iget-object v0, p0, Lcom/ankit/library_management/helper/SessionManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 41
    sget-object v0, Lcom/ankit/library_management/helper/SessionManager;->TAG:Ljava/lang/String;

    const-string v1, "User login session modified!"

    invoke-static {v0, v1}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    return-void
.end method
