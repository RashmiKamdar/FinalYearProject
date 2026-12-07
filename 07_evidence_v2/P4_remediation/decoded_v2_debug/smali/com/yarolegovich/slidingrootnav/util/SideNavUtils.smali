.class public abstract Lcom/yarolegovich/slidingrootnav/util/SideNavUtils;
.super Ljava/lang/Object;
.source "SideNavUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static evaluate(FFF)F
    .locals 1
    .param p0, "fraction"    # F
    .param p1, "startValue"    # F
    .param p2, "endValue"    # F

    .line 10
    sub-float v0, p2, p1

    mul-float v0, v0, p0

    add-float/2addr v0, p1

    return v0
.end method
