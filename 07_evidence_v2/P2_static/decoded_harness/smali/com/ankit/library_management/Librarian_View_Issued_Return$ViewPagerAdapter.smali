.class Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "Librarian_View_Issued_Return.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/Librarian_View_Issued_Return;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewPagerAdapter"
.end annotation


# instance fields
.field private final mFragmentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private final mFragmentTitleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ankit/library_management/Librarian_View_Issued_Return;


# direct methods
.method public constructor <init>(Lcom/ankit/library_management/Librarian_View_Issued_Return;Landroidx/fragment/app/FragmentManager;)V
    .locals 1
    .param p1, "this$0"    # Lcom/ankit/library_management/Librarian_View_Issued_Return;
    .param p2, "manager"    # Landroidx/fragment/app/FragmentManager;

    .line 118
    iput-object p1, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->this$0:Lcom/ankit/library_management/Librarian_View_Issued_Return;

    .line 119
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 115
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentTitleList:Ljava/util/List;

    .line 120
    return-void
.end method


# virtual methods
.method public addFrag(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    .locals 1
    .param p1, "fragment"    # Landroidx/fragment/app/Fragment;
    .param p2, "title"    # Ljava/lang/String;

    .line 133
    iget-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    iget-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentTitleList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1
    .param p1, "position"    # I

    .line 124
    iget-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    return-object v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1
    .param p1, "position"    # I

    .line 139
    iget-object v0, p0, Lcom/ankit/library_management/Librarian_View_Issued_Return$ViewPagerAdapter;->mFragmentTitleList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method
