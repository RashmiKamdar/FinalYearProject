.class Lcom/ankit/library_management/LoginActivity$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LoginActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LoginActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LoginActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LoginActivity;

    .line 217
    iput-object p1, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "view"    # Landroid/view/View;

    .line 221
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    sget-object v1, Lcom/ankit/library_management/LoginActivity;->Permissions:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ankit/library_management/LoginActivity;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    sget-object v1, Lcom/ankit/library_management/LoginActivity;->Permissions:[Ljava/lang/String;

    sget v2, Lcom/ankit/library_management/LoginActivity;->Permission_All:I

    invoke-static {v0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v0}, Lcom/ankit/library_management/helper/Functions;->hideSoftKeyboard(Landroid/app/Activity;)V

    .line 226
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/LoginActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    iput-object v1, v0, Lcom/ankit/library_management/LoginActivity;->ime:Landroid/telephony/TelephonyManager;

    .line 227
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/LoginActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 235
    return-void

    .line 237
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2

    .line 238
    :try_start_0
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    iget-object v1, v0, Lcom/ankit/library_management/LoginActivity;->ime:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getImei()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ankit/library_management/LoginActivity;->imei_num:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/SecurityException;
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    const-string v2, "UNAVAILABLE"

    iput-object v2, v1, Lcom/ankit/library_management/LoginActivity;->imei_num:Ljava/lang/String;

    .line 242
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LoginActivity;->access$100(Lcom/ankit/library_management/LoginActivity;)Lcom/google/android/material/textfield/TextInputLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 243
    .local v0, "email":Ljava/lang/String;
    iget-object v1, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-static {v1}, Lcom/ankit/library_management/LoginActivity;->access$200(Lcom/ankit/library_management/LoginActivity;)Lcom/google/android/material/textfield/TextInputLayout;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 246
    .local v1, "password":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 247
    invoke-static {v0}, Lcom/ankit/library_management/helper/Functions;->isValidEmailAddress(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 248
    iget-object v2, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    iget-object v3, v2, Lcom/ankit/library_management/LoginActivity;->imei_num:Ljava/lang/String;

    invoke-static {v2, v0, v1, v3}, Lcom/ankit/library_management/LoginActivity;->access$300(Lcom/ankit/library_management/LoginActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 250
    :cond_3
    iget-object v2, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v2}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "Email is not valid!"

    invoke-static {v2, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 254
    :cond_4
    iget-object v2, p0, Lcom/ankit/library_management/LoginActivity$1;->this$0:Lcom/ankit/library_management/LoginActivity;

    invoke-virtual {v2}, Lcom/ankit/library_management/LoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    const-string v4, "Please enter the credentials!"

    invoke-static {v2, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 256
    :goto_1
    return-void
.end method
