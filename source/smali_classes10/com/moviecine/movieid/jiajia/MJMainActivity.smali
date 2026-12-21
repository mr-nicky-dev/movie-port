.class public Lcom/moviecine/movieid/jiajia/MJMainActivity;
.super Lcom/moviecine/movieid/basecommon/ui/BarActivity;
.source "MJMainActivity.java"


# instance fields
.field public j:Lwh/a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/moviecine/movieid/basecommon/ui/BarActivity;-><init>()V

    .line 4
    return-void
    .line 5
    .line 6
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
.end method

.method public static synthetic l(Lcom/moviecine/movieid/jiajia/MJMainActivity;Ln9/c0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/jiajia/MJMainActivity;->n(Ln9/c0;)V

    return-void
.end method

.method private synthetic n(Ln9/c0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/moviecine/movieid/jiajia/MJMainActivity;->setDrawerHeaderAccount()V

    .line 4
    return-void
    .line 5
    .line 6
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
.method public m(Lwh/b;)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/jiajia/MJMainActivity;->j:Lwh/a;

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Lwh/a;

    .line 7
    .line 8
    .line 9
    invoke-direct {v0}, Lwh/a;-><init>()V

    .line 10
    .line 11
    iput-object v0, p0, Lcom/moviecine/movieid/jiajia/MJMainActivity;->j:Lwh/a;

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/jiajia/MJMainActivity;->j:Lwh/a;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p1}, Lwh/a;->a(Lwh/b;)Z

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

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/moviecine/movieid/basecommon/ui/BarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    const p1, 0x7f0d0030

    .line 7
    const/4 v0, 0x0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/basecommon/ui/BarActivity;->setContentView(IZ)V

    .line 11
    .line 12
    new-instance p1, Lwh/a;

    .line 13
    .line 14
    .line 15
    invoke-direct {p1}, Lwh/a;-><init>()V

    .line 16
    .line 17
    iput-object p1, p0, Lcom/moviecine/movieid/jiajia/MJMainActivity;->j:Lwh/a;

    .line 18
    .line 19
    .line 20
    invoke-static {p0}, Lql/n;->a(Landroid/app/Activity;)V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 24
    move-result-object p1

    .line 25
    .line 26
    const-class v0, Ln9/c0;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v0}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 30
    move-result-object p1

    .line 31
    .line 32
    new-instance v0, Li9/a;

    .line 33
    .line 34
    .line 35
    invoke-direct {v0, p0}, Li9/a;-><init>(Lcom/moviecine/movieid/jiajia/MJMainActivity;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1, v0}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 39
    move-result-object p1

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/jiajia/MJMainActivity;->m(Lwh/b;)V

    .line 43
    return-void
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
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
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
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
.end method

.method public onDestroy()V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/basecommon/ui/BarActivity;->onDestroy()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/jiajia/MJMainActivity;->j:Lwh/a;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Lwh/a;->dispose()V

    .line 9
    return-void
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
.end method

.method public setDrawerHeaderAccount()V
    .locals 0

    return-void
.end method
