.class final enum Lcom/yarolegovich/slidingrootnav/SlideGravity$2;
.super Lcom/yarolegovich/slidingrootnav/SlideGravity;
.source "SlideGravity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yarolegovich/slidingrootnav/SlideGravity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 17
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/yarolegovich/slidingrootnav/SlideGravity;-><init>(Ljava/lang/String;ILcom/yarolegovich/slidingrootnav/SlideGravity$1;)V

    return-void
.end method


# virtual methods
.method createHelper()Lcom/yarolegovich/slidingrootnav/SlideGravity$Helper;
    .locals 1

    .line 20
    new-instance v0, Lcom/yarolegovich/slidingrootnav/SlideGravity$RightHelper;

    invoke-direct {v0}, Lcom/yarolegovich/slidingrootnav/SlideGravity$RightHelper;-><init>()V

    return-object v0
.end method
