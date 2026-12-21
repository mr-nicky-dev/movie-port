.class public Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;
.super Ljava/lang/Object;
.source "VideoPlayDetailActivity.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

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
.method public a(Ljava/lang/String;)V
    .locals 7

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V

    .line 18
    .line 19
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 20
    .line 21
    .line 22
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 23
    move-result-object v0

    .line 24
    move-object v1, v0

    .line 25
    .line 26
    check-cast v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 27
    .line 28
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 29
    .line 30
    .line 31
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 32
    move-result v2

    .line 33
    .line 34
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 35
    .line 36
    .line 37
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 38
    move-result v3

    .line 39
    .line 40
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 41
    .line 42
    .line 43
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 44
    move-result-object v0

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Lt/a;->z()J

    .line 48
    move-result-wide v5

    .line 49
    move-object v4, p1

    .line 50
    .line 51
    .line 52
    invoke-virtual/range {v1 .. v6}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->a0(IILjava/lang/String;J)V

    .line 53
    :cond_0
    return-void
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
