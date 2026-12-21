.class public Lcom/moviecine/movieid/ui/MainActivity$e;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/ui/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/ui/MainActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/MainActivity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/MainActivity$e;->b:Lcom/moviecine/movieid/ui/MainActivity;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    return-void
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    const-string/jumbo p1, "wangyi"

    .line 4
    .line 5
    const-string v0, "mUpnpServiceConnection onServiceConnected"

    .line 6
    .line 7
    .line 8
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    check-cast p2, Lcom/moviecine/movieid/androidupnp/service/ClingUpnpService$a;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p2}, Lcom/moviecine/movieid/androidupnp/service/ClingUpnpService$a;->b()Lcom/moviecine/movieid/androidupnp/service/ClingUpnpService;

    .line 14
    move-result-object p1

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lw8/a;->c()Lw8/a;

    .line 18
    move-result-object p2

    .line 19
    .line 20
    .line 21
    invoke-virtual {p2, p1}, Lw8/a;->i(Lcom/moviecine/movieid/androidupnp/service/ClingUpnpService;)V

    .line 22
    .line 23
    new-instance p1, Lw8/b;

    .line 24
    .line 25
    .line 26
    invoke-direct {p1}, Lw8/b;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2, p1}, Lw8/a;->h(Lw8/c;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p2}, Lw8/a;->d()Lon/c;

    .line 33
    move-result-object p1

    .line 34
    .line 35
    sget-object v0, Lcom/moviecine/movieid/ui/MainActivity;->mBrowseRegistryListener:Lv8/a;

    .line 36
    .line 37
    .line 38
    invoke-interface {p1, v0}, Lon/c;->s(Lon/g;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p2}, Lw8/a;->g()V

    .line 42
    return-void
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    const-string/jumbo p1, "wangyi"

    .line 4
    .line 5
    const-string v0, "mUpnpServiceConnection onServiceDisconnected"

    .line 6
    .line 7
    .line 8
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lw8/a;->c()Lw8/a;

    .line 12
    move-result-object p1

    .line 13
    const/4 v0, 0x0

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, v0}, Lw8/a;->i(Lcom/moviecine/movieid/androidupnp/service/ClingUpnpService;)V

    .line 17
    return-void
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method
