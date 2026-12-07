.class Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1$1;
.super Ljava/lang/Object;
.source "StudentViewReturnedFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1;->onResponse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1;)V
    .locals 0
    .param p1, "this$1"    # Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1;

    .line 154
    iput-object p1, p0, Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1$1;->this$1:Lcom/ankit/library_management/fragment/StudentViewReturnedFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 158
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method
