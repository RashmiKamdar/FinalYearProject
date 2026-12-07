.class Lcom/ankit/library_management/Student_Book_Info$1;
.super Ljava/lang/Object;
.source "Student_Book_Info.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Student_Book_Info;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ankit/library_management/Student_Book_Info;


# direct methods
.method constructor <init>(Lcom/ankit/library_management/Student_Book_Info;)V
    .locals 0
    .param p1, "this$0"    # Lcom/ankit/library_management/Student_Book_Info;

    .line 109
    iput-object p1, p0, Lcom/ankit/library_management/Student_Book_Info$1;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 112
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info$1;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    iget-object v1, v0, Lcom/ankit/library_management/Student_Book_Info;->Email:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ankit/library_management/Student_Book_Info;->VerifyUser(Ljava/lang/String;)V

    .line 113
    return-void
.end method
