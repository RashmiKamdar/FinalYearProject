.class Lcom/ankit/library_management/Student_Book_Info$6;
.super Ljava/lang/Object;
.source "Student_Book_Info.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ankit/library_management/Student_Book_Info;->BookNow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 210
    iput-object p1, p0, Lcom/ankit/library_management/Student_Book_Info$6;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 3
    .param p1, "error"    # Lcom/android/volley/VolleyError;

    .line 214
    invoke-static {}, Lcom/ankit/library_management/Student_Book_Info;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Booking Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/ankit/library_management/helper/AppLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 215
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info$6;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-virtual {v0}, Lcom/ankit/library_management/Student_Book_Info;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 216
    iget-object v0, p0, Lcom/ankit/library_management/Student_Book_Info$6;->this$0:Lcom/ankit/library_management/Student_Book_Info;

    invoke-static {v0}, Lcom/ankit/library_management/Student_Book_Info;->access$100(Lcom/ankit/library_management/Student_Book_Info;)V

    .line 217
    return-void
.end method
