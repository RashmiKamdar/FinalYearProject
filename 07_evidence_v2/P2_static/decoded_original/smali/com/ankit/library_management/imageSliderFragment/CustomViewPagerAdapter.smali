.class public Lcom/ankit/library_management/imageSliderFragment/CustomViewPagerAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "CustomViewPagerAdapter.java"


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .locals 0
    .param p1, "fm"    # Landroidx/fragment/app/FragmentManager;

    .line 10
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 11
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 31
    const/4 v0, 0x3

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1
    .param p1, "position"    # I

    .line 17
    if-nez p1, :cond_0

    .line 18
    new-instance v0, Lcom/ankit/library_management/imageSliderFragment/FragmentSliderOne;

    invoke-direct {v0}, Lcom/ankit/library_management/imageSliderFragment/FragmentSliderOne;-><init>()V

    .local v0, "fragment":Landroidx/fragment/app/Fragment;
    goto :goto_0

    .line 19
    .end local v0    # "fragment":Landroidx/fragment/app/Fragment;
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 20
    new-instance v0, Lcom/ankit/library_management/imageSliderFragment/FragmentSliderTwo;

    invoke-direct {v0}, Lcom/ankit/library_management/imageSliderFragment/FragmentSliderTwo;-><init>()V

    .restart local v0    # "fragment":Landroidx/fragment/app/Fragment;
    goto :goto_0

    .line 22
    .end local v0    # "fragment":Landroidx/fragment/app/Fragment;
    :cond_1
    new-instance v0, Lcom/ankit/library_management/imageSliderFragment/FragmentSliderThree;

    invoke-direct {v0}, Lcom/ankit/library_management/imageSliderFragment/FragmentSliderThree;-><init>()V

    .line 25
    .restart local v0    # "fragment":Landroidx/fragment/app/Fragment;
    :goto_0
    return-object v0
.end method
