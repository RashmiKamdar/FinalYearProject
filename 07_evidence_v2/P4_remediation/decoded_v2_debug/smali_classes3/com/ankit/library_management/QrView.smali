.class public Lcom/ankit/library_management/QrView;
.super Landroid/widget/LinearLayout;
.source "QrView.java"


# instance fields
.field private bm:Landroid/graphics/Bitmap;

.field private cv:Landroid/graphics/Canvas;

.field private eraser:Landroid/graphics/Paint;

.field private holeRadius:I

.field private holesBottomMargin:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 25
    const/16 v0, 0x46

    iput v0, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    .line 26
    const/16 v0, 0x28

    iput v0, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    .line 30
    invoke-direct {p0}, Lcom/ankit/library_management/QrView;->Init()V

    .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    const/16 v0, 0x46

    iput v0, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    .line 26
    const/16 v0, 0x28

    iput v0, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    .line 35
    invoke-direct {p0}, Lcom/ankit/library_management/QrView;->Init()V

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 25
    const/16 v0, 0x46

    iput v0, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    .line 26
    const/16 v0, 0x28

    iput v0, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    .line 41
    invoke-direct {p0}, Lcom/ankit/library_management/QrView;->Init()V

    .line 42
    return-void
.end method

.method private Init()V
    .locals 3

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    .line 46
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 47
    iget-object v0, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 48
    return-void
.end method

.method public static pxFromDp(Landroid/content/Context;F)F
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "dp"    # F

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, p1

    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 61
    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getWidth()I

    move-result v0

    .line 62
    .local v0, "w":I
    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getHeight()I

    move-result v1

    .line 64
    .local v1, "h":I
    iget-object v2, p0, Lcom/ankit/library_management/QrView;->bm:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 67
    iget-object v2, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 70
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 71
    .local v2, "paint":Landroid/graphics/Paint;
    const/16 v9, 0xff

    const/16 v3, 0xfa

    invoke-virtual {v2, v9, v3, v3, v3}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 72
    const/4 v10, 0x0

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 73
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 74
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    int-to-float v5, v1

    int-to-float v6, v0

    int-to-float v4, v1

    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getContext()Landroid/content/Context;

    move-result-object v7

    iget v8, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    int-to-float v8, v8

    invoke-static {v7, v8}, Lcom/ankit/library_management/QrView;->pxFromDp(Landroid/content/Context;F)F

    move-result v7

    sub-float v7, v4, v7

    const/4 v4, 0x0

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 77
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    iget v4, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    invoke-virtual {v3, v10, v10, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 78
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    div-int/lit8 v4, v0, 0x2

    int-to-float v4, v4

    iget v5, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v10, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 79
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    int-to-float v4, v0

    iget v5, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v10, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 80
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    int-to-float v4, v1

    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getContext()Landroid/content/Context;

    move-result-object v5

    iget v6, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    int-to-float v6, v6

    invoke-static {v5, v6}, Lcom/ankit/library_management/QrView;->pxFromDp(Landroid/content/Context;F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    invoke-virtual {v3, v10, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 81
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    int-to-float v4, v0

    int-to-float v5, v1

    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getContext()Landroid/content/Context;

    move-result-object v6

    iget v7, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    int-to-float v7, v7

    invoke-static {v6, v7}, Lcom/ankit/library_management/QrView;->pxFromDp(Landroid/content/Context;F)F

    move-result v6

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    int-to-float v6, v6

    iget-object v7, p0, Lcom/ankit/library_management/QrView;->eraser:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 84
    iget-object v3, p0, Lcom/ankit/library_management/QrView;->bm:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v10, v10, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 87
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 88
    .local v3, "mPath":Landroid/graphics/Path;
    iget v4, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    int-to-float v4, v4

    int-to-float v5, v1

    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getContext()Landroid/content/Context;

    move-result-object v6

    iget v7, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    int-to-float v7, v7

    invoke-static {v6, v7}, Lcom/ankit/library_management/QrView;->pxFromDp(Landroid/content/Context;F)F

    move-result v6

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 89
    iget v4, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    sub-int v4, v0, v4

    int-to-float v4, v4

    int-to-float v5, v1

    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getContext()Landroid/content/Context;

    move-result-object v6

    iget v7, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    int-to-float v7, v7

    invoke-static {v6, v7}, Lcom/ankit/library_management/QrView;->pxFromDp(Landroid/content/Context;F)F

    move-result v6

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/ankit/library_management/QrView;->holeRadius:I

    sub-int v6, v0, v6

    int-to-float v6, v6

    int-to-float v7, v1

    invoke-virtual {p0}, Lcom/ankit/library_management/QrView;->getContext()Landroid/content/Context;

    move-result-object v8

    iget v11, p0, Lcom/ankit/library_management/QrView;->holesBottomMargin:I

    int-to-float v11, v11

    invoke-static {v8, v11}, Lcom/ankit/library_management/QrView;->pxFromDp(Landroid/content/Context;F)F

    move-result v8

    sub-float/2addr v7, v8

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 92
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 93
    .local v4, "dashed":Landroid/graphics/Paint;
    const/16 v5, 0xc8

    invoke-virtual {v4, v9, v5, v5, v5}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 94
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 96
    new-instance v5, Landroid/graphics/DashPathEffect;

    const/4 v6, 0x2

    new-array v6, v6, [F

    fill-array-data v6, :array_0

    invoke-direct {v5, v6, v10}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 97
    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 99
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 100
    return-void

    nop

    :array_0
    .array-data 4
        0x41200000    # 10.0f
        0x40a00000    # 5.0f
    .end array-data
.end method

.method protected onSizeChanged(IIII)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 52
    if-ne p1, p3, :cond_0

    if-eq p2, p4, :cond_1

    .line 53
    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/ankit/library_management/QrView;->bm:Landroid/graphics/Bitmap;

    .line 54
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/ankit/library_management/QrView;->bm:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/ankit/library_management/QrView;->cv:Landroid/graphics/Canvas;

    .line 56
    :cond_1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 57
    return-void
.end method
