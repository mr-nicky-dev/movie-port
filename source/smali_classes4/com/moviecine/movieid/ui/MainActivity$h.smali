.class public final Lcom/moviecine/movieid/ui/MainActivity$h;
.super Landroid/os/Handler;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/ui/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "h"
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/MainActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/moviecine/movieid/ui/MainActivity$h;->a:Lcom/moviecine/movieid/ui/MainActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/moviecine/movieid/ui/MainActivity;Lcom/moviecine/movieid/ui/MainActivity$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/MainActivity$h;-><init>(Lcom/moviecine/movieid/ui/MainActivity;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 4
    .line 5
    iget p1, p1, Landroid/os/Message;->what:I

    .line 6
    .line 7
    .line 8
    const-string/jumbo v0, "wangyi"

    .line 9
    .line 10
    .line 11
    packed-switch p1, :pswitch_data_0

    .line 12
    goto :goto_0

    .line 13
    .line 14
    :pswitch_0
    const-string p1, "Execute ERROR_ACTION"

    .line 15
    .line 16
    .line 17
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    goto :goto_0

    .line 19
    .line 20
    :pswitch_1
    const-string p1, "Execute TRANSITIONING_ACTION"

    .line 21
    .line 22
    .line 23
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    goto :goto_0

    .line 25
    .line 26
    :pswitch_2
    const-string p1, "Execute STOP_ACTION"

    .line 27
    .line 28
    .line 29
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    sget-object p1, Lcom/moviecine/movieid/ui/MainActivity;->mClingPlayControl:Ls8/a;

    .line 32
    const/4 v0, 0x3

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Ls8/a;->a(I)V

    .line 36
    .line 37
    iget-object p1, p0, Lcom/moviecine/movieid/ui/MainActivity$h;->a:Lcom/moviecine/movieid/ui/MainActivity;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Lcom/moviecine/movieid/ui/MainActivity;->destroy()V

    .line 41
    goto :goto_0

    .line 42
    .line 43
    :pswitch_3
    const-string p1, "Execute PAUSE_ACTION"

    .line 44
    .line 45
    .line 46
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    sget-object p1, Lcom/moviecine/movieid/ui/MainActivity;->mClingPlayControl:Ls8/a;

    .line 49
    const/4 v0, 0x2

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, v0}, Ls8/a;->a(I)V

    .line 53
    goto :goto_0

    .line 54
    .line 55
    :pswitch_4
    const-string p1, "Execute PLAY_ACTION"

    .line 56
    .line 57
    .line 58
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    .line 60
    sget-object p1, Lcom/moviecine/movieid/ui/MainActivity;->mClingPlayControl:Ls8/a;

    .line 61
    const/4 v0, 0x1

    .line 62
    .line 63
    .line 64
    invoke-virtual {p1, v0}, Ls8/a;->a(I)V

    .line 65
    :goto_0
    return-void

    .line 66
    nop

    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    :pswitch_data_0
    .packed-switch 0xa1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
.end method
