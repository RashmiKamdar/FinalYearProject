.class Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "Student_Cancel_Book_Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ankit/library_management/Student_Cancel_Book_Request;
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

.field final synthetic this$0:Lcom/ankit/library_management/Student_Cancel_Book_Request;


# direct methods
.method public constructor <init>(Lcom/ankit/library_management/Student_Cancel_Book_Request;Landroidx/fragment/app/FragmentManager;)V
    .locals 1
    .param p1, "this$0"    # Lcom/ankit/library_management/Student_Cancel_Book_Request;
    .param p2, "manager"    # Landroidx/fragment/app/FragmentManager;

    .line 94
    iput-object p1, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->this$0:Lcom/ankit/library_management/Student_Cancel_Book_Request;

    .line 95
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentTitleList:Ljava/util/List;

    .line 96
    return-void
.end method


# virtual methods
.method public addFrag(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    .locals 1
    .param p1, "fragment"    # Landroidx/fragment/app/Fragment;
    .param p2, "title"    # Ljava/lang/String;

    .line 109
    iget-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    iget-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentTitleList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1
    .param p1, "position"    # I

    .line 100
    iget-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    return-object v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1
    .param p1, "position"    # I

    .line 115
    iget-object v0, p0, Lcom/ankit/library_management/Student_Cancel_Book_Request$ViewPagerAdapter;->mFragmentTitleList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method
