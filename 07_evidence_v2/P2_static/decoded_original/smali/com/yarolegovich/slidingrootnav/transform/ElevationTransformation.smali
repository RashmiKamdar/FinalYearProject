.class public Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;
.super Ljava/lang/Object;
.source "ElevationTransformation.java"

# interfaces
.implements Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;


# static fields
.field private static final START_ELEVATION:F


# instance fields
.field private final endElevation:F


# direct methods
.method public constructor <init>(F)V
    .locals 0
    .param p1, "endElevation"    # F

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;->endElevation:F

    .line 20
    return-void
.end method


# virtual methods
.method public transform(FLandroid/view/View;)V
    .locals 2
    .param p1, "dragProgress"    # F
    .param p2, "rootView"    # Landroid/view/View;

    .line 24
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 25
    const/4 v0, 0x0

    iget v1, p0, Lcom/yarolegovich/slidingrootnav/transform/ElevationTransformation;->endElevation:F

    invoke-static {p1, v0, v1}, Lcom/yarolegovich/slidingrootnav/util/SideNavUtils;->evaluate(FFF)F

    move-result v0

    .line 26
    .local v0, "elevation":F
    invoke-virtual {p2, v0}, Landroid/view/View;->setElevation(F)V

    .line 28
    .end local v0    # "elevation":F
    :cond_0
    return-void
.end method
