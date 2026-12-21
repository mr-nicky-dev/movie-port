.class public Lcom/moviecine/movieid/widgets/dialog/f$a;
.super Ljava/lang/Object;
.source "VideoDetailSetMorePop.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/f;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Landroid/content/Context;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;Lcom/moviecine/movieid/widgets/dialog/c;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/widgets/dialog/f;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/f;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/f$a;->b:Lcom/moviecine/movieid/widgets/dialog/f;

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
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/f$a;->b:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 3
    .line 4
    .line 5
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/f;->b(Lcom/moviecine/movieid/widgets/dialog/f;)Landroid/media/AudioManager;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    iget-object p3, p0, Lcom/moviecine/movieid/widgets/dialog/f$a;->b:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 9
    .line 10
    .line 11
    invoke-static {p3}, Lcom/moviecine/movieid/widgets/dialog/f;->a(Lcom/moviecine/movieid/widgets/dialog/f;)I

    .line 12
    move-result p3

    .line 13
    mul-int/2addr p2, p3

    .line 14
    .line 15
    div-int/lit8 p2, p2, 0x64

    .line 16
    const/4 p3, 0x3

    .line 17
    const/4 v0, 0x4

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, p3, p2, v0}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 21
    return-void
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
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
    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
