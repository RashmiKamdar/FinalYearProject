.class Lcom/ankit/library_management/LibrarianHomeActivity$8;
.super Landroid/os/CountDownTimer;
.source "LibrarianHomeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/LibrarianHomeActivity;->automateSlider()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/LibrarianHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/LibrarianHomeActivity;JJ)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/LibrarianHomeActivity;
    .param p2, "millisInFuture"    # J
    .param p4, "countDownInterval"    # J

    .line 511
    iput-object p1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$8;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 521
    iget-object v0, p0, Lcom/ankit/library_management/LibrarianHomeActivity$8;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$100(Lcom/ankit/library_management/LibrarianHomeActivity;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 522
    .local v0, "nextSlider":I
    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 523
    const/4 v0, 0x0

    .line 526
    :cond_0
    iget-object v1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$8;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    invoke-static {v1}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$900(Lcom/ankit/library_management/LibrarianHomeActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 527
    iget-object v1, p0, Lcom/ankit/library_management/LibrarianHomeActivity$8;->this$0:Lcom/ankit/library_management/LibrarianHomeActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/ankit/library_management/LibrarianHomeActivity;->access$502(Lcom/ankit/library_management/LibrarianHomeActivity;Z)Z

    .line 528
    return-void
.end method

.method public onTick(J)V
    .locals 0
    .param p1, "millisUntilFinished"    # J

    .line 516
    return-void
.end method
