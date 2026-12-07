.class public Lcom/ankit/library_management/BlockUnblockUserActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BlockUnblockUserActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/BlockUnblockUserActivity$ViewPagerAdapter;,
        Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;
    }
.end annotation


# instance fields
.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field private session:Lcom/ankit/library_management/helper/SessionManager;

.field private tabLayout:Lcom/google/android/material/tabs/TabLayout;

.field private viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private logoutUser()V
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {v0}, Lcom/ankit/library_management/helper/DatabaseHandler;->resetTables()V

    .line 146
    iget-object v0, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/helper/SessionManager;->setLogin(Z)V

    .line 148
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 149
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->startActivity(Landroid/content/Intent;)V

    .line 150
    invoke-virtual {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->finish()V

    .line 151
    return-void
.end method

.method private setupTabIcons()V
    .locals 5

    .line 97
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0032

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 99
    .local v0, "tabOne":Landroid/widget/TextView;
    const-string v3, "Block User"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    const/4 v3, 0x0

    const v4, 0x7f080082

    invoke-virtual {v0, v3, v4, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 103
    iget-object v4, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v4, v3}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/google/android/material/tabs/TabLayout$Tab;->setCustomView(Landroid/view/View;)Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 105
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 106
    .local v1, "tabTwo":Landroid/widget/TextView;
    const-string v2, "Unblock User"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    const v2, 0x7f08009b

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 108
    iget-object v2, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setCustomView(Landroid/view/View;)Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 109
    return-void
.end method

.method private setupViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 3
    .param p1, "viewPager"    # Landroidx/viewpager/widget/ViewPager;

    .line 111
    new-instance v0, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewPagerAdapter;

    invoke-virtual {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewPagerAdapter;-><init>(Lcom/ankit/library_management/BlockUnblockUserActivity;Landroidx/fragment/app/FragmentManager;)V

    .line 112
    .local v0, "adapter":Lcom/ankit/library_management/BlockUnblockUserActivity$ViewPagerAdapter;
    new-instance v1, Lcom/ankit/library_management/fragment/BlockStudentFragment;

    invoke-direct {v1}, Lcom/ankit/library_management/fragment/BlockStudentFragment;-><init>()V

    const-string v2, "Block User"

    invoke-virtual {v0, v1, v2}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewPagerAdapter;->addFrag(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V

    .line 113
    new-instance v1, Lcom/ankit/library_management/fragment/UnblockStudentFragment;

    invoke-direct {v1}, Lcom/ankit/library_management/fragment/UnblockStudentFragment;-><init>()V

    const-string v2, "Unblock User"

    invoke-virtual {v0, v1, v2}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewPagerAdapter;->addFrag(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 115
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 38
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    const v0, 0x7f0c001d

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->setContentView(I)V

    .line 41
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 42
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 43
    invoke-virtual {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 45
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 46
    new-instance v1, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;-><init>(Lcom/ankit/library_management/BlockUnblockUserActivity;)V

    .line 47
    .local v1, "alert":Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;
    const-string v2, "Please, enable internet connection before using this app !!"

    invoke-virtual {v1, p0, v2}, Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 49
    .end local v1    # "alert":Lcom/ankit/library_management/BlockUnblockUserActivity$ViewDialogNet;
    :cond_0
    const v1, 0x7f09011a

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/BlockUnblockUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    iput-object v1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->viewPager:Landroidx/viewpager/widget/ViewPager;

    .line 50
    invoke-direct {p0, v1}, Lcom/ankit/library_management/BlockUnblockUserActivity;->setupViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 52
    new-instance v1, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 55
    new-instance v1, Lcom/ankit/library_management/helper/SessionManager;

    invoke-virtual {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/SessionManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    .line 57
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/SessionManager;->isLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    .line 58
    invoke-direct {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->logoutUser()V

    .line 62
    :cond_1
    const v1, 0x7f0900f5

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/BlockUnblockUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/tabs/TabLayout;

    iput-object v1, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    .line 63
    iget-object v2, p0, Lcom/ankit/library_management/BlockUnblockUserActivity;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v2}, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 64
    invoke-direct {p0}, Lcom/ankit/library_management/BlockUnblockUserActivity;->setupTabIcons()V

    .line 66
    return-void
.end method
