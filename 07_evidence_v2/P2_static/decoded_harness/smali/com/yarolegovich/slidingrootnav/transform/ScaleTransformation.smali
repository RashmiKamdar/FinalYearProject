.class public Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;
.super Ljava/lang/Object;
.source "ScaleTransformation.java"

# interfaces
.implements Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;


# static fields
.field private static final START_SCALE:F = 1.0f


# instance fields
.field private final endScale:F


# direct methods
.method public constructor <init>(F)V
    .locals 0
    .param p1, "endScale"    # F

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;->endScale:F

    .line 19
    return-void
.end method


# virtual methods
.method public transform(FLandroid/view/View;)V
    .locals 2
    .param p1, "dragProgress"    # F
    .param p2, "rootView"    # Landroid/view/View;

    .line 23
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/transform/ScaleTransformation;->endScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1, v0}, Lcom/yarolegovich/slidingrootnav/util/SideNavUtils;->evaluate(FFF)F

    move-result v0

    .line 24
    .local v0, "scale":F
    invoke-virtual {p2, v0}, Landroid/view/View;->setScaleX(F)V

    .line 25
    invoke-virtual {p2, v0}, Landroid/view/View;->setScaleY(F)V

    .line 26
    return-void
.end method
