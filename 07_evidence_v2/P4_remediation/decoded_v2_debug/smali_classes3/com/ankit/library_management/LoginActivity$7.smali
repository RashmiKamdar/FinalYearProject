.class Lcom/ankit/library_management/LoginActivity$7;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LoginActivity;->loginProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/volley/Response$Listener<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LoginActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 345
    const-class v0, Lcom/ankit/library_management/LoginActivity;

    return-void
.end method

.method constructor <init>(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LoginActivity;

    .line 345
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 345
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ankit/library_management/LoginActivity$7;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 20
    .param p1, "response"    # Ljava/lang/String;

    .line 349
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$600()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Login Response: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/ankit/library_management/helper/AppLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    iget-object v0, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LoginActivity;->access$700(Lcom/ankit/library_management/LoginActivity;)V

    .line 353
    const/4 v3, 0x1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v4, "{"

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const-string v5, "}"

    invoke-virtual {v2, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 354
    .local v0, "jObj":Lorg/json/JSONObject;
    const-string v4, "error"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 357
    .local v4, "error":Z
    if-nez v4, :cond_3

    .line 359
    const-string v5, "user"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 360
    .local v5, "json_user":Lorg/json/JSONObject;
    iget-object v6, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v6}, Lcom/ankit/library_management/LoginActivity;->access$2000(Lcom/ankit/library_management/LoginActivity;)Lcom/ankit/library_management/helper/DatabaseHandler;

    move-result-object v7

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$800()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$900()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1000()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1100()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1200()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1300()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1400()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1500()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1600()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1700()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1800()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    invoke-static {}, Lcom/ankit/library_management/LoginActivity;->access$1900()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v7 .. v19}, Lcom/ankit/library_management/helper/DatabaseHandler;->addUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    iget-object v6, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v6}, Lcom/ankit/library_management/LoginActivity;->access$2000(Lcom/ankit/library_management/LoginActivity;)Lcom/ankit/library_management/helper/DatabaseHandler;

    move-result-object v7

    invoke-virtual {v7}, Lcom/ankit/library_management/helper/DatabaseHandler;->getUserDetails()Ljava/util/HashMap;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/ankit/library_management/LoginActivity;->access$2102(Lcom/ankit/library_management/LoginActivity;Ljava/util/HashMap;)Ljava/util/HashMap;

    .line 364
    iget-object v6, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    new-instance v7, Lcom/ankit/library_management/helper/SessionManager;

    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v8}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/ankit/library_management/helper/SessionManager;-><init>(Landroid/content/Context;)V

    invoke-static {v6, v7}, Lcom/ankit/library_management/LoginActivity;->access$2202(Lcom/ankit/library_management/LoginActivity;Lcom/ankit/library_management/helper/SessionManager;)Lcom/ankit/library_management/helper/SessionManager;

    .line 366
    iget-object v6, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v6}, Lcom/ankit/library_management/LoginActivity;->access$2100(Lcom/ankit/library_management/LoginActivity;)Ljava/util/HashMap;

    move-result-object v6

    const-string v7, "role"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 368
    .local v6, "role":Ljava/lang/String;
    if-eqz v6, :cond_2

    .line 369
    const-string v7, "Librarian"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 371
    new-instance v7, Landroid/content/Intent;

    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    const-class v9, Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 372
    .local v7, "upanel":Landroid/content/Intent;
    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v8, v7}, Lcom/ankit/library_management/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 373
    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v8}, Lcom/ankit/library_management/LoginActivity;->access$2200(Lcom/ankit/library_management/LoginActivity;)Lcom/ankit/library_management/helper/SessionManager;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/ankit/library_management/helper/SessionManager;->setLogin(Z)V

    .line 374
    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v8}, Lcom/ankit/library_management/LoginActivity;->finish()V

    .line 376
    .end local v7    # "upanel":Landroid/content/Intent;
    :cond_0
    const-string v7, "Student"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 378
    new-instance v7, Landroid/content/Intent;

    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    const-class v9, Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 379
    .restart local v7    # "upanel":Landroid/content/Intent;
    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v8, v7}, Lcom/ankit/library_management/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 380
    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v8}, Lcom/ankit/library_management/LoginActivity;->access$2200(Lcom/ankit/library_management/LoginActivity;)Lcom/ankit/library_management/helper/SessionManager;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/ankit/library_management/helper/SessionManager;->setLogin(Z)V

    .line 381
    iget-object v8, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v8}, Lcom/ankit/library_management/LoginActivity;->finish()V

    .line 383
    .end local v5    # "json_user":Lorg/json/JSONObject;
    .end local v6    # "role":Ljava/lang/String;
    .end local v7    # "upanel":Landroid/content/Intent;
    :cond_1
    goto :goto_0

    .line 368
    .restart local v5    # "json_user":Lorg/json/JSONObject;
    .restart local v6    # "role":Ljava/lang/String;
    :cond_2
    new-instance v7, Ljava/lang/AssertionError;

    invoke-direct {v7}, Ljava/lang/AssertionError;-><init>()V

    .end local p1    # "response":Ljava/lang/String;
    throw v7

    .line 385
    .end local v5    # "json_user":Lorg/json/JSONObject;
    .end local v6    # "role":Ljava/lang/String;
    .restart local p1    # "response":Ljava/lang/String;
    :cond_3
    const-string v5, "message"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 386
    .local v5, "errorMsg":Ljava/lang/String;
    iget-object v6, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v6}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 392
    .end local v0    # "jObj":Lorg/json/JSONObject;
    .end local v4    # "error":Z
    .end local v5    # "errorMsg":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 388
    :catch_0
    move-exception v0

    .line 390
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 391
    iget-object v4, v1, Lcom/ankit/library_management/LoginActivity$7;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v4}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Json error: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 394
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method
