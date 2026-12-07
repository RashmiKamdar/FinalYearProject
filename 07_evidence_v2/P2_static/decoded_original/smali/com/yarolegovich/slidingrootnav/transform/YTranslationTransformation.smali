.class public Lcom/yarolegovich/slidingrootnav/transform/YTranslationTransformation;
.super Ljava/lang/Object;
.source "YTranslationTransformation.java"

# interfaces
.implements Lcom/yarolegovich/slidingrootnav/transform/RootTransformation;


# static fields
.field private static final START_TRANSLATION:F


# instance fields
.field private final endTranslation:F


# direct methods
.method public constructor <init>(F)V
    .locals 0
    .param p1, "endTranslation"    # F

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/yarolegovich/slidingrootnav/transform/YTranslationTransformation;->endTranslation:F

    .line 19
    return-void
.end method


# virtual methods
.method public transform(FLandroid/view/View;)V
    .locals 2
    .param p1, "dragProgress"    # F
    .param p2, "rootView"    # Landroid/view/View;

    .line 23
    iget v0, p0, Lcom/yarolegovich/slidingrootnav/transform/YTranslationTransformation;->endTranslation:F

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/yarolegovich/slidingrootnav/util/SideNavUtils;->evaluate(FFF)F

    move-result v0

    .line 24
    .local v0, "translation":F
    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 25
    return-void
.end method
