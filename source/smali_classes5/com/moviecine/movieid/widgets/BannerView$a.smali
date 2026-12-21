.class public Lcom/moviecine/movieid/widgets/BannerView$a;
.super Landroid/os/Handler;
.source "BannerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/widgets/BannerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/widgets/BannerView;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/BannerView;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/BannerView$a;->a:Lcom/moviecine/movieid/widgets/BannerView;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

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
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 4
    .line 5
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/BannerView$a;->a:Lcom/moviecine/movieid/widgets/BannerView;

    .line 6
    .line 7
    .line 8
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/BannerView;->c(Lcom/moviecine/movieid/widgets/BannerView;)Landroidx/viewpager/widget/ViewPager;

    .line 9
    move-result-object p1

    .line 10
    .line 11
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/BannerView$a;->a:Lcom/moviecine/movieid/widgets/BannerView;

    .line 12
    .line 13
    .line 14
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/BannerView;->a(Lcom/moviecine/movieid/widgets/BannerView;)I

    .line 15
    move-result v0

    .line 16
    const/4 v1, 0x1

    .line 17
    add-int/2addr v0, v1

    .line 18
    .line 19
    iget-object v2, p0, Lcom/moviecine/movieid/widgets/BannerView$a;->a:Lcom/moviecine/movieid/widgets/BannerView;

    .line 20
    .line 21
    .line 22
    invoke-static {v2}, Lcom/moviecine/movieid/widgets/BannerView;->b(Lcom/moviecine/movieid/widgets/BannerView;)Ljava/util/ArrayList;

    .line 23
    move-result-object v2

    .line 24
    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 27
    move-result v2

    .line 28
    rem-int/2addr v0, v2

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1, v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 32
    return-void
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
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
