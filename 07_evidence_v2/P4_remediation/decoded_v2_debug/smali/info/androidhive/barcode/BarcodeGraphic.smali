.class public Linfo/androidhive/barcode/BarcodeGraphic;
.super Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;
.source "BarcodeGraphic.java"


# static fields
.field private static final COLOR_CHOICES:[I

.field private static mCurrentColorIndex:I


# instance fields
.field private volatile mBarcode:Lcom/google/android/gms/vision/barcode/Barcode;

.field private mId:I

.field private mRectPaint:Landroid/graphics/Paint;

.field private mTextPaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Linfo/androidhive/barcode/BarcodeGraphic;->COLOR_CHOICES:[I

    .line 40
    const/4 v0, 0x0

    sput v0, Linfo/androidhive/barcode/BarcodeGraphic;->mCurrentColorIndex:I

    return-void

    :array_0
    .array-data 4
        -0xffff01
        -0xff0001
        -0xff0100
    .end array-data
.end method

.method constructor <init>(Linfo/androidhive/barcode/camera/GraphicOverlay;)V
    .locals 3
    .param p1, "overlay"    # Linfo/androidhive/barcode/camera/GraphicOverlay;

    .line 47
    invoke-direct {p0, p1}, Linfo/androidhive/barcode/camera/GraphicOverlay$Graphic;-><init>(Linfo/androidhive/barcode/camera/GraphicOverlay;)V

    .line 49
    sget v0, Linfo/androidhive/barcode/BarcodeGraphic;->mCurrentColorIndex:I

    add-int/lit8 v0, v0, 0x1

    sget-object v1, Linfo/androidhive/barcode/BarcodeGraphic;->COLOR_CHOICES:[I

    array-length v2, v1

    rem-int/2addr v0, v2

    sput v0, Linfo/androidhive/barcode/BarcodeGraphic;->mCurrentColorIndex:I

    .line 50
    aget v0, v1, v0

    .line 52
    .local v0, "selectedColor":I
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mRectPaint:Landroid/graphics/Paint;

    .line 53
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mRectPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mRectPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 57
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mTextPaint:Landroid/graphics/Paint;

    .line 58
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    iget-object v1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mTextPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 60
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 88
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mBarcode:Lcom/google/android/gms/vision/barcode/Barcode;

    .line 89
    .local v0, "barcode":Lcom/google/android/gms/vision/barcode/Barcode;
    if-nez v0, :cond_0

    .line 90
    return-void

    .line 94
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/google/android/gms/vision/barcode/Barcode;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 95
    .local v1, "rect":Landroid/graphics/RectF;
    iget v2, v1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeGraphic;->translateX(F)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 96
    iget v2, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeGraphic;->translateY(F)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 97
    iget v2, v1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeGraphic;->translateX(F)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 98
    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, v2}, Linfo/androidhive/barcode/BarcodeGraphic;->translateY(F)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 99
    iget-object v2, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mRectPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 102
    iget-object v2, v0, Lcom/google/android/gms/vision/barcode/Barcode;->rawValue:Ljava/lang/String;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget v4, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 103
    return-void
.end method

.method public getBarcode()Lcom/google/android/gms/vision/barcode/Barcode;
    .locals 1

    .line 71
    iget-object v0, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mBarcode:Lcom/google/android/gms/vision/barcode/Barcode;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 63
    iget v0, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mId:I

    return v0
.end method

.method public setId(I)V
    .locals 0
    .param p1, "id"    # I

    .line 67
    iput p1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mId:I

    .line 68
    return-void
.end method

.method updateItem(Lcom/google/android/gms/vision/barcode/Barcode;)V
    .locals 0
    .param p1, "barcode"    # Lcom/google/android/gms/vision/barcode/Barcode;

    .line 79
    iput-object p1, p0, Linfo/androidhive/barcode/BarcodeGraphic;->mBarcode:Lcom/google/android/gms/vision/barcode/Barcode;

    .line 80
    invoke-virtual {p0}, Linfo/androidhive/barcode/BarcodeGraphic;->postInvalidate()V

    .line 81
    return-void
.end method
