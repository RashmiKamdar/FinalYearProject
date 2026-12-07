.class public Lcom/ankit/library_management/NetConnectivityCheck;
.super Ljava/lang/Object;
.source "NetConnectivityCheck.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isNetworkAvailable(Landroid/app/Activity;)Z
    .locals 6
    .param p0, "activity"    # Landroid/app/Activity;

    .line 10
    nop

    .line 11
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 12
    .local v0, "connectivity":Landroid/net/ConnectivityManager;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 13
    return v1

    .line 15
    :cond_0
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworkInfo()[Landroid/net/NetworkInfo;

    move-result-object v2

    .line 16
    .local v2, "info":[Landroid/net/NetworkInfo;
    if-eqz v2, :cond_2

    .line 17
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_2

    .line 18
    aget-object v4, v2, v3

    invoke-virtual {v4}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v4

    sget-object v5, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-ne v4, v5, :cond_1

    .line 19
    const/4 v1, 0x1

    return v1

    .line 17
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 24
    .end local v2    # "info":[Landroid/net/NetworkInfo;
    .end local v3    # "i":I
    :cond_2
    return v1
.end method
