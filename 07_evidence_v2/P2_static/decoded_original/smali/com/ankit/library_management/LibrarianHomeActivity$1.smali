.class Lcom/ankit/library_management/LibrarianHomeActivity$1;
.super Ljava/lang/Object;
.source "LibrarianHomeActivity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianHomeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianHomeActivity;

    .line 182
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$1;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0
    .param p1, "state"    # I

    .line 203
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0
    .param p1, "position"    # I
    .param p2, "positionOffset"    # F
    .param p3, "positionOffsetPixels"    # I

    .line 186
    return-void
.end method

.method public onPageSelected(I)V
    .locals 2
    .param p1, "position"    # I

    .line 190
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$1;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0, p1}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$000(Lcom/ankit/library_management/LibrarianHomeActivity;I)V

    .line 191
    if-nez p1, :cond_0

    .line 192
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$1;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$102(Lcom/ankit/library_management/LibrarianHomeActivity;I)I

    goto :goto_0

    .line 193
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 194
    iget-object v1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$1;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v1, v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$102(Lcom/ankit/library_management/LibrarianHomeActivity;I)I

    goto :goto_0

    .line 196
    :cond_1
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$1;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$102(Lcom/ankit/library_management/LibrarianHomeActivity;I)I

    .line 198
    :goto_0
    return-void
.end method
