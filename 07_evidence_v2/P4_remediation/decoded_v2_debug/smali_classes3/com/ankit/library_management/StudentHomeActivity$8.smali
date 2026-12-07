.class Lcom/ankit/library_management/StudentHomeActivity$8;
.super Landroid/os/CountDownTimer;
.source "StudentHomeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/StudentHomeActivity;->automateSlider()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/StudentHomeActivity;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/StudentHomeActivity;JJ)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/StudentHomeActivity;
    .param p2, "millisInFuture"    # J
    .param p4, "countDownInterval"    # J

    .line 491
    iput-object p1, p0, Lcom/ankit/library_management/StudentHomeActivity$8;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 501
    iget-object v0, p0, Lcom/ankit/library_management/StudentHomeActivity$8;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v0}, Lcom/ankit/library_management/StudentHomeActivity;->access$100(Lcom/ankit/library_management/StudentHomeActivity;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 502
    .local v0, "nextSlider":I
    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 503
    const/4 v0, 0x0

    .line 506
    :cond_0
    iget-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity$8;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    invoke-static {v1}, Lcom/ankit/library_management/StudentHomeActivity;->access$900(Lcom/ankit/library_management/StudentHomeActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 507
    iget-object v1, p0, Lcom/ankit/library_management/StudentHomeActivity$8;->this$0:Lcom/ankit/library_management/StudentHomeActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/ankit/library_management/StudentHomeActivity;->access$502(Lcom/ankit/library_management/StudentHomeActivity;Z)Z

    .line 508
    return-void
.end method

.method public onTick(J)V
    .locals 0
    .param p1, "millisUntilFinished"    # J

    .line 496
    return-void
.end method
