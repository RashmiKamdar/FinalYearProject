.class public Linfo/androidhive/barcode/ScannerOverlay;
.super Landroid/view/ViewGroup;
.source "ScannerOverlay.java"


# instance fields
.field private endY:F

.field private frames:I

.field private left:F

.field private lineColor:I

.field private lineWidth:I

.field private rectHeight:I

.field private rectWidth:I

.field private revAnimation:Z

.field private top:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 27
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 31
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Linfo/androidhive/barcode/ScannerOverlay;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Linfo/androidhive/barcode/R$styleable;->ScannerOverlay:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 40
    .local v0, "a":Landroid/content/res/TypedArray;
    sget v1, Linfo/androidhive/barcode/R$styleable;->ScannerOverlay_square_width:I

    invoke-virtual {p0}, Linfo/androidhive/barcode/ScannerOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Linfo/androidhive/barcode/R$integer;->scanner_rect_width:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v1

    iput v1, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectWidth:I

    .line 41
    sget v1, Linfo/androidhive/barcode/R$styleable;->ScannerOverlay_square_height:I

    invoke-virtual {p0}, Linfo/androidhive/barcode/ScannerOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Linfo/androidhive/barcode/R$integer;->scanner_rect_height:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v1

    iput v1, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectHeight:I

    .line 42
    sget v1, Linfo/androidhive/barcode/R$styleable;->ScannerOverlay_line_color:I

    sget v2, Linfo/androidhive/barcode/R$color;->scanner_line:I

    invoke-static {p1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Linfo/androidhive/barcode/ScannerOverlay;->lineColor:I

    .line 43
    sget v1, Linfo/androidhive/barcode/R$styleable;->ScannerOverlay_line_width:I

    invoke-virtual {p0}, Linfo/androidhive/barcode/ScannerOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Linfo/androidhive/barcode/R$integer;->line_width:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v1

    iput v1, p0, Linfo/androidhive/barcode/ScannerOverlay;->lineWidth:I

    .line 44
    sget v1, Linfo/androidhive/barcode/R$styleable;->ScannerOverlay_line_speed:I

    invoke-virtual {p0}, Linfo/androidhive/barcode/ScannerOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Linfo/androidhive/barcode/R$integer;->line_width:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v1

    iput v1, p0, Linfo/androidhive/barcode/ScannerOverlay;->frames:I

    .line 45
    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 76
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 77
    return-void
.end method

.method public dpToPx(I)I
    .locals 4
    .param p1, "dp"    # I

    .line 65
    invoke-virtual {p0}, Linfo/androidhive/barcode/ScannerOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 66
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    int-to-float v1, p1

    iget v2, v0, Landroid/util/DisplayMetrics;->xdpi:F

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    mul-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 81
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    .line 83
    const/4 v0, 0x0

    .line 84
    .local v0, "cornerRadius":I
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 85
    .local v1, "eraser":Landroid/graphics/Paint;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 86
    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 89
    new-instance v3, Landroid/graphics/RectF;

    iget v4, p0, Linfo/androidhive/barcode/ScannerOverlay;->left:F

    iget v5, p0, Linfo/androidhive/barcode/ScannerOverlay;->top:F

    iget v6, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectWidth:I

    invoke-virtual {p0, v6}, Linfo/androidhive/barcode/ScannerOverlay;->dpToPx(I)I

    move-result v6

    int-to-float v6, v6

    iget v7, p0, Linfo/androidhive/barcode/ScannerOverlay;->left:F

    add-float/2addr v6, v7

    iget v7, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectHeight:I

    invoke-virtual {p0, v7}, Linfo/androidhive/barcode/ScannerOverlay;->dpToPx(I)I

    move-result v7

    int-to-float v7, v7

    iget v8, p0, Linfo/androidhive/barcode/ScannerOverlay;->top:F

    add-float/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 90
    .local v3, "rect":Landroid/graphics/RectF;
    int-to-float v4, v0

    int-to-float v5, v0

    invoke-virtual {p1, v3, v4, v5, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 93
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 94
    .local v4, "line":Landroid/graphics/Paint;
    iget v5, p0, Linfo/androidhive/barcode/ScannerOverlay;->lineColor:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    iget v5, p0, Linfo/androidhive/barcode/ScannerOverlay;->lineWidth:I

    int-to-float v5, v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 98
    iget v5, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    iget v6, p0, Linfo/androidhive/barcode/ScannerOverlay;->top:F

    iget v7, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectHeight:I

    invoke-virtual {p0, v7}, Linfo/androidhive/barcode/ScannerOverlay;->dpToPx(I)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v6, v7

    iget v7, p0, Linfo/androidhive/barcode/ScannerOverlay;->frames:I

    int-to-float v8, v7

    add-float/2addr v6, v8

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_0

    .line 99
    iput-boolean v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->revAnimation:Z

    goto :goto_0

    .line 100
    :cond_0
    iget v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    iget v5, p0, Linfo/androidhive/barcode/ScannerOverlay;->top:F

    int-to-float v6, v7

    add-float/2addr v5, v6

    cmpl-float v2, v2, v5

    if-nez v2, :cond_1

    .line 101
    const/4 v2, 0x0

    iput-boolean v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->revAnimation:Z

    .line 105
    :cond_1
    :goto_0
    iget-boolean v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->revAnimation:Z

    if-eqz v2, :cond_2

    .line 106
    iget v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    int-to-float v5, v7

    sub-float/2addr v2, v5

    iput v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    goto :goto_1

    .line 108
    :cond_2
    iget v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    int-to-float v5, v7

    add-float/2addr v2, v5

    iput v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    .line 110
    :goto_1
    iget v6, p0, Linfo/androidhive/barcode/ScannerOverlay;->left:F

    iget v7, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    iget v2, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectWidth:I

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/ScannerOverlay;->dpToPx(I)I

    move-result v2

    int-to-float v2, v2

    add-float v8, v6, v2

    iget v9, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    move-object v5, p1

    move-object v10, v4

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 111
    invoke-virtual {p0}, Linfo/androidhive/barcode/ScannerOverlay;->invalidate()V

    .line 112
    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 0
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 54
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 49
    invoke-virtual {p0, p1, p2}, Linfo/androidhive/barcode/ScannerOverlay;->setMeasuredDimension(II)V

    .line 50
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 58
    iget v0, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectWidth:I

    invoke-virtual {p0, v0}, Linfo/androidhive/barcode/ScannerOverlay;->dpToPx(I)I

    move-result v0

    sub-int v0, p1, v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iput v0, p0, Linfo/androidhive/barcode/ScannerOverlay;->left:F

    .line 59
    iget v0, p0, Linfo/androidhive/barcode/ScannerOverlay;->rectHeight:I

    invoke-virtual {p0, v0}, Linfo/androidhive/barcode/ScannerOverlay;->dpToPx(I)I

    move-result v0

    sub-int v0, p2, v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iput v0, p0, Linfo/androidhive/barcode/ScannerOverlay;->top:F

    .line 60
    iput v0, p0, Linfo/androidhive/barcode/ScannerOverlay;->endY:F

    .line 61
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->onSizeChanged(IIII)V

    .line 62
    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    .line 71
    const/4 v0, 0x0

    return v0
.end method
