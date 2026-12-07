.class Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;
.super Ljava/lang/Object;
.source "CameraSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Linfo/androidhive/barcode/camera/CameraSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FrameProcessingRunnable"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private mActive:Z

.field private mDetector:Lcom/google/android/gms/vision/Detector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/vision/Detector<",
            "*>;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private mPendingFrameData:Ljava/nio/ByteBuffer;

.field private mPendingFrameId:I

.field private mPendingTimeMillis:J

.field private mStartTimeMillis:J

.field final synthetic this$0:Linfo/androidhive/barcode/camera/CameraSource;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1079
    const-class v0, Linfo/androidhive/barcode/camera/CameraSource;

    return-void
.end method

.method constructor <init>(Linfo/androidhive/barcode/camera/CameraSource;Lcom/google/android/gms/vision/Detector;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/vision/Detector<",
            "*>;)V"
        }
    .end annotation

    .line 1092
    .local p2, "detector":Lcom/google/android/gms/vision/Detector;, "Lcom/google/android/gms/vision/Detector<*>;"
    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1081
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mStartTimeMillis:J

    .line 1084
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    .line 1085
    const/4 p1, 0x1

    iput-boolean p1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mActive:Z

    .line 1089
    const/4 p1, 0x0

    iput p1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameId:I

    .line 1093
    iput-object p2, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mDetector:Lcom/google/android/gms/vision/Detector;

    .line 1094
    return-void
.end method


# virtual methods
.method release()V
    .locals 2

    .line 1102
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v0}, Linfo/androidhive/barcode/camera/CameraSource;->access$2000(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-ne v0, v1, :cond_0

    .line 1103
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mDetector:Lcom/google/android/gms/vision/Detector;

    invoke-virtual {v0}, Lcom/google/android/gms/vision/Detector;->release()V

    .line 1104
    const/4 v0, 0x0

    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mDetector:Lcom/google/android/gms/vision/Detector;

    .line 1105
    return-void

    .line 1102
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public run()V
    .locals 9

    const/4 v0, 0x0

    move-object v1, v0

    move-object v2, v1

    .line 1167
    :goto_0
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1168
    :goto_1
    :try_start_0
    iget-boolean v4, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mActive:Z

    if-eqz v4, :cond_0

    iget-object v5, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v5, :cond_0

    .line 1172
    :try_start_1
    iget-object v4, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 1176
    goto :goto_1

    .line 1173
    :catch_0
    move-exception v0

    .line 1174
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    const-string v4, "OpenCameraSource"

    const-string v5, "Frame processing loop terminated."

    invoke-static {v4, v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1175
    monitor-exit v3

    return-void

    .line 1179
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_0
    if-nez v4, :cond_1

    .line 1184
    monitor-exit v3

    return-void

    .line 1187
    :cond_1
    new-instance v4, Lcom/google/android/gms/vision/Frame$Builder;

    invoke-direct {v4}, Lcom/google/android/gms/vision/Frame$Builder;-><init>()V

    iget-object v5, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;

    iget-object v6, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    .line 1188
    invoke-static {v6}, Linfo/androidhive/barcode/camera/CameraSource;->access$2300(Linfo/androidhive/barcode/camera/CameraSource;)Lcom/google/android/gms/common/images/Size;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/android/gms/common/images/Size;->getWidth()I

    move-result v6

    iget-object v7, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    .line 1189
    invoke-static {v7}, Linfo/androidhive/barcode/camera/CameraSource;->access$2300(Linfo/androidhive/barcode/camera/CameraSource;)Lcom/google/android/gms/common/images/Size;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/android/gms/common/images/Size;->getHeight()I

    move-result v7

    const/16 v8, 0x11

    .line 1188
    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/google/android/gms/vision/Frame$Builder;->setImageData(Ljava/nio/ByteBuffer;III)Lcom/google/android/gms/vision/Frame$Builder;

    move-result-object v4

    iget v5, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameId:I

    .line 1190
    invoke-virtual {v4, v5}, Lcom/google/android/gms/vision/Frame$Builder;->setId(I)Lcom/google/android/gms/vision/Frame$Builder;

    move-result-object v4

    iget-wide v5, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingTimeMillis:J

    .line 1191
    invoke-virtual {v4, v5, v6}, Lcom/google/android/gms/vision/Frame$Builder;->setTimestampMillis(J)Lcom/google/android/gms/vision/Frame$Builder;

    move-result-object v4

    iget-object v5, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    .line 1192
    invoke-static {v5}, Linfo/androidhive/barcode/camera/CameraSource;->access$2200(Linfo/androidhive/barcode/camera/CameraSource;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/google/android/gms/vision/Frame$Builder;->setRotation(I)Lcom/google/android/gms/vision/Frame$Builder;

    move-result-object v4

    .line 1193
    invoke-virtual {v4}, Lcom/google/android/gms/vision/Frame$Builder;->build()Lcom/google/android/gms/vision/Frame;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 1198
    .local v1, "outputFrame":Lcom/google/android/gms/vision/Frame;
    :try_start_3
    iget-object v2, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1199
    .local v2, "data":Ljava/nio/ByteBuffer;
    :try_start_4
    iput-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;

    .line 1200
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1207
    :try_start_5
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mDetector:Lcom/google/android/gms/vision/Detector;

    invoke-virtual {v3, v1}, Lcom/google/android/gms/vision/Detector;->receiveFrame(Lcom/google/android/gms/vision/Frame;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1211
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v3}, Linfo/androidhive/barcode/camera/CameraSource;->access$1800(Linfo/androidhive/barcode/camera/CameraSource;)Landroid/hardware/Camera;

    move-result-object v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 1212
    :goto_2
    goto :goto_3

    .line 1208
    :catchall_0
    move-exception v3

    .line 1209
    .local v3, "t":Ljava/lang/Throwable;
    :try_start_6
    const-string v4, "OpenCameraSource"

    const-string v5, "Exception thrown from receiver."

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1211
    nop

    .end local v3    # "t":Ljava/lang/Throwable;
    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v3}, Linfo/androidhive/barcode/camera/CameraSource;->access$1800(Linfo/androidhive/barcode/camera/CameraSource;)Landroid/hardware/Camera;

    move-result-object v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    goto :goto_2

    :goto_3
    goto/16 :goto_0

    :catchall_1
    move-exception v0

    iget-object v3, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v3}, Linfo/androidhive/barcode/camera/CameraSource;->access$1800(Linfo/androidhive/barcode/camera/CameraSource;)Landroid/hardware/Camera;

    move-result-object v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    throw v0

    .line 1200
    .end local v2    # "data":Ljava/nio/ByteBuffer;
    :catchall_2
    move-exception v0

    .restart local v2    # "data":Ljava/nio/ByteBuffer;
    goto :goto_4

    .end local v1    # "outputFrame":Lcom/google/android/gms/vision/Frame;
    .end local v2    # "data":Ljava/nio/ByteBuffer;
    :catchall_3
    move-exception v0

    .restart local v1    # "outputFrame":Lcom/google/android/gms/vision/Frame;
    .restart local v2    # "data":Ljava/nio/ByteBuffer;
    :goto_4
    :try_start_7
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_4
.end method

.method setActive(Z)V
    .locals 2
    .param p1, "active"    # Z

    .line 1111
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1112
    :try_start_0
    iput-boolean p1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mActive:Z

    .line 1113
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1114
    monitor-exit v0

    .line 1115
    return-void

    .line 1114
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method setNextFrame([BLandroid/hardware/Camera;)V
    .locals 5
    .param p1, "data"    # [B
    .param p2, "camera"    # Landroid/hardware/Camera;

    .line 1123
    iget-object v0, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1124
    :try_start_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_0

    .line 1125
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 1126
    const/4 v1, 0x0

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;

    .line 1129
    :cond_0
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v1}, Linfo/androidhive/barcode/camera/CameraSource;->access$2100(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1130
    const-string v1, "OpenCameraSource"

    const-string v2, "Skipping frame.  Could not find ByteBuffer associated with the image data from the camera."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    monitor-exit v0

    return-void

    .line 1138
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mStartTimeMillis:J

    sub-long/2addr v1, v3

    iput-wide v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingTimeMillis:J

    .line 1139
    iget v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameId:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameId:I

    .line 1140
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->this$0:Linfo/androidhive/barcode/camera/CameraSource;

    invoke-static {v1}, Linfo/androidhive/barcode/camera/CameraSource;->access$2100(Linfo/androidhive/barcode/camera/CameraSource;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    iput-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mPendingFrameData:Ljava/nio/ByteBuffer;

    .line 1143
    iget-object v1, p0, Linfo/androidhive/barcode/camera/CameraSource$FrameProcessingRunnable;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1144
    monitor-exit v0

    .line 1145
    return-void

    .line 1144
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
