.class public Lcom/ankit/library_management/ContactStudent;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ContactStudent.java"


# instance fields
.field Author:Landroid/widget/TextView;

.field Book:Landroid/widget/TextView;

.field Call:Landroid/widget/Button;

.field Date:Landroid/widget/TextView;

.field Email:Landroid/widget/TextView;

.field Eml:Landroid/widget/Button;

.field Name:Landroid/widget/TextView;

.field Phone:Landroid/widget/TextView;

.field Publication:Landroid/widget/TextView;

.field Urn:Landroid/widget/TextView;

.field author:Ljava/lang/String;

.field book:Ljava/lang/String;

.field date:Ljava/lang/String;

.field email:Ljava/lang/String;

.field name:Ljava/lang/String;

.field phone:Ljava/lang/String;

.field publication:Ljava/lang/String;

.field urn:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/ankit/library_management/ContactStudent;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/ContactStudent;

    .line 16
    invoke-direct {p0}, Lcom/ankit/library_management/ContactStudent;->sendEmail()V

    return-void
.end method

.method static synthetic access$100(Lcom/ankit/library_management/ContactStudent;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/ContactStudent;

    .line 16
    invoke-direct {p0}, Lcom/ankit/library_management/ContactStudent;->makeCall()V

    return-void
.end method

.method private makeCall()V
    .locals 3

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ankit/library_management/ContactStudent;->phone:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    .local v0, "uri":Ljava/lang/String;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.CALL"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 95
    .local v1, "intent":Landroid/content/Intent;
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 96
    const-string v2, "android.permission.CALL_PHONE"

    invoke-static {p0, v2}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    .line 104
    return-void

    .line 106
    :cond_0
    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->startActivity(Landroid/content/Intent;)V

    .line 107
    return-void
.end method

.method private sendEmail()V
    .locals 4

    .line 81
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 82
    .local v0, "intent":Landroid/content/Intent;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    iget-object v2, p0, Lcom/ankit/library_management/ContactStudent;->email:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 83
    .local v1, "recipients":[Ljava/lang/String;
    const-string v2, "android.intent.extra.EMAIL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    const-string v2, "android.intent.extra.SUBJECT"

    const-string v3, "Library Management"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 85
    const-string v2, "android.intent.extra.TEXT"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    const-string v2, "text/html"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    const-string v2, "com.google.android.gm"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 89
    const-string v2, "Send mail"

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/ankit/library_management/ContactStudent;->startActivity(Landroid/content/Intent;)V

    .line 90
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    const v0, 0x7f0c001e

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/ContactStudent;->setContentView(I)V

    .line 26
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 27
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/ContactStudent;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 28
    invoke-virtual {p0}, Lcom/ankit/library_management/ContactStudent;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 30
    const v1, 0x7f0900a0

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Name:Landroid/widget/TextView;

    .line 31
    const v1, 0x7f090115

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Urn:Landroid/widget/TextView;

    .line 32
    const v1, 0x7f09005c

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Email:Landroid/widget/TextView;

    .line 33
    const v1, 0x7f0900b2

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Phone:Landroid/widget/TextView;

    .line 34
    const v1, 0x7f09002e

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Book:Landroid/widget/TextView;

    .line 35
    const v1, 0x7f090026

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Author:Landroid/widget/TextView;

    .line 36
    const v1, 0x7f0900b9

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Publication:Landroid/widget/TextView;

    .line 37
    const v1, 0x7f09004e

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Date:Landroid/widget/TextView;

    .line 38
    const v1, 0x7f090036

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Call:Landroid/widget/Button;

    .line 39
    const v1, 0x7f09005d

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/ContactStudent;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ankit/library_management/ContactStudent;->Eml:Landroid/widget/Button;

    .line 41
    invoke-virtual {p0}, Lcom/ankit/library_management/ContactStudent;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 42
    .local v1, "in":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 44
    .local v2, "b":Landroid/os/Bundle;
    if-eqz v2, :cond_0

    .line 45
    const-string v3, "name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->name:Ljava/lang/String;

    .line 46
    const-string v3, "urn"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->urn:Ljava/lang/String;

    .line 47
    const-string v3, "email"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->email:Ljava/lang/String;

    .line 48
    const-string v3, "phone"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->phone:Ljava/lang/String;

    .line 49
    const-string v3, "book"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->book:Ljava/lang/String;

    .line 50
    const-string v3, "author"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->author:Ljava/lang/String;

    .line 51
    const-string v3, "publication"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->publication:Ljava/lang/String;

    .line 52
    const-string v3, "date"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/ankit/library_management/ContactStudent;->date:Ljava/lang/String;

    .line 55
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Name:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Urn:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->urn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Email:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->email:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Phone:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->phone:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Book:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->book:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Author:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->author:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Publication:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->publication:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Date:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ankit/library_management/ContactStudent;->date:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    :cond_0
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Eml:Landroid/widget/Button;

    new-instance v4, Lcom/ankit/library_management/ContactStudent$1;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/ContactStudent$1;-><init>(Lcom/ankit/library_management/ContactStudent;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object v3, p0, Lcom/ankit/library_management/ContactStudent;->Call:Landroid/widget/Button;

    new-instance v4, Lcom/ankit/library_management/ContactStudent$2;

    invoke-direct {v4, p0}, Lcom/ankit/library_management/ContactStudent$2;-><init>(Lcom/ankit/library_management/ContactStudent;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    return-void
.end method
