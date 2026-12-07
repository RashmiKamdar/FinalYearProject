.class public Lcom/ankit/library_management/StudentHomeActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "StudentHomeActivity.java"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;
.implements Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ankit/library_management/StudentHomeActivity$ViewDialogNet;
    }
.end annotation


# static fields
.field private static final About:I = 0x7

.field private static final CancelReqest:I = 0x3

.field private static final Contact_Dev:I = 0x8

.field private static final Exit:I = 0xa

.field private static final Home:I = 0x0

.field private static final IssuedReturnBook:I = 0x4

.field private static final My_Account:I = 0x1

.field private static final SLIDER_TIMER:J = 0x7d0L

.field private static final SearchBook:I = 0x2

.field private static final Share:I = 0x6

.field private static final TAG:Ljava/lang/String;


# instance fields
.field public Book_Category:Landroid/widget/Spinner;

.field DetailsListView:Landroid/widget/ListView;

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

.field private Logout_btn:Landroid/widget/ImageView;

.field Result_Lable:Landroid/widget/TextView;

.field author:Ljava/lang/String;

.field public book_category:Ljava/lang/String;

.field book_name:Ljava/lang/String;

.field card:Landroidx/cardview/widget/CardView;

.field category:Ljava/lang/String;

.field private currentPage:I

.field private db:Lcom/ankit/library_management/helper/DatabaseHandler;

.field private dots:[Landroid/widget/TextView;

.field private dotsLayout:Landroid/widget/LinearLayout;

.field private handler:Landroid/os/Handler;

.field imageIds:[I

.field private isCountDownTimerActive:Z

.field private lastBackPressTime:J

.field pDialog:Landroid/app/ProgressDialog;

.field publication:Ljava/lang/String;

.field quantity:Ljava/lang/String;

.field private final runnable:Ljava/lang/Runnable;

.field private screenIcons:[Landroid/graphics/drawable/Drawable;

.field private screenTitles:[Ljava/lang/String;

.field private session:Lcom/ankit/library_management/helper/SessionManager;

.field private slidingRootNav:Lcom/yarolegovich/slidingrootnav/SlidingRootNav;

.field private toast:Landroid/widget/Toast;

.field private viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 96
    const-class v0, Lcom/ankit/library_management/Fetch_Books;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ankit/library_management/StudentHomeActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 68
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 84
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->lastBackPressTime:J

    .line 101
    const/4 v0, 0x0

    iput v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->currentPage:I

    .line 102
    iput-boolean v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->isCountDownTimerActive:Z

    .line 104
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->imageIds:[I

    .line 477
    new-instance v0, Lcom/ankit/library_management/StudentHomeActivity$7;

    invoke-direct {v0, p0}, Lcom/ankit/library_management/StudentHomeActivity$7;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    iput-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->runnable:Ljava/lang/Runnable;

    return-void

    :array_0
    .array-data 4
        0x7f08009d
        0x7f08009e
        0x7f08009f
    .end array-data
.end method

.method static synthetic access$000(Lcom/ankit/library_management/StudentHomeActivity;I)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;
    .param p1, "x1"    # I

    .line 68
    invoke-direct {p0, p1}, Lcom/ankit/library_management/StudentHomeActivity;->addBottomDots(I)V

    return-void
.end method

.method static synthetic access$100(Lcom/ankit/library_management/StudentHomeActivity;)I
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    iget v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->currentPage:I

    return v0
.end method

.method static synthetic access$1000(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->logoutUser()V

    return-void
.end method

.method static synthetic access$102(Lcom/ankit/library_management/StudentHomeActivity;I)I
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;
    .param p1, "x1"    # I

    .line 68
    iput p1, p0, Lcom/ankit/library_management/StudentHomeActivity;->currentPage:I

    return p1
.end method

.method static synthetic access$200(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->logout_Conformation()V

    return-void
.end method

.method static synthetic access$300(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->hideDialog()V

    return-void
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/ankit/library_management/StudentHomeActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/ankit/library_management/StudentHomeActivity;)Z
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    iget-boolean v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->isCountDownTimerActive:Z

    return v0
.end method

.method static synthetic access$502(Lcom/ankit/library_management/StudentHomeActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;
    .param p1, "x1"    # Z

    .line 68
    iput-boolean p1, p0, Lcom/ankit/library_management/StudentHomeActivity;->isCountDownTimerActive:Z

    return p1
.end method

.method static synthetic access$600(Lcom/ankit/library_management/StudentHomeActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->automateSlider()V

    return-void
.end method

.method static synthetic access$700(Lcom/ankit/library_management/StudentHomeActivity;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->runnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$800(Lcom/ankit/library_management/StudentHomeActivity;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$900(Lcom/ankit/library_management/StudentHomeActivity;)Landroidx/viewpager/widget/ViewPager;
    .locals 1
    .param p0, "x0"    # Lcom/ankit/library_management/StudentHomeActivity;

    .line 68
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->viewPager:Landroidx/viewpager/widget/ViewPager;

    return-object v0
.end method

.method private addBottomDots(I)V
    .locals 5
    .param p1, "currentPage"    # I

    .line 513
    const/4 v0, 0x3

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->dots:[Landroid/widget/TextView;

    .line 514
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    .line 515
    .local v0, "colorsActive":[I
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030005

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    .line 517
    .local v1, "colorsInactive":[I
    iget-object v2, p0, Lcom/ankit/library_management/StudentHomeActivity;->dotsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 518
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->dots:[Landroid/widget/TextView;

    array-length v4, v3

    if-ge v2, v4, :cond_0

    .line 519
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aput-object v4, v3, v2

    .line 520
    iget-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->dots:[Landroid/widget/TextView;

    aget-object v3, v3, v2

    const-string v4, "&#8226;"

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    iget-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->dots:[Landroid/widget/TextView;

    aget-object v3, v3, v2

    const/high16 v4, 0x420c0000    # 35.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 522
    iget-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->dots:[Landroid/widget/TextView;

    aget-object v3, v3, v2

    aget v4, v1, p1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 523
    iget-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->dotsLayout:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/ankit/library_management/StudentHomeActivity;->dots:[Landroid/widget/TextView;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 518
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 526
    .end local v2    # "i":I
    :cond_0
    array-length v2, v3

    if-lez v2, :cond_1

    .line 527
    aget-object v2, v3, p1

    aget v3, v0, p1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 528
    :cond_1
    return-void
.end method

.method private automateSlider()V
    .locals 7

    .line 490
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->isCountDownTimerActive:Z

    .line 491
    new-instance v0, Lcom/ankit/library_management/StudentHomeActivity$8;

    const-wide/16 v3, 0x7d0

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/ankit/library_management/StudentHomeActivity$8;-><init>(Lcom/ankit/library_management/StudentHomeActivity;JJ)V

    .line 509
    invoke-virtual {v0}, Lcom/ankit/library_management/StudentHomeActivity$8;->start()Landroid/os/CountDownTimer;

    .line 510
    return-void
.end method

.method private color(I)I
    .locals 1
    .param p1, "res"    # I

    .line 460
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    return v0
.end method

.method private createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;
    .locals 3
    .param p1, "position"    # I

    .line 435
    new-instance v0, Lcom/ankit/library_management/Navigation/SimpleItem;

    iget-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->screenIcons:[Landroid/graphics/drawable/Drawable;

    aget-object v1, v1, p1

    iget-object v2, p0, Lcom/ankit/library_management/StudentHomeActivity;->screenTitles:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-direct {v0, v1, v2}, Lcom/ankit/library_management/Navigation/SimpleItem;-><init>(Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    .line 436
    const v1, 0x7f06001e

    invoke-direct {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->color(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/ankit/library_management/Navigation/SimpleItem;->withIconTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;

    move-result-object v0

    .line 437
    invoke-direct {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->color(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/Navigation/SimpleItem;->withTextTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;

    move-result-object v0

    .line 438
    const v1, 0x7f060082

    invoke-direct {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->color(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/ankit/library_management/Navigation/SimpleItem;->withSelectedIconTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;

    move-result-object v0

    .line 439
    invoke-direct {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->color(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/Navigation/SimpleItem;->withSelectedTextTint(I)Lcom/ankit/library_management/Navigation/SimpleItem;

    move-result-object v0

    .line 435
    return-object v0
.end method

.method private exit_Conformation()V
    .locals 3

    .line 574
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 576
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    const-string v1, "Exit"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 577
    const-string v2, "Do you want to exit application?"

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 579
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 582
    new-instance v2, Lcom/ankit/library_management/StudentHomeActivity$12;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/StudentHomeActivity$12;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 589
    new-instance v1, Lcom/ankit/library_management/StudentHomeActivity$13;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentHomeActivity$13;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 596
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 598
    .local v1, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    new-instance v2, Lcom/ankit/library_management/StudentHomeActivity$14;

    invoke-direct {v2, p0, v1}, Lcom/ankit/library_management/StudentHomeActivity$14;-><init>(Lcom/ankit/library_management/StudentHomeActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 614
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 615
    return-void
.end method

.method private hideDialog()V
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 365
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 366
    :cond_0
    return-void
.end method

.method private loadScreenIcons()[Landroid/graphics/drawable/Drawable;
    .locals 5

    .line 447
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 448
    .local v0, "ta":Landroid/content/res/TypedArray;
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v1

    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    .line 449
    .local v1, "icons":[Landroid/graphics/drawable/Drawable;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 450
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    .line 451
    .local v3, "id":I
    if-eqz v3, :cond_0

    .line 452
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    aput-object v4, v1, v2

    .line 449
    .end local v3    # "id":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 455
    .end local v2    # "i":I
    :cond_1
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 456
    return-object v1
.end method

.method private loadScreenTitles()[Ljava/lang/String;
    .locals 2

    .line 443
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030002

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private logoutUser()V
    .locals 2

    .line 396
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {v0}, Lcom/ankit/library_management/helper/DatabaseHandler;->resetTables()V

    .line 397
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/helper/SessionManager;->setLogin(Z)V

    .line 399
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 400
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 401
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->finish()V

    .line 402
    return-void
.end method

.method private logout_Conformation()V
    .locals 3

    .line 531
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 533
    .local v0, "dialogBuilder":Landroidx/appcompat/app/AlertDialog$Builder;
    const-string v1, "Logout"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 534
    const-string v2, "Do you want to logout?"

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 535
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 538
    new-instance v2, Lcom/ankit/library_management/StudentHomeActivity$9;

    invoke-direct {v2, p0}, Lcom/ankit/library_management/StudentHomeActivity$9;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 545
    new-instance v1, Lcom/ankit/library_management/StudentHomeActivity$10;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentHomeActivity$10;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 552
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 554
    .local v1, "alertDialog":Landroidx/appcompat/app/AlertDialog;
    new-instance v2, Lcom/ankit/library_management/StudentHomeActivity$11;

    invoke-direct {v2, p0, v1}, Lcom/ankit/library_management/StudentHomeActivity$11;-><init>(Lcom/ankit/library_management/StudentHomeActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 570
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 571
    return-void
.end method

.method private showDialog()V
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 360
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->pDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 361
    :cond_0
    return-void
.end method


# virtual methods
.method public SearchBooks(Ljava/lang/String;)V
    .locals 9
    .param p1, "book_category"    # Ljava/lang/String;

    .line 260
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->pDialog:Landroid/app/ProgressDialog;

    const-string v1, "Please wait ..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 261
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->showDialog()V

    .line 262
    new-instance v0, Lcom/ankit/library_management/StudentHomeActivity$6;

    sget-object v5, Lcom/ankit/library_management/helper/Functions;->FETCH_BOOKS_URL:Ljava/lang/String;

    new-instance v6, Lcom/ankit/library_management/StudentHomeActivity$4;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/StudentHomeActivity$4;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    new-instance v7, Lcom/ankit/library_management/StudentHomeActivity$5;

    invoke-direct {v7, p0}, Lcom/ankit/library_management/StudentHomeActivity$5;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    const/4 v4, 0x1

    move-object v2, v0

    move-object v3, p0

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/ankit/library_management/StudentHomeActivity$6;-><init>(Lcom/ankit/library_management/StudentHomeActivity;ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;Ljava/lang/String;)V

    .line 355
    .local v0, "strReq":Lcom/android/volley/toolbox/StringRequest;
    invoke-static {}, Lcom/ankit/library_management/MyApplication;->getInstance()Lcom/ankit/library_management/MyApplication;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ankit/library_management/MyApplication;->addToRequestQueue(Lcom/android/volley/Request;)V

    .line 356
    return-void
.end method

.method public onBackPressed()V
    .locals 6

    .line 624
    iget-wide v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->lastBackPressTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xfa0

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 625
    const/4 v0, 0x1

    const-string v1, "Press back again to close this app"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->toast:Landroid/widget/Toast;

    .line 626
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 627
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->lastBackPressTime:J

    goto :goto_0

    .line 630
    :cond_0
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_1

    .line 631
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 632
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->finish()V

    .line 634
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 636
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 108
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 109
    const v0, 0x7f0c0028

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->setContentView(I)V

    .line 110
    const v0, 0x7f090108

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 111
    .local v0, "toolbar":Landroidx/appcompat/widget/Toolbar;
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 113
    const v1, 0x7f090095

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->Logout_btn:Landroid/widget/ImageView;

    .line 114
    const v1, 0x7f090039

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/cardview/widget/CardView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->card:Landroidx/cardview/widget/CardView;

    .line 115
    const v1, 0x7f0900be

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->DetailsListView:Landroid/widget/ListView;

    .line 116
    const v1, 0x7f090100

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->Result_Lable:Landroid/widget/TextView;

    .line 117
    const v1, 0x7f09003b

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->Book_Category:Landroid/widget/Spinner;

    .line 118
    const v1, 0x7f090119

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->viewPager:Landroidx/viewpager/widget/ViewPager;

    .line 119
    const v1, 0x7f09008a

    invoke-virtual {p0, v1}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->dotsLayout:Landroid/widget/LinearLayout;

    .line 121
    invoke-static {p0}, Lcom/ankit/library_management/NetConnectivityCheck;->isNetworkAvailable(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 122
    new-instance v1, Lcom/ankit/library_management/StudentHomeActivity$ViewDialogNet;

    invoke-direct {v1, p0}, Lcom/ankit/library_management/StudentHomeActivity$ViewDialogNet;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    .line 123
    .local v1, "alert":Lcom/ankit/library_management/StudentHomeActivity$ViewDialogNet;
    const-string v2, "Please, enable internet connection before using this app !!"

    invoke-virtual {v1, p0, v2}, Lcom/ankit/library_management/StudentHomeActivity$ViewDialogNet;->showDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 126
    .end local v1    # "alert":Lcom/ankit/library_management/StudentHomeActivity$ViewDialogNet;
    :cond_0
    new-instance v1, Lcom/ankit/library_management/helper/DatabaseHandler;

    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/DatabaseHandler;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->db:Lcom/ankit/library_management/helper/DatabaseHandler;

    .line 129
    new-instance v1, Lcom/ankit/library_management/helper/SessionManager;

    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ankit/library_management/helper/SessionManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->session:Lcom/ankit/library_management/helper/SessionManager;

    .line 131
    invoke-virtual {v1}, Lcom/ankit/library_management/helper/SessionManager;->isLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    .line 132
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->logoutUser()V

    .line 134
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->JsonList:Ljava/util/ArrayList;

    .line 137
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->pDialog:Landroid/app/ProgressDialog;

    .line 138
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 140
    new-instance v1, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    invoke-direct {v1, p0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;-><init>(Landroid/app/Activity;)V

    .line 141
    invoke-virtual {v1, v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withToolbarMenuToggle(Landroidx/appcompat/widget/Toolbar;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v1

    .line 142
    invoke-virtual {v1, v2}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withMenuOpened(Z)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v1

    .line 143
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withContentClickableWhenMenuOpened(Z)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v1

    .line 144
    invoke-virtual {v1, p1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withSavedState(Landroid/os/Bundle;)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v1

    const v4, 0x7f0c004f

    .line 145
    invoke-virtual {v1, v4}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->withMenuLayout(I)Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;

    move-result-object v1

    .line 146
    invoke-virtual {v1}, Lcom/yarolegovich/slidingrootnav/SlidingRootNavBuilder;->inject()Lcom/yarolegovich/slidingrootnav/SlidingRootNav;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->slidingRootNav:Lcom/yarolegovich/slidingrootnav/SlidingRootNav;

    .line 148
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->loadScreenIcons()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->screenIcons:[Landroid/graphics/drawable/Drawable;

    .line 149
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->loadScreenTitles()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity;->screenTitles:[Ljava/lang/String;

    .line 151
    new-instance v1, Lcom/ankit/library_management/Navigation/DrawerAdapter;

    const/16 v4, 0xb

    new-array v4, v4, [Lcom/ankit/library_management/Navigation/DrawerItem;

    .line 152
    invoke-direct {p0, v2}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/ankit/library_management/Navigation/DrawerItem;->setChecked(Z)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v5

    aput-object v5, v4, v2

    .line 153
    invoke-direct {p0, v3}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v5

    aput-object v5, v4, v3

    .line 154
    const/4 v3, 0x2

    invoke-direct {p0, v3}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v5

    aput-object v5, v4, v3

    .line 155
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v5

    aput-object v5, v4, v3

    .line 156
    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x5

    new-instance v6, Lcom/ankit/library_management/Navigation/SpaceItem;

    const/16 v7, 0x30

    invoke-direct {v6, v7}, Lcom/ankit/library_management/Navigation/SpaceItem;-><init>(I)V

    aput-object v6, v4, v5

    .line 158
    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v6

    aput-object v6, v4, v5

    .line 159
    const/4 v5, 0x7

    invoke-direct {p0, v5}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v6

    aput-object v6, v4, v5

    .line 160
    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v6

    aput-object v6, v4, v5

    const/16 v5, 0x9

    new-instance v6, Lcom/ankit/library_management/Navigation/SpaceItem;

    invoke-direct {v6, v7}, Lcom/ankit/library_management/Navigation/SpaceItem;-><init>(I)V

    aput-object v6, v4, v5

    .line 162
    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/ankit/library_management/StudentHomeActivity;->createItemFor(I)Lcom/ankit/library_management/Navigation/DrawerItem;

    move-result-object v6

    aput-object v6, v4, v5

    .line 151
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/ankit/library_management/Navigation/DrawerAdapter;-><init>(Ljava/util/List;)V

    .line 164
    .local v1, "drawadapter":Lcom/ankit/library_management/Navigation/DrawerAdapter;
    invoke-virtual {v1, p0}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->setListener(Lcom/ankit/library_management/Navigation/DrawerAdapter$OnItemSelectedListener;)V

    .line 165
    const v4, 0x7f090090

    invoke-virtual {p0, v4}, Lcom/ankit/library_management/StudentHomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    .line 166
    .local v4, "list":Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    .line 167
    new-instance v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v5, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 168
    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 170
    invoke-virtual {v1, v2}, Lcom/ankit/library_management/Navigation/DrawerAdapter;->setSelected(I)V

    .line 172
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 174
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    iput-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->handler:Landroid/os/Handler;

    .line 176
    iget-object v5, p0, Lcom/ankit/library_management/StudentHomeActivity;->runnable:Ljava/lang/Runnable;

    const-wide/16 v6, 0xfa0

    invoke-virtual {v3, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 177
    iget-object v3, p0, Lcom/ankit/library_management/StudentHomeActivity;->runnable:Ljava/lang/Runnable;

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 179
    new-instance v3, Lcom/ankit/library_management/imageSliderFragment/CustomViewPagerAdapter;

    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/ankit/library_management/imageSliderFragment/CustomViewPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 180
    .local v3, "viewPagerAdapter":Lcom/ankit/library_management/imageSliderFragment/CustomViewPagerAdapter;
    iget-object v5, p0, Lcom/ankit/library_management/StudentHomeActivity;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 183
    iget-object v5, p0, Lcom/ankit/library_management/StudentHomeActivity;->viewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v6, Lcom/ankit/library_management/StudentHomeActivity$1;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/StudentHomeActivity$1;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    invoke-virtual {v5, v6}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 207
    iget-object v5, p0, Lcom/ankit/library_management/StudentHomeActivity;->Logout_btn:Landroid/widget/ImageView;

    new-instance v6, Lcom/ankit/library_management/StudentHomeActivity$2;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/StudentHomeActivity$2;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v5, p0, Lcom/ankit/library_management/StudentHomeActivity;->Book_Category:Landroid/widget/Spinner;

    new-instance v6, Lcom/ankit/library_management/StudentHomeActivity$3;

    invoke-direct {v6, p0}, Lcom/ankit/library_management/StudentHomeActivity$3;-><init>(Lcom/ankit/library_management/StudentHomeActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 235
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 236
    .local v5, "category":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v6, "Select Category"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    const-string v6, "Storage"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    const-string v6, "Architecture"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    const-string v6, "Cloud Computing"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    const-string v6, "Data Science"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    const-string v6, "Machine Learning"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    const-string v6, "Artificial Intelligence"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    const-string v6, "Soft Skills"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 244
    const-string v6, "Novels"

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    iget-object v6, p0, Lcom/ankit/library_management/StudentHomeActivity;->Book_Category:Landroid/widget/Spinner;

    invoke-virtual {v6, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 249
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v6, 0x1090008

    invoke-direct {v2, p0, v6, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 252
    .local v2, "dataAdapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    const v6, 0x1090009

    invoke-virtual {v2, v6}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 255
    iget-object v6, p0, Lcom/ankit/library_management/StudentHomeActivity;->Book_Category:Landroid/widget/Spinner;

    invoke-virtual {v6, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 256
    return-void
.end method

.method public onItemSelected(I)V
    .locals 3
    .param p1, "position"    # I

    .line 406
    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    .line 407
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 408
    .local v0, "sendIntent":Landroid/content/Intent;
    const-string v1, "android.intent.action.SEND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 409
    const-string v1, "android.intent.extra.TEXT"

    const-string v2, " Hey! guys I just found an app on play store name \"Smart Packet Analyser\" Click the link below to download this application. "

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 410
    const-string v1, "android.intent.extra.SUBJECT"

    const-string v2, "G E E N  B O X"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 411
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 412
    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 414
    .end local v0    # "sendIntent":Landroid/content/Intent;
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 416
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/StudentAccount;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 417
    invoke-virtual {p0}, Lcom/ankit/library_management/StudentHomeActivity;->finish()V

    .line 418
    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 420
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/Student_Cancel_Book_Request;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 421
    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 423
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ankit/library_management/Student_View_Issued_Return;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/ankit/library_management/StudentHomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 425
    :cond_3
    const/16 v0, 0xa

    if-ne p1, v0, :cond_4

    .line 427
    invoke-direct {p0}, Lcom/ankit/library_management/StudentHomeActivity;->exit_Conformation()V

    .line 429
    :cond_4
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity;->slidingRootNav:Lcom/yarolegovich/slidingrootnav/SlidingRootNav;

    invoke-interface {v0}, Lcom/yarolegovich/slidingrootnav/SlidingRootNav;->closeMenu()V

    .line 430
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 619
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 620
    return-void
.end method

.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0
    .param p1, "tab"    # Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 475
    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0
    .param p1, "tab"    # Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 465
    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0
    .param p1, "tab"    # Lcom/google/android/material/tabs/TabLayout$Tab;

    .line 470
    return-void
.end method
