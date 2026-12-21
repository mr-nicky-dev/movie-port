.class public Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;
.super Lcom/moviecine/movieid/app/BaseActivity;
.source "VideoPlayDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/moviecine/movieid/app/BaseActivity<",
        "Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;",
        "Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;",
        ">;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# instance fields
.field public A:I

.field public A0:Landroid/widget/FrameLayout;

.field public B:I

.field public B0:Landroid/widget/PopupWindow;

.field public C:I

.field public C0:Ljava/lang/String;

.field public D:I

.field public D0:Ljava/lang/String;

.field public E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

.field public E0:Landroid/widget/ImageView;

.field public F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

.field public F0:Landroid/widget/ImageView;

.field public G:Lja/c;

.field public G0:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

.field public H:Lja/h;

.field public H0:Ltk/f;

.field public I:Lia/c;

.field public I0:Lxk/a;

.field public J:Landroid/widget/LinearLayout;

.field public J0:Landroid/os/Handler;

.field public K:Landroid/widget/LinearLayout;

.field public K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

.field public L:Landroid/widget/LinearLayout;

.field public L0:Landroid/widget/TextView;

.field public M:Landroid/widget/ImageView;

.field public M0:Landroid/widget/TextView;

.field public N:Landroid/widget/ImageView;

.field public N0:Landroid/widget/LinearLayout;

.field public O:Landroid/widget/ImageView;

.field public O0:Landroid/widget/LinearLayout;

.field public P:Landroid/widget/ImageView;

.field public P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

.field public Q:Landroid/widget/ImageView;

.field public Q0:Lcom/moviecine/movieid/widgets/dialog/a;

.field public R:Landroid/widget/ImageView;

.field public R0:Z

.field public S:Landroid/widget/ImageView;

.field public S0:Lx/l;

.field public T:Landroid/widget/ImageView;

.field public T0:Lja/d;

.field public U:Landroid/widget/ImageView;

.field public V:Landroid/widget/ProgressBar;

.field public W:Landroid/widget/ProgressBar;

.field public X:Landroid/widget/ImageView;

.field public Y:Landroid/widget/TextView;

.field public Z:Landroid/widget/TextView;

.field public a0:Landroid/widget/TextView;

.field public b0:Landroid/widget/TextView;

.field public c0:Landroid/widget/TextView;

.field public d0:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public e0:Landroid/widget/RelativeLayout;

.field public f0:Landroid/widget/RelativeLayout;

.field public g0:Landroidx/appcompat/widget/AppCompatTextView;

.field public h:Lt/a;

.field public h0:Landroid/media/AudioManager;

.field public i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

.field public i0:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

.field public j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/VideoBean;",
            ">;"
        }
    .end annotation
.end field

.field public j0:Lcom/moviecine/movieid/ui/homecontent/videodetail/TvAndComicAdapter;

.field public k:Lwa/j;

.field public k0:Lcom/moviecine/movieid/ui/homecontent/videodetail/VarietyAdapter;

.field public l:Lcom/moviecine/movieid/widgets/dialog/k;

.field public l0:Landroid/widget/RelativeLayout;

.field public m:Lcom/moviecine/movieid/widgets/dialog/i;

.field public m0:Landroid/widget/PopupWindow;

.field public n:Lcom/moviecine/movieid/widgets/dialog/g;

.field public n0:Lcom/moviecine/movieid/databinding/PopLayoutVideoCommentItemBinding;

.field public o:Lcom/moviecine/movieid/widgets/dialog/b;

.field public o0:Z

.field public p:Lcom/moviecine/movieid/widgets/dialog/f;

.field public p0:J

.field public q:Lcom/moviecine/movieid/widgets/dialog/c;

.field public q0:Z

.field public r:Lcom/moviecine/movieid/widgets/dialog/m;

.field public r0:Lcom/moviecine/movieid/netbean/VideoShareDataEntry;

.field public s:Lcom/moviecine/movieid/widgets/dialog/d;

.field public s0:Lwa/d;

.field public sendDanmaku:Z

.field public t:Lcom/moviecine/movieid/widgets/dialog/e;

.field public t0:Lwa/g;

.field public u:Lcom/moviecine/movieid/widgets/dialog/h;

.field public u0:Lha/d0;

.field public v:Lcom/moviecine/movieid/widgets/dialog/j;

.field public v0:Landroid/app/Dialog;

.field public w:Lcom/moviecine/movieid/widgets/dialog/l;

.field public w0:Landroid/app/Dialog;

.field public x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

.field public x0:Lcom/moviecine/movieid/databinding/DialogClingOpenFloatBinding;

.field public y:Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

.field public y0:Z

.field public z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

.field public z0:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/moviecine/movieid/app/BaseActivity;-><init>()V

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    .line 8
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 11
    const/4 v0, 0x0

    .line 12
    .line 13
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 14
    .line 15
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D:I

    .line 16
    .line 17
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0:Z

    .line 18
    .line 19
    .line 20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 21
    move-result-wide v1

    .line 22
    .line 23
    iput-wide v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 24
    .line 25
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q0:Z

    .line 26
    const/4 v1, 0x0

    .line 27
    .line 28
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 29
    .line 30
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x0:Lcom/moviecine/movieid/databinding/DialogClingOpenFloatBinding;

    .line 31
    .line 32
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y0:Z

    .line 33
    .line 34
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z0:Z

    .line 35
    .line 36
    const-string v2, ""

    .line 37
    .line 38
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C0:Ljava/lang/String;

    .line 39
    .line 40
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0:Ljava/lang/String;

    .line 41
    .line 42
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->sendDanmaku:Z

    .line 43
    .line 44
    new-instance v2, Landroid/os/Handler;

    .line 45
    .line 46
    .line 47
    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    .line 48
    .line 49
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 50
    .line 51
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 52
    .line 53
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 54
    .line 55
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R0:Z

    .line 56
    return-void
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
.end method

.method public static synthetic A(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic A0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Z)Z
    .locals 0

    .line 1
    .line 2
    iput-boolean p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z0:Z

    .line 3
    return p1
    .line 4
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
.end method

.method private synthetic A1(Ljava/lang/Void;)V
    .locals 2

    .line 1
    .line 2
    new-instance p1, Landroid/os/Bundle;

    .line 3
    .line 4
    .line 5
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 6
    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lha/l0;->E()Ljava/lang/String;

    .line 14
    move-result-object v1

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "?vod_id="

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 28
    move-result v1

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v1, "&collection="

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    move-result-object v0

    .line 46
    .line 47
    .line 48
    const-string/jumbo v1, "web_url"

    .line 49
    .line 50
    .line 51
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 55
    move-result-object v0

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 59
    move-result-object v0

    .line 60
    .line 61
    .line 62
    const v1, 0x7f1202fb

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 66
    move-result-object v0

    .line 67
    .line 68
    .line 69
    const-string/jumbo v1, "web_title"

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    .line 74
    const-class v0, Lcom/moviecine/movieid/ui/web/WebActivity;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0, v0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 78
    return-void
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

.method public static synthetic B(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t1(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic B0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic B1(Ljava/lang/Integer;)V
    .locals 0

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0:Lwa/d;

    .line 3
    .line 4
    iget-object p1, p1, Lwa/d;->d:Landroid/graphics/drawable/AnimationDrawable;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 8
    .line 9
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0:Lwa/d;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 13
    return-void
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

.method public static synthetic C(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->c2(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic C0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic C1(Ljava/lang/Void;)V
    .locals 9

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    if-eqz p1, :cond_4

    .line 5
    .line 6
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 7
    .line 8
    if-eqz p1, :cond_4

    .line 9
    .line 10
    .line 11
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 12
    move-result p1

    .line 13
    .line 14
    if-lez p1, :cond_4

    .line 15
    .line 16
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 20
    move-result p1

    .line 21
    const/4 v0, 0x2

    .line 22
    .line 23
    if-eq p1, v0, :cond_3

    .line 24
    .line 25
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 29
    move-result p1

    .line 30
    const/4 v0, 0x4

    .line 31
    .line 32
    if-ne p1, v0, :cond_0

    .line 33
    .line 34
    goto/16 :goto_0

    .line 35
    .line 36
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 40
    move-result p1

    .line 41
    const/4 v0, 0x3

    .line 42
    .line 43
    if-ne p1, v0, :cond_1

    .line 44
    .line 45
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/j;

    .line 46
    .line 47
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 48
    .line 49
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getCoverUrl()Ljava/lang/String;

    .line 53
    move-result-object v5

    .line 54
    .line 55
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 56
    .line 57
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 58
    .line 59
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 63
    move-result-object v0

    .line 64
    .line 65
    check-cast v0, Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 69
    move-result v6

    .line 70
    .line 71
    iget-object v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 72
    .line 73
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 74
    move-object v8, v0

    .line 75
    .line 76
    check-cast v8, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 77
    move-object v1, p1

    .line 78
    move-object v2, p0

    .line 79
    move-object v3, p0

    .line 80
    .line 81
    .line 82
    invoke-direct/range {v1 .. v8}, Lcom/moviecine/movieid/widgets/dialog/j;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/lang/String;ILcom/moviecine/movieid/netbean/RecommandVideosEntity;Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;)V

    .line 83
    .line 84
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v:Lcom/moviecine/movieid/widgets/dialog/j;

    .line 85
    .line 86
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 87
    .line 88
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 89
    .line 90
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/j;->showAsDropDown(Landroid/view/View;)V

    .line 94
    goto :goto_1

    .line 95
    .line 96
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 100
    move-result p1

    .line 101
    const/4 v0, 0x1

    .line 102
    .line 103
    if-eq p1, v0, :cond_2

    .line 104
    .line 105
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 109
    move-result p1

    .line 110
    .line 111
    const/16 v0, 0x1f

    .line 112
    .line 113
    if-ne p1, v0, :cond_4

    .line 114
    .line 115
    :cond_2
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/l;

    .line 116
    .line 117
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 118
    .line 119
    iget-object v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 120
    .line 121
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 122
    move-object v6, v0

    .line 123
    .line 124
    check-cast v6, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 125
    move-object v1, p1

    .line 126
    move-object v2, p0

    .line 127
    move-object v3, p0

    .line 128
    .line 129
    .line 130
    invoke-direct/range {v1 .. v6}, Lcom/moviecine/movieid/widgets/dialog/l;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;)V

    .line 131
    .line 132
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w:Lcom/moviecine/movieid/widgets/dialog/l;

    .line 133
    .line 134
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 135
    .line 136
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 137
    .line 138
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 139
    .line 140
    .line 141
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/l;->showAsDropDown(Landroid/view/View;)V

    .line 142
    goto :goto_1

    .line 143
    .line 144
    :cond_3
    :goto_0
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/h;

    .line 145
    .line 146
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 147
    .line 148
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 149
    .line 150
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 151
    .line 152
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 156
    move-result-object v0

    .line 157
    .line 158
    check-cast v0, Ljava/lang/Integer;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 162
    move-result v5

    .line 163
    .line 164
    iget-object v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 165
    .line 166
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 167
    move-object v7, v0

    .line 168
    .line 169
    check-cast v7, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 170
    move-object v1, p1

    .line 171
    move-object v2, p0

    .line 172
    move-object v3, p0

    .line 173
    .line 174
    .line 175
    invoke-direct/range {v1 .. v7}, Lcom/moviecine/movieid/widgets/dialog/h;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;ILcom/moviecine/movieid/netbean/RecommandVideosEntity;Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;)V

    .line 176
    .line 177
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u:Lcom/moviecine/movieid/widgets/dialog/h;

    .line 178
    .line 179
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 180
    .line 181
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 182
    .line 183
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 184
    .line 185
    .line 186
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/h;->showAsDropDown(Landroid/view/View;)V

    .line 187
    :cond_4
    :goto_1
    return-void
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
.end method

.method public static synthetic D(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic D0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic D1(Ljava/lang/Void;)V
    .locals 2

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->C:Landroidx/databinding/ObservableField;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    check-cast p1, Ljava/lang/Boolean;

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 16
    move-result p1

    .line 17
    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 21
    .line 22
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 23
    .line 24
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->C:Landroidx/databinding/ObservableField;

    .line 25
    .line 26
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 30
    .line 31
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 32
    .line 33
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 34
    .line 35
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->B:Landroidx/databinding/ObservableField;

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    .line 39
    move-result-object v0

    .line 40
    .line 41
    .line 42
    const v1, 0x7f0802f7

    .line 43
    .line 44
    .line 45
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 46
    move-result-object v0

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 50
    .line 51
    new-instance p1, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;

    .line 52
    .line 53
    .line 54
    invoke-direct {p1}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;-><init>()V

    .line 55
    .line 56
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setId(I)V

    .line 60
    .line 61
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 65
    move-result v0

    .line 66
    .line 67
    .line 68
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setType_pid(I)V

    .line 69
    .line 70
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_pic()Ljava/lang/String;

    .line 74
    move-result-object v0

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setVod_pic(Ljava/lang/String;)V

    .line 78
    .line 79
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 83
    move-result-object v0

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setVod_name(Ljava/lang/String;)V

    .line 87
    .line 88
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 92
    move-result-object v0

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setVod_name(Ljava/lang/String;)V

    .line 96
    .line 97
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 98
    .line 99
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 100
    .line 101
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_id()I

    .line 105
    move-result v1

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0, p1, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->b1(Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;I)V

    .line 109
    goto :goto_0

    .line 110
    .line 111
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 112
    .line 113
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 114
    .line 115
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->C:Landroidx/databinding/ObservableField;

    .line 116
    .line 117
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 121
    .line 122
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 123
    .line 124
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 125
    .line 126
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->B:Landroidx/databinding/ObservableField;

    .line 127
    .line 128
    .line 129
    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    .line 130
    move-result-object v0

    .line 131
    .line 132
    .line 133
    const v1, 0x7f0802f6

    .line 134
    .line 135
    .line 136
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 137
    move-result-object v0

    .line 138
    .line 139
    .line 140
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 141
    .line 142
    new-instance p1, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;

    .line 143
    .line 144
    .line 145
    invoke-direct {p1}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;-><init>()V

    .line 146
    .line 147
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 148
    .line 149
    .line 150
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setId(I)V

    .line 151
    .line 152
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 156
    move-result v0

    .line 157
    .line 158
    .line 159
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setType_pid(I)V

    .line 160
    .line 161
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_pic()Ljava/lang/String;

    .line 165
    move-result-object v0

    .line 166
    .line 167
    .line 168
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setVod_pic(Ljava/lang/String;)V

    .line 169
    .line 170
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 171
    .line 172
    .line 173
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 174
    move-result-object v0

    .line 175
    .line 176
    .line 177
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setVod_name(Ljava/lang/String;)V

    .line 178
    .line 179
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 183
    move-result-object v0

    .line 184
    .line 185
    .line 186
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;->setVod_name(Ljava/lang/String;)V

    .line 187
    .line 188
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 189
    .line 190
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 191
    .line 192
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_id()I

    .line 196
    move-result v1

    .line 197
    .line 198
    .line 199
    invoke-virtual {v0, p1, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->a1(Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;I)V

    .line 200
    :goto_0
    return-void
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
.end method

.method public static synthetic E(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/e0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v1(Ln9/e0;)V

    return-void
.end method

.method public static synthetic E0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic E1(Ljava/lang/Void;)V
    .locals 7

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r0:Lcom/moviecine/movieid/netbean/VideoShareDataEntry;

    .line 3
    .line 4
    if-nez p1, :cond_0

    .line 5
    return-void

    .line 6
    .line 7
    .line 8
    :cond_0
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/VideoShareDataEntry;->getApp_share_url()Ljava/lang/String;

    .line 9
    move-result-object p1

    .line 10
    .line 11
    const-string v0, "inner=1"

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 15
    move-result p1

    .line 16
    .line 17
    if-eqz p1, :cond_1

    .line 18
    .line 19
    new-instance p1, Landroid/os/Bundle;

    .line 20
    .line 21
    .line 22
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    .line 33
    const v1, 0x7f120346

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 37
    move-result-object v0

    .line 38
    .line 39
    .line 40
    const-string/jumbo v1, "web_title"

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r0:Lcom/moviecine/movieid/netbean/VideoShareDataEntry;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoShareDataEntry;->getApp_share_url()Ljava/lang/String;

    .line 49
    move-result-object v0

    .line 50
    .line 51
    .line 52
    const-string/jumbo v1, "web_url"

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    .line 57
    const-class v0, Lcom/moviecine/movieid/ui/web/WebActivity;

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, v0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 61
    goto :goto_0

    .line 62
    .line 63
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y:Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

    .line 64
    .line 65
    if-nez p1, :cond_2

    .line 66
    .line 67
    new-instance p1, Lwa/d;

    .line 68
    .line 69
    .line 70
    invoke-direct {p1, p0}, Lwa/d;-><init>(Landroid/content/Context;)V

    .line 71
    .line 72
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0:Lwa/d;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 76
    move-result-object p1

    .line 77
    .line 78
    .line 79
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 80
    move-result-object p1

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    .line 84
    move-result v5

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 88
    move-result-object p1

    .line 89
    .line 90
    .line 91
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 92
    move-result-object p1

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1}, Landroid/view/Display;->getHeight()I

    .line 96
    move-result v6

    .line 97
    .line 98
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

    .line 99
    .line 100
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0:Lwa/d;

    .line 101
    .line 102
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 103
    .line 104
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r0:Lcom/moviecine/movieid/netbean/VideoShareDataEntry;

    .line 105
    move-object v0, p1

    .line 106
    move-object v1, p0

    .line 107
    .line 108
    .line 109
    invoke-direct/range {v0 .. v6}, Lcom/moviecine/movieid/widgets/dialog/ShareDialog;-><init>(Landroid/content/Context;Lwa/d;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Lcom/moviecine/movieid/netbean/VideoShareDataEntry;II)V

    .line 110
    .line 111
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y:Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

    .line 112
    .line 113
    :cond_2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y:Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

    .line 114
    .line 115
    .line 116
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 117
    :goto_0
    return-void
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
.end method

.method public static synthetic F(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->I1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic F0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic F1(Ljava/lang/Void;)V
    .locals 2

    .line 1
    .line 2
    new-instance p1, Lwa/g;

    .line 3
    .line 4
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 5
    .line 6
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 7
    .line 8
    .line 9
    invoke-direct {p1, p0, p0, v0, v1}, Lwa/g;-><init>(Landroid/content/Context;Landroid/app/Activity;II)V

    .line 10
    .line 11
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t0:Lwa/g;

    .line 12
    .line 13
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 14
    .line 15
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 16
    .line 17
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 18
    const/4 v1, 0x0

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 22
    return-void
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic G(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i2(J)V

    return-void
.end method

.method public static synthetic G0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;ZLjava/lang/String;JI)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-virtual/range {p0 .. p5}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j1(ZLjava/lang/String;JI)V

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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
.end method

.method private synthetic G1(Ln9/v;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ln9/v;->getType()I

    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    .line 7
    if-ne v0, v1, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 10
    .line 11
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Ln9/v;->a()Lm9/y0;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p1, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->L0(Lm9/y0;I)V

    .line 19
    goto :goto_0

    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 22
    .line 23
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Ln9/v;->a()Lm9/y0;

    .line 27
    move-result-object p1

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, p1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->N0(Lm9/y0;)V

    .line 31
    :goto_0
    return-void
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
.end method

.method public static synthetic H(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->U1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic H0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic H1(Landroid/view/View;)V
    .locals 0

    .line 1
    .line 2
    if-nez p1, :cond_0

    .line 3
    return-void

    .line 4
    .line 5
    .line 6
    :cond_0
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k2(Landroid/view/View;)V

    .line 7
    return-void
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

.method public static synthetic I(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic I0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic I1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m0:Landroid/widget/PopupWindow;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 8
    :cond_0
    return-void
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

.method public static synthetic J(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q1(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic J0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic J1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->t:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->n()Lpb/f;

    .line 10
    return-void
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

.method public static synthetic K(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic K0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic K1(Ljava/lang/Void;)V
    .locals 2

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 5
    .line 6
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 7
    const/4 v1, 0x1

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1, v1, v0}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->M0(ZI)V

    .line 11
    return-void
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

.method public static synthetic L(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic L0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic L1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->z()I

    .line 4
    move-result p1

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    const-class p1, Lcom/moviecine/movieid/ui/login/LoginActivity;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;)V

    .line 12
    :cond_0
    return-void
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

.method public static synthetic M(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p1(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic M0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lx/l;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->S0:Lx/l;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic M1(Ln9/c0;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->P()Ljava/lang/String;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    .line 7
    invoke-static {p1}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 8
    move-result p1

    .line 9
    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lha/l0;->P()Ljava/lang/String;

    .line 14
    move-result-object v1

    .line 15
    .line 16
    .line 17
    const v2, 0x7f08024e

    .line 18
    .line 19
    .line 20
    const v3, 0x7f08024e

    .line 21
    .line 22
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 23
    .line 24
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 25
    .line 26
    iget-object v4, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->h:Lcom/moviecine/movieid/widgets/CircularImageView;

    .line 27
    const/4 v5, 0x0

    .line 28
    move-object v0, p0

    .line 29
    .line 30
    .line 31
    invoke-static/range {v0 .. v5}, Lya/c;->c(Landroid/content/Context;Ljava/lang/String;IILandroid/widget/ImageView;Z)V

    .line 32
    goto :goto_0

    .line 33
    .line 34
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 35
    .line 36
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 37
    .line 38
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->h:Lcom/moviecine/movieid/widgets/CircularImageView;

    .line 39
    .line 40
    .line 41
    const v0, 0x7f08024f

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/CircularImageView;->setImageResource(I)V

    .line 45
    :goto_0
    return-void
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

.method public static synthetic N(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic N0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lx/l;)Lx/l;
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->S0:Lx/l;

    .line 3
    return-object p1
    .line 4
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
.end method

.method private synthetic N1(Ljava/util/List;)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-interface {v0}, Ltk/f;->release()V

    .line 8
    const/4 v0, 0x0

    .line 9
    .line 10
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->initBarrage(Ljava/util/List;)V

    .line 14
    goto :goto_0

    .line 15
    .line 16
    .line 17
    :cond_0
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->initBarrage(Ljava/util/List;)V

    .line 18
    :goto_0
    return-void
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic O(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/v;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G1(Ln9/v;)V

    return-void
.end method

.method public static synthetic O0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic O1(Ljava/lang/String;)V
    .locals 10

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lt/a;->z()J

    .line 6
    move-result-wide v0

    .line 7
    .line 8
    const-wide/16 v2, 0x32

    .line 9
    .line 10
    add-long v7, v0, v2

    .line 11
    const/4 v5, 0x1

    .line 12
    const/4 v9, 0x2

    .line 13
    move-object v4, p0

    .line 14
    move-object v6, p1

    .line 15
    .line 16
    .line 17
    invoke-virtual/range {v4 .. v9}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j1(ZLjava/lang/String;JI)V

    .line 18
    return-void
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic P(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z1(Ln9/b;)V

    return-void
.end method

.method public static synthetic P0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;)Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 3
    return-object p1
    .line 4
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
.end method

.method private synthetic P1(Ljava/lang/Boolean;)V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 4
    move-result p1

    .line 5
    .line 6
    if-eqz p1, :cond_1

    .line 7
    const/4 p1, 0x1

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Lha/l0;->g0(I)V

    .line 11
    .line 12
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0:Landroid/app/Dialog;

    .line 13
    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 18
    .line 19
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 20
    .line 21
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$z;

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$z;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 25
    .line 26
    const-wide/16 v1, 0x12c

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 30
    goto :goto_0

    .line 31
    .line 32
    .line 33
    :cond_1
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 34
    move-result-object p1

    .line 35
    .line 36
    new-instance v0, Ln9/e;

    .line 37
    .line 38
    iget-boolean v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y0:Z

    .line 39
    const/4 v2, 0x0

    .line 40
    .line 41
    .line 42
    invoke-direct {v0, v1, v2}, Ln9/e;-><init>(ZZ)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v0}, Ldl/a;->b(Ljava/lang/Object;)V

    .line 46
    .line 47
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0:Landroid/app/Dialog;

    .line 48
    .line 49
    if-eqz p1, :cond_2

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 53
    :cond_2
    :goto_0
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

.method public static synthetic Q(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic Q0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/widgets/dialog/a;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic Q1(Ljava/lang/Boolean;)V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 4
    move-result p1

    .line 5
    .line 6
    if-eqz p1, :cond_1

    .line 7
    .line 8
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 14
    .line 15
    :cond_0
    new-instance p1, Landroid/content/Intent;

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 21
    .line 22
    const-string v1, "package:"

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 29
    move-result-object v1

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    move-result-object v0

    .line 37
    .line 38
    .line 39
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    .line 43
    .line 44
    .line 45
    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 46
    const/4 v0, 0x1

    .line 47
    .line 48
    .line 49
    invoke-static {p0, p1, v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->safedk_ComponentActivity_startActivityForResult_400537aeb948a6492f65a13e4d0b0824(Landroidx/activity/ComponentActivity;Landroid/content/Intent;I)V

    .line 50
    goto :goto_0

    .line 51
    .line 52
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 53
    .line 54
    if-eqz p1, :cond_2

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 58
    :cond_2
    :goto_0
    return-void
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

.method public static synthetic R(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h2(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic R0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lcom/moviecine/movieid/widgets/dialog/a;)Lcom/moviecine/movieid/widgets/dialog/a;
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 3
    return-object p1
    .line 4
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
.end method

.method private synthetic R1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->A:Lcom/ruffian/library/widget/RTextView;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l2(Landroid/view/View;)V

    .line 10
    return-void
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

.method public static synthetic S(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/g0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->S1(Ln9/g0;)V

    return-void
.end method

.method public static synthetic S0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic S1(Ln9/g0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->getInstance()Lcom/moviecine/movieid/db/VideoLookHistoryDao;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->queryItemHistory(I)Ljava/util/ArrayList;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 14
    move-result v0

    .line 15
    .line 16
    if-lez v0, :cond_0

    .line 17
    const/4 v0, 0x0

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 21
    move-result-object p1

    .line 22
    .line 23
    check-cast p1, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 24
    .line 25
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 26
    .line 27
    .line 28
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getSignInfo()V

    .line 29
    .line 30
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->b0:Landroid/widget/TextView;

    .line 31
    .line 32
    const/16 v0, 0x8

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 36
    .line 37
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->d0:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 41
    .line 42
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 43
    .line 44
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 45
    .line 46
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 50
    move-result p1

    .line 51
    .line 52
    if-eqz p1, :cond_1

    .line 53
    .line 54
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 55
    .line 56
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 57
    .line 58
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1, v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->e(I)V

    .line 62
    :cond_1
    return-void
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

.method public static synthetic T(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic T0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic T1(Ln9/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ln9/d;->a()Z

    .line 4
    move-result p1

    .line 5
    .line 6
    iput-boolean p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y0:Z

    .line 7
    const/4 p1, 0x1

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->toggleErrorCodeDialog(Z)V

    .line 11
    return-void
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

.method public static synthetic U(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic U0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M0:Landroid/widget/TextView;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic U1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->t:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->r()Lpb/f;

    .line 10
    return-void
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

.method public static synthetic V(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s1(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V

    return-void
.end method

.method public static synthetic V0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L0:Landroid/widget/TextView;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic V1(Ln9/e;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 10
    move-result v0

    .line 11
    .line 12
    if-eqz v0, :cond_2

    .line 13
    .line 14
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 15
    .line 16
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 17
    .line 18
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 19
    .line 20
    const/16 v1, 0x8

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->e(I)V

    .line 24
    .line 25
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 26
    .line 27
    if-eqz v0, :cond_2

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1}, Ln9/e;->a()Z

    .line 31
    move-result v0

    .line 32
    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Lt/a;->M()V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Ln9/e;->b()Z

    .line 42
    move-result p1

    .line 43
    .line 44
    if-nez p1, :cond_1

    .line 45
    .line 46
    .line 47
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 48
    move-result-wide v0

    .line 49
    .line 50
    iput-wide v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 51
    .line 52
    .line 53
    invoke-static {}, Lha/l0;->j()J

    .line 54
    move-result-wide v0

    .line 55
    .line 56
    .line 57
    invoke-static {v0, v1}, Lha/l0;->c1(J)V

    .line 58
    goto :goto_0

    .line 59
    .line 60
    .line 61
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 62
    .line 63
    .line 64
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->lookAdArrivalTime()V

    .line 65
    :cond_2
    return-void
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

.method public static synthetic W(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->b2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic W0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/netbean/RecommandVideosEntity;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic W1(Ln9/f;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 8
    :cond_0
    return-void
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

.method public static synthetic X(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/e;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->V1(Ln9/e;)V

    return-void
.end method

.method public static synthetic X0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic X1(Ln9/i;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getLeLinkVisibilty()Z

    .line 10
    move-result p1

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 15
    .line 16
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 17
    .line 18
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 19
    .line 20
    const/16 v0, 0x8

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setLeLinkState(I)V

    .line 24
    .line 25
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p1}, Lt/a;->U()V

    .line 29
    const/4 p1, 0x0

    .line 30
    .line 31
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 32
    .line 33
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 34
    :cond_0
    return-void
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

.method public static synthetic Y(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/a0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e2(Ln9/a0;)V

    return-void
.end method

.method public static synthetic Y0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->X:Landroid/widget/ImageView;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic Y1(Ln9/f0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ln9/f0;->a()Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    const/4 v0, 0x1

    .line 8
    .line 9
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z0:Z

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Ln9/f0;->a()Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 13
    move-result-object p1

    .line 14
    .line 15
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    .line 19
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 20
    :goto_0
    return-void
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic Z(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic Z0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic Z1(Ln9/b;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {p0}, Ls/e;->k(Landroid/content/Context;)Z

    .line 4
    move-result p1

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->LeLinkHorizalPop()V

    .line 10
    goto :goto_0

    .line 11
    .line 12
    .line 13
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->LelinkPop()V

    .line 14
    :goto_0
    return-void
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

.method public static synthetic a0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P1(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic a1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/widgets/dialog/m;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic a2(Lcom/moviecine/movieid/netbean/VideoShareDataEntry;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r0:Lcom/moviecine/movieid/netbean/VideoShareDataEntry;

    .line 3
    return-void
    .line 4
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

.method public static synthetic b0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/f;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->W1(Ln9/f;)V

    return-void
.end method

.method public static synthetic b1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic b2(Ljava/lang/String;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-static {p0, p1}, Lha/a;->a(Landroid/content/Context;Ljava/lang/String;)V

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

.method public static synthetic c0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u1(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic c1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic c2(Ljava/lang/Integer;)V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->insertHistory()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lha/e;->q()Z

    .line 7
    move-result v0

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    new-instance v0, Landroid/os/Bundle;

    .line 12
    .line 13
    .line 14
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 18
    move-result p1

    .line 19
    .line 20
    const-string v1, "id"

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 24
    .line 25
    iget p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D:I

    .line 26
    .line 27
    const-string v1, "language_type"

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 31
    .line 32
    const-class p1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 39
    :cond_0
    return-void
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

.method public static synthetic d0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N1(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic d1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic d2(Ljava/lang/Void;)V
    .locals 1

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->z:Lcom/moviecine/movieid/widgets/ObservableScrollView;

    .line 7
    .line 8
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$x;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$x;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 15
    return-void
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

.method public static synthetic e0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/i;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->X1(Ln9/i;)V

    return-void
.end method

.method public static synthetic e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic e2(Ln9/a0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    new-instance v0, Landroid/os/Bundle;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Ln9/a0;->a()I

    .line 9
    move-result p1

    .line 10
    .line 11
    const-string v1, "id"

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 15
    .line 16
    const-class p1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 23
    return-void
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic f0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->O1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic f1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic f2(Ljava/lang/Integer;)V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/e;->q()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Landroid/os/Bundle;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 12
    .line 13
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 14
    .line 15
    const-string v2, "id"

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 22
    move-result p1

    .line 23
    .line 24
    const-string v1, "language_type"

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 28
    .line 29
    const-class p1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 36
    :cond_0
    return-void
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

.method public static synthetic g0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B1(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic g1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->V:Landroid/widget/ProgressBar;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic g2(Ljava/lang/Integer;)V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/e;->q()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Landroid/os/Bundle;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 15
    move-result p1

    .line 16
    .line 17
    const-string v1, "id"

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 21
    .line 22
    const-class p1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 29
    :cond_0
    return-void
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
.end method

.method public static getDefaultDanmakuParser()Lxk/a;
    .locals 1

    .line 1
    .line 2
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$m;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$m;-><init>()V

    .line 6
    return-object v0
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

.method public static synthetic h0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/o;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x1(Ln9/o;)V

    return-void
.end method

.method public static synthetic h1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic h2(Ljava/lang/Integer;)V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/e;->q()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Landroid/os/Bundle;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 15
    move-result p1

    .line 16
    .line 17
    const-string v1, "id"

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 21
    const/4 p1, 0x1

    .line 22
    .line 23
    const-string v1, "flag"

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 27
    .line 28
    const-class p1, Lcom/moviecine/movieid/ui/channelcontent/SpecialDetailNewActivity;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 32
    :cond_0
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

.method public static synthetic i0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w1(Ln9/c;)V

    return-void
.end method

.method public static synthetic i1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->W:Landroid/widget/ProgressBar;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic i2(J)V
    .locals 11

    .line 1
    .line 2
    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 4
    move-result-wide v0

    .line 5
    .line 6
    iget-wide v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 7
    sub-long/2addr v0, v2

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lha/l0;->U()J

    .line 11
    move-result-wide v2

    .line 12
    add-long/2addr v0, v2

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lha/l0;->d()J

    .line 16
    move-result-wide v2

    .line 17
    .line 18
    const-wide/16 v4, 0x0

    .line 19
    .line 20
    cmp-long v2, v2, v4

    .line 21
    .line 22
    if-lez v2, :cond_0

    .line 23
    .line 24
    .line 25
    invoke-static {}, Lha/l0;->d()J

    .line 26
    move-result-wide v2

    .line 27
    goto :goto_0

    .line 28
    .line 29
    .line 30
    :cond_0
    const-wide/32 v2, 0x36ee80

    .line 31
    .line 32
    :goto_0
    cmp-long v0, v0, v2

    .line 33
    .line 34
    if-lez v0, :cond_2

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lha/l0;->F()I

    .line 38
    move-result v0

    .line 39
    .line 40
    .line 41
    invoke-static {}, Lha/l0;->A()I

    .line 42
    move-result v1

    .line 43
    .line 44
    if-ge v0, v1, :cond_2

    .line 45
    .line 46
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Lha/d0;->b()V

    .line 50
    const/4 v0, 0x0

    .line 51
    .line 52
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 53
    .line 54
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 55
    .line 56
    if-eqz v0, :cond_2

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 60
    move-result-object v0

    .line 61
    .line 62
    if-eqz v0, :cond_2

    .line 63
    .line 64
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Lt/a;->H()Z

    .line 68
    move-result v0

    .line 69
    .line 70
    if-eqz v0, :cond_2

    .line 71
    .line 72
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 73
    .line 74
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 75
    .line 76
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 80
    move-result v0

    .line 81
    .line 82
    if-nez v0, :cond_2

    .line 83
    .line 84
    .line 85
    invoke-static {}, Lha/l0;->h()I

    .line 86
    move-result v0

    .line 87
    const/4 v1, 0x1

    .line 88
    .line 89
    if-ne v0, v1, :cond_1

    .line 90
    const/4 v1, 0x0

    .line 91
    const/4 v2, 0x1

    .line 92
    const/4 v3, 0x0

    .line 93
    .line 94
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 95
    .line 96
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 97
    .line 98
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 99
    .line 100
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 101
    .line 102
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 103
    .line 104
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 105
    .line 106
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 107
    .line 108
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 109
    move-object v0, p0

    .line 110
    move-object v4, p0

    .line 111
    .line 112
    .line 113
    invoke-virtual/range {v0 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdCenterPlay(ZZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 114
    goto :goto_1

    .line 115
    :cond_1
    const/4 v1, 0x0

    .line 116
    const/4 v2, 0x1

    .line 117
    const/4 v3, 0x1

    .line 118
    .line 119
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 120
    .line 121
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 122
    .line 123
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 124
    .line 125
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 126
    .line 127
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 128
    .line 129
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 130
    .line 131
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 132
    .line 133
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 134
    move-object v0, p0

    .line 135
    move-object v4, p0

    .line 136
    .line 137
    .line 138
    invoke-virtual/range {v0 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdCenterPlay(ZZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 139
    :cond_2
    :goto_1
    return-void
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
.end method

.method public static synthetic j0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/c0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M1(Ln9/c0;)V

    return-void
.end method

.method public static synthetic k0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 3
    return p0
    .line 4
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

.method public static synthetic l0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D:I

    .line 3
    return p0
    .line 4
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

.method public static synthetic m0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l0:Landroid/widget/RelativeLayout;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic m1(Ljava/lang/Void;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->G()Ljava/lang/String;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    .line 7
    invoke-static {p1}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 8
    move-result p1

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 13
    .line 14
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->e0()V

    .line 18
    goto :goto_0

    .line 19
    .line 20
    :cond_0
    sget p1, Lcom/moviecine/movieid/app/AppApplication;->port:I

    .line 21
    .line 22
    const/16 v0, 0x1b58

    .line 23
    .line 24
    if-ge p1, v0, :cond_1

    .line 25
    .line 26
    .line 27
    invoke-static {}, Lcom/moviecine/movieid/app/AppApplication;->loadP2pSdk()V

    .line 28
    .line 29
    .line 30
    :cond_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getSignInfo()V

    .line 31
    :goto_0
    return-void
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
.end method

.method public static synthetic n(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->g2(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic n0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic n1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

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

.method public static synthetic o(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lcom/moviecine/movieid/netbean/VideoShareDataEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a2(Lcom/moviecine/movieid/netbean/VideoShareDataEntry;)V

    return-void
.end method

.method public static synthetic o0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/lang/String;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C0:Ljava/lang/String;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic o1(Ljava/lang/Void;)V
    .locals 2

    .line 1
    .line 2
    new-instance p1, Landroid/os/Bundle;

    .line 3
    .line 4
    .line 5
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 6
    .line 7
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 8
    .line 9
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 10
    .line 11
    iget v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->i:I

    .line 12
    .line 13
    const-string v1, "id"

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 17
    .line 18
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 19
    .line 20
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 21
    .line 22
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    check-cast v0, Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    const-string/jumbo v1, "uploadNickName"

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    .line 36
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 37
    .line 38
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 39
    .line 40
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 44
    move-result-object v0

    .line 45
    .line 46
    check-cast v0, Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    const-string/jumbo v1, "uploadHeadUrl"

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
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

.method public static synthetic p(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic p0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C0:Ljava/lang/String;

    .line 3
    return-object p1
    .line 4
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
.end method

.method private synthetic p1(Ljava/lang/Boolean;)V
    .locals 1

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k:Lwa/j;

    .line 3
    .line 4
    if-nez p1, :cond_0

    .line 5
    .line 6
    new-instance p1, Lwa/j;

    .line 7
    .line 8
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 9
    .line 10
    .line 11
    invoke-direct {p1, p0, p0, v0}, Lwa/j;-><init>(Landroid/app/Activity;Landroid/content/Context;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V

    .line 12
    .line 13
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k:Lwa/j;

    .line 14
    .line 15
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k:Lwa/j;

    .line 16
    .line 17
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 18
    .line 19
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 20
    .line 21
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1, v0}, Lwa/j;->showAsDropDown(Landroid/view/View;)V

    .line 25
    return-void
    .line 26
.end method

.method public static synthetic q(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic q0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/lang/String;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0:Ljava/lang/String;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic q1(Ljava/lang/Boolean;)V
    .locals 2

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/i;

    .line 7
    .line 8
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 11
    .line 12
    check-cast v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 13
    .line 14
    iget-object v1, v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 18
    move-result-object v1

    .line 19
    .line 20
    check-cast v1, Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 24
    move-result v1

    .line 25
    .line 26
    .line 27
    invoke-direct {p1, p0, v0, v1}, Lcom/moviecine/movieid/widgets/dialog/i;-><init>(Landroid/content/Context;Ljava/util/List;I)V

    .line 28
    .line 29
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m:Lcom/moviecine/movieid/widgets/dialog/i;

    .line 30
    .line 31
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 32
    .line 33
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 34
    .line 35
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/i;->showAsDropDown(Landroid/view/View;)V

    .line 39
    :cond_0
    return-void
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

.method public static synthetic r(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r1(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic r0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0:Ljava/lang/String;

    .line 3
    return-object p1
    .line 4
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
.end method

.method private synthetic r1(Ljava/lang/Boolean;)V
    .locals 6

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/k;

    .line 7
    .line 8
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getCoverUrl()Ljava/lang/String;

    .line 14
    move-result-object v3

    .line 15
    .line 16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 20
    move-result-object v4

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 23
    .line 24
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 25
    .line 26
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    check-cast v0, Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 36
    move-result v5

    .line 37
    move-object v0, p1

    .line 38
    move-object v1, p0

    .line 39
    .line 40
    .line 41
    invoke-direct/range {v0 .. v5}, Lcom/moviecine/movieid/widgets/dialog/k;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;I)V

    .line 42
    .line 43
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l:Lcom/moviecine/movieid/widgets/dialog/k;

    .line 44
    .line 45
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 46
    .line 47
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 48
    .line 49
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/k;->showAsDropDown(Landroid/view/View;)V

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

.method public static synthetic s(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/f0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Y1(Ln9/f0;)V

    return-void
.end method

.method public static synthetic s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic s1(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l1(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V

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

.method public static safedk_ComponentActivity_startActivityForResult_400537aeb948a6492f65a13e4d0b0824(Landroidx/activity/ComponentActivity;Landroid/content/Intent;I)V
    .locals 1
    .param p0, "p0"    # Landroidx/activity/ComponentActivity;
    .param p1, "p1"    # Landroid/content/Intent;
    .param p2, "p2"    # I

    const-string v0, "SafeDK-Special|SafeDK: Call> Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static synthetic t(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic t0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 3
    return p0
    .line 4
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

.method private synthetic t1(Ljava/lang/Integer;)V
    .locals 5

    .line 1
    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string/jumbo v1, "\u6253\u5f00\u67d0\u4e2a\u89c6\u9891\uff1a"

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    .line 21
    const-string/jumbo v1, "wangyi"

    .line 22
    .line 23
    .line 24
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 27
    .line 28
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 29
    .line 30
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getLeLinkVisibilty()Z

    .line 34
    move-result v0

    .line 35
    .line 36
    const/16 v1, 0x8

    .line 37
    .line 38
    if-eqz v0, :cond_0

    .line 39
    .line 40
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 41
    .line 42
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 43
    .line 44
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setLeLinkState(I)V

    .line 48
    .line 49
    .line 50
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 51
    move-result-object v0

    .line 52
    .line 53
    new-instance v2, Ln9/y;

    .line 54
    .line 55
    .line 56
    invoke-direct {v2}, Ln9/y;-><init>()V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, v2}, Ldl/a;->b(Ljava/lang/Object;)V

    .line 60
    .line 61
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 62
    const/4 v2, 0x0

    .line 63
    .line 64
    if-eqz v0, :cond_1

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 68
    .line 69
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 70
    .line 71
    .line 72
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 73
    move-result p1

    .line 74
    .line 75
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 76
    .line 77
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 78
    .line 79
    .line 80
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 81
    move-result-object p1

    .line 82
    .line 83
    check-cast p1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 87
    move-result p1

    .line 88
    .line 89
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 90
    .line 91
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1}, Lt/a;->S()V

    .line 95
    .line 96
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 97
    .line 98
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 99
    .line 100
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 101
    .line 102
    .line 103
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 104
    move-result-object v0

    .line 105
    .line 106
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 107
    .line 108
    .line 109
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 110
    move-result-object v0

    .line 111
    .line 112
    .line 113
    invoke-virtual {p1, v0}, Lt/a;->Z(Ljava/lang/String;)V

    .line 114
    .line 115
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 116
    .line 117
    if-eqz p1, :cond_2

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1}, Lcom/moviecine/movieid/dbtable/VideoSkipEntry;->getProgress_head()I

    .line 121
    move-result p1

    .line 122
    .line 123
    if-lez p1, :cond_2

    .line 124
    .line 125
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 126
    .line 127
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoSkipEntry;->getProgress_head()I

    .line 131
    move-result v0

    .line 132
    .line 133
    mul-int/lit16 v0, v0, 0x3e8

    .line 134
    int-to-long v3, v0

    .line 135
    .line 136
    .line 137
    invoke-virtual {p1, v3, v4}, Lt/a;->c0(J)V

    .line 138
    goto :goto_0

    .line 139
    .line 140
    :cond_2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 141
    .line 142
    const-wide/16 v3, 0x0

    .line 143
    .line 144
    .line 145
    invoke-virtual {p1, v3, v4}, Lt/a;->c0(J)V

    .line 146
    .line 147
    :goto_0
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 148
    .line 149
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 150
    .line 151
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 152
    .line 153
    .line 154
    invoke-virtual {p1, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->f(I)V

    .line 155
    .line 156
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 157
    .line 158
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 159
    .line 160
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 161
    .line 162
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 163
    .line 164
    .line 165
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 166
    move-result-object v0

    .line 167
    .line 168
    .line 169
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 170
    .line 171
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 172
    .line 173
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 174
    .line 175
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 176
    .line 177
    .line 178
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 179
    move-result v0

    .line 180
    .line 181
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 182
    .line 183
    .line 184
    invoke-virtual {p1, v0, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Y0(II)V

    .line 185
    .line 186
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 187
    .line 188
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 189
    .line 190
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 191
    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 196
    .line 197
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 201
    move-result-object v1

    .line 202
    .line 203
    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    .line 206
    const-string v1, " "

    .line 207
    .line 208
    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    .line 211
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 212
    .line 213
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 214
    .line 215
    .line 216
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 217
    move-result-object v1

    .line 218
    .line 219
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 223
    move-result-object v1

    .line 224
    .line 225
    .line 226
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 230
    move-result-object v0

    .line 231
    .line 232
    .line 233
    invoke-virtual {p1, v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setTitle(Ljava/lang/String;)V

    .line 234
    .line 235
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 236
    .line 237
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 238
    .line 239
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 240
    .line 241
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 242
    .line 243
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 244
    .line 245
    .line 246
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 247
    move-result-object v1

    .line 248
    .line 249
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 250
    .line 251
    .line 252
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 253
    move-result v1

    .line 254
    .line 255
    .line 256
    invoke-virtual {p1, v0, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->K0(II)V

    .line 257
    .line 258
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 259
    .line 260
    check-cast p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 261
    .line 262
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 263
    .line 264
    .line 265
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 266
    move-result p1

    .line 267
    .line 268
    if-nez p1, :cond_4

    .line 269
    .line 270
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 271
    .line 272
    if-eqz p1, :cond_3

    .line 273
    .line 274
    .line 275
    invoke-virtual {p1}, Lha/d0;->b()V

    .line 276
    .line 277
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 278
    .line 279
    .line 280
    :cond_3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->lookAdArrivalTime()V

    .line 281
    .line 282
    :cond_4
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 283
    const/4 v0, 0x1

    .line 284
    .line 285
    if-eqz p1, :cond_5

    .line 286
    .line 287
    .line 288
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->is_share()I

    .line 289
    move-result p1

    .line 290
    .line 291
    if-ne p1, v0, :cond_5

    .line 292
    .line 293
    .line 294
    invoke-static {}, Lha/l0;->I()I

    .line 295
    move-result p1

    .line 296
    .line 297
    if-ne p1, v0, :cond_5

    .line 298
    .line 299
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 300
    .line 301
    .line 302
    invoke-virtual {p1}, Lt/a;->h0()Lt/a;

    .line 303
    .line 304
    goto/16 :goto_2

    .line 305
    .line 306
    .line 307
    :cond_5
    invoke-static {}, Lha/e;->a()V

    .line 308
    .line 309
    .line 310
    invoke-static {}, Lha/l0;->x()Z

    .line 311
    move-result p1

    .line 312
    .line 313
    if-nez p1, :cond_c

    .line 314
    .line 315
    .line 316
    invoke-static {}, Lha/l0;->F()I

    .line 317
    move-result p1

    .line 318
    .line 319
    .line 320
    invoke-static {}, Lha/l0;->A()I

    .line 321
    move-result v1

    .line 322
    .line 323
    if-lt p1, v1, :cond_6

    .line 324
    goto :goto_1

    .line 325
    .line 326
    .line 327
    :cond_6
    invoke-static {}, Lcom/moviecine/movieid/db/VideoAdLookDao;->getInstance()Lcom/moviecine/movieid/db/VideoAdLookDao;

    .line 328
    move-result-object p1

    .line 329
    .line 330
    new-instance v1, Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 334
    .line 335
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 336
    .line 337
    .line 338
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 339
    .line 340
    const-string v2, ""

    .line 341
    .line 342
    .line 343
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    .line 345
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 346
    .line 347
    .line 348
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 349
    .line 350
    .line 351
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 352
    move-result-object v1

    .line 353
    .line 354
    .line 355
    invoke-virtual {p1, v1}, Lcom/moviecine/movieid/db/VideoAdLookDao;->isExist(Ljava/lang/String;)Z

    .line 356
    move-result p1

    .line 357
    .line 358
    if-eqz p1, :cond_9

    .line 359
    .line 360
    .line 361
    invoke-static {}, Lha/l0;->N()I

    .line 362
    move-result p1

    .line 363
    .line 364
    if-nez p1, :cond_7

    .line 365
    .line 366
    .line 367
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 368
    .line 369
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 370
    .line 371
    .line 372
    invoke-virtual {p1}, Lt/a;->h0()Lt/a;

    .line 373
    goto :goto_2

    .line 374
    .line 375
    .line 376
    :cond_7
    invoke-static {}, Lha/l0;->h()I

    .line 377
    move-result p1

    .line 378
    .line 379
    if-ne p1, v0, :cond_8

    .line 380
    .line 381
    .line 382
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAd()V

    .line 383
    goto :goto_2

    .line 384
    .line 385
    .line 386
    :cond_8
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAdNew()V

    .line 387
    goto :goto_2

    .line 388
    .line 389
    :cond_9
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 390
    .line 391
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 392
    .line 393
    .line 394
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 395
    move-result-object p1

    .line 396
    .line 397
    check-cast p1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 398
    .line 399
    .line 400
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/VideoBean;->is_ad()I

    .line 401
    move-result p1

    .line 402
    .line 403
    if-ne p1, v0, :cond_a

    .line 404
    .line 405
    .line 406
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->noChangeAd()V

    .line 407
    goto :goto_2

    .line 408
    .line 409
    .line 410
    :cond_a
    invoke-static {}, Lha/l0;->h()I

    .line 411
    move-result p1

    .line 412
    .line 413
    if-ne p1, v0, :cond_b

    .line 414
    .line 415
    .line 416
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAd()V

    .line 417
    goto :goto_2

    .line 418
    .line 419
    .line 420
    :cond_b
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAdNew()V

    .line 421
    goto :goto_2

    .line 422
    .line 423
    .line 424
    :cond_c
    :goto_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 425
    .line 426
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 427
    .line 428
    .line 429
    invoke-virtual {p1}, Lt/a;->h0()Lt/a;

    .line 430
    :goto_2
    return-void
    .line 431
    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
.end method

.method public static synthetic u(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->d2(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic u0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic u1(Ljava/lang/Integer;)V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    if-eqz v0, :cond_2

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x3

    .line 10
    .line 11
    if-ne v0, v1, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 14
    .line 15
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 16
    .line 17
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->y:Landroidx/recyclerview/widget/RecyclerView;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 21
    move-result p1

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 25
    goto :goto_0

    .line 26
    .line 27
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 31
    move-result v0

    .line 32
    const/4 v1, 0x1

    .line 33
    .line 34
    if-eq v0, v1, :cond_1

    .line 35
    .line 36
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 40
    move-result v0

    .line 41
    const/4 v1, 0x2

    .line 42
    .line 43
    if-eq v0, v1, :cond_1

    .line 44
    .line 45
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 49
    move-result v0

    .line 50
    const/4 v1, 0x4

    .line 51
    .line 52
    if-ne v0, v1, :cond_2

    .line 53
    .line 54
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 55
    .line 56
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 57
    .line 58
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->x:Landroidx/recyclerview/widget/RecyclerView;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 62
    move-result p1

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 66
    :cond_2
    :goto_0
    return-void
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

.method public static synthetic v(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q1(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic v1(Ln9/e0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    if-eqz v0, :cond_2

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x3

    .line 10
    .line 11
    if-ne v0, v1, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 14
    .line 15
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Ln9/e0;->a()I

    .line 19
    move-result v1

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->W0(I)V

    .line 23
    .line 24
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 25
    .line 26
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 27
    .line 28
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->y:Landroidx/recyclerview/widget/RecyclerView;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1}, Ln9/e0;->a()I

    .line 32
    move-result p1

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 36
    goto :goto_0

    .line 37
    .line 38
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 42
    move-result v0

    .line 43
    const/4 v1, 0x1

    .line 44
    .line 45
    if-eq v0, v1, :cond_1

    .line 46
    .line 47
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 51
    move-result v0

    .line 52
    const/4 v1, 0x2

    .line 53
    .line 54
    if-eq v0, v1, :cond_1

    .line 55
    .line 56
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 60
    move-result v0

    .line 61
    const/4 v1, 0x4

    .line 62
    .line 63
    if-ne v0, v1, :cond_2

    .line 64
    .line 65
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 66
    .line 67
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 68
    .line 69
    .line 70
    invoke-virtual {p1}, Ln9/e0;->a()I

    .line 71
    move-result v1

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->X0(I)V

    .line 75
    .line 76
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 77
    .line 78
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 79
    .line 80
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->x:Landroidx/recyclerview/widget/RecyclerView;

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Ln9/e0;->a()I

    .line 84
    move-result p1

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 88
    :cond_2
    :goto_0
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
.end method

.method public static synthetic w(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ln9/d;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T1(Ln9/d;)V

    return-void
.end method

.method public static synthetic w0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 3
    return p0
    .line 4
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

.method private synthetic w1(Ln9/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 4
    move-result-wide v0

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lcom/moviecine/movieid/db/VideoAdLookDao;->getInstance()Lcom/moviecine/movieid/db/VideoAdLookDao;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 16
    .line 17
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v1, ""

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 34
    move-result-object v0

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/db/VideoAdLookDao;->insertVideoAd(Ljava/lang/String;)J

    .line 38
    return-void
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

.method public static synthetic x(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic x0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/dbtable/VideoSkipEntry;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic x1(Ln9/o;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 5
    .line 6
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Ln9/o;->a()Ljava/lang/String;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v1, p1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->P0(ILjava/lang/String;)V

    .line 14
    return-void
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

.method public static synthetic y(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->f2(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic y0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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

.method private synthetic y1(Ljava/lang/Void;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/moviecine/movieid/app/AppApplication;->loadP2pSdk()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getSignInfo()V

    .line 7
    return-void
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

.method public static synthetic z(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C1(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic z0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Z
    .locals 0

    .line 1
    .line 2
    iget-boolean p0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z0:Z

    .line 3
    return p0
    .line 4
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

.method private synthetic z1(Ljava/lang/Void;)V
    .locals 3

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 7
    .line 8
    .line 9
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 10
    move-result p1

    .line 11
    .line 12
    if-lez p1, :cond_0

    .line 13
    .line 14
    new-instance p1, Lcom/moviecine/movieid/widgets/dialog/m;

    .line 15
    .line 16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 17
    .line 18
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 19
    .line 20
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 21
    .line 22
    .line 23
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 24
    move-result-object v1

    .line 25
    .line 26
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    .line 33
    invoke-direct {p1, p0, v0, v1}, Lcom/moviecine/movieid/widgets/dialog/m;-><init>(Landroid/content/Context;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Ljava/lang/String;)V

    .line 34
    .line 35
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 36
    .line 37
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 38
    .line 39
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 40
    .line 41
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->l:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 42
    const/4 v1, 0x0

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 46
    .line 47
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 48
    .line 49
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$y;

    .line 50
    .line 51
    .line 52
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$y;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/m;->k(Lcom/moviecine/movieid/widgets/dialog/m$e;)V

    .line 56
    :cond_0
    return-void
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


# virtual methods
.method public LeLinkHorizalPop()V
    .locals 4

    .line 1
    .line 2
    sget-object v0, Lw/a;->b:Lw/a;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0, p0}, Lw/a;->g(Landroid/content/Context;)V

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R0:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->initLeLinkView()V

    .line 13
    const/4 v0, 0x1

    .line 14
    .line 15
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R0:Z

    .line 16
    .line 17
    .line 18
    :cond_0
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 19
    move-result-object v0

    .line 20
    .line 21
    new-instance v1, Ln9/z;

    .line 22
    .line 23
    .line 24
    invoke-direct {v1}, Ln9/z;-><init>()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ldl/a;->b(Ljava/lang/Object;)V

    .line 28
    .line 29
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 30
    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/a;

    .line 34
    .line 35
    sget-object v1, Lcom/moviecine/movieid/ui/MainActivity;->mBrowseRegistryListener:Lv8/a;

    .line 36
    .line 37
    .line 38
    invoke-direct {v0, p0, p0, v1}, Lcom/moviecine/movieid/widgets/dialog/a;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Landroid/content/Context;Lv8/a;)V

    .line 39
    .line 40
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 41
    .line 42
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;

    .line 43
    .line 44
    .line 45
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/widgets/dialog/a;->e(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$b;)V

    .line 49
    .line 50
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 51
    .line 52
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 53
    .line 54
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 55
    .line 56
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->l:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 57
    const/4 v2, 0x5

    .line 58
    const/4 v3, 0x0

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 62
    return-void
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
.end method

.method public LelinkPop()V
    .locals 2

    .line 1
    .line 2
    sget-object v0, Lw/a;->b:Lw/a;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0, p0}, Lw/a;->g(Landroid/content/Context;)V

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R0:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->initLeLinkView()V

    .line 13
    const/4 v0, 0x1

    .line 14
    .line 15
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R0:Z

    .line 16
    .line 17
    .line 18
    :cond_0
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 19
    move-result-object v0

    .line 20
    .line 21
    new-instance v1, Ln9/z;

    .line 22
    .line 23
    .line 24
    invoke-direct {v1}, Ln9/z;-><init>()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ldl/a;->b(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lw8/a;->c()Lw8/a;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, Lw8/a;->f()Lcom/moviecine/movieid/androidupnp/service/ClingUpnpService;

    .line 35
    move-result-object v0

    .line 36
    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    .line 40
    invoke-static {}, Lw8/a;->c()Lw8/a;

    .line 41
    move-result-object v0

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Lw8/a;->d()Lon/c;

    .line 45
    move-result-object v0

    .line 46
    .line 47
    sget-object v1, Lcom/moviecine/movieid/ui/MainActivity;->mBrowseRegistryListener:Lv8/a;

    .line 48
    .line 49
    .line 50
    invoke-interface {v0, v1}, Lon/c;->s(Lon/g;)V

    .line 51
    .line 52
    .line 53
    invoke-static {}, Lw8/a;->c()Lw8/a;

    .line 54
    move-result-object v0

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lw8/a;->g()V

    .line 58
    .line 59
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 60
    .line 61
    if-nez v0, :cond_2

    .line 62
    .line 63
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 64
    .line 65
    sget-object v1, Lcom/moviecine/movieid/ui/MainActivity;->mBrowseRegistryListener:Lv8/a;

    .line 66
    .line 67
    .line 68
    invoke-direct {v0, p0, p0, v1}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;-><init>(Landroid/content/Context;Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lv8/a;)V

    .line 69
    .line 70
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 71
    .line 72
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;

    .line 73
    .line 74
    .line 75
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->g(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$b;)V

    .line 79
    .line 80
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 84
    return-void
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
.end method

.method public adPlayCenterGDT(ZZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V
    .locals 0

    .line 1
    .line 2
    if-eqz p3, :cond_0

    .line 3
    .line 4
    .line 5
    invoke-virtual {p4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 6
    move-result p1

    .line 7
    const/4 p3, 0x1

    .line 8
    .line 9
    if-ne p1, p3, :cond_2

    .line 10
    .line 11
    :cond_0
    if-eqz p2, :cond_1

    .line 12
    .line 13
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Lt/a;->L()V

    .line 17
    .line 18
    .line 19
    :cond_1
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 20
    move-result-object p1

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, p12}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayCenterIndex(I)V

    .line 24
    :cond_2
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
.end method

.method public adPlayCenterTd(ZZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V
    .locals 0

    .line 1
    .line 2
    if-eqz p3, :cond_0

    .line 3
    .line 4
    .line 5
    invoke-virtual {p4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 6
    move-result p1

    .line 7
    const/4 p3, 0x1

    .line 8
    .line 9
    if-ne p1, p3, :cond_2

    .line 10
    .line 11
    :cond_0
    if-eqz p2, :cond_1

    .line 12
    .line 13
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Lt/a;->L()V

    .line 17
    .line 18
    .line 19
    :cond_1
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 20
    move-result-object p1

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, p12}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayCenterIndex(I)V

    .line 24
    :cond_2
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
.end method

.method public adPlayWx(ZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V
    .locals 13

    .line 1
    move-object v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1}, Lha/d0;->b()V

    .line 9
    const/4 v1, 0x0

    .line 10
    .line 11
    iput-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 12
    .line 13
    :cond_0
    if-eqz p2, :cond_2

    .line 14
    .line 15
    .line 16
    invoke-virtual/range {p3 .. p3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x1

    .line 19
    .line 20
    if-ne v1, v2, :cond_1

    .line 21
    goto :goto_0

    .line 22
    .line 23
    .line 24
    :cond_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 25
    goto :goto_2

    .line 26
    .line 27
    :cond_2
    :goto_0
    new-instance v1, Lja/h;

    .line 28
    .line 29
    move-object/from16 v4, p3

    .line 30
    .line 31
    .line 32
    invoke-direct {v1, p0, v4}, Lja/h;-><init>(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 33
    .line 34
    iput-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H:Lja/h;

    .line 35
    .line 36
    iget-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 37
    .line 38
    iget v2, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 39
    .line 40
    .line 41
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 42
    move-result-object v1

    .line 43
    .line 44
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 48
    move-result-object v1

    .line 49
    .line 50
    const-string v2, ".mp4"

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 54
    move-result v2

    .line 55
    .line 56
    if-eqz v2, :cond_3

    .line 57
    const/4 v2, 0x0

    .line 58
    .line 59
    const-string v3, "?src="

    .line 60
    .line 61
    .line 62
    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 63
    move-result v3

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 67
    move-result-object v2

    .line 68
    .line 69
    .line 70
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 71
    move-result v2

    .line 72
    .line 73
    add-int/lit8 v2, v2, 0x5

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 77
    move-result v3

    .line 78
    .line 79
    .line 80
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 81
    move-result-object v1

    .line 82
    goto :goto_1

    .line 83
    .line 84
    :cond_3
    const-string v1, ""

    .line 85
    :goto_1
    move-object v12, v1

    .line 86
    .line 87
    iget-object v3, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H:Lja/h;

    .line 88
    move v2, p1

    .line 89
    .line 90
    move-object/from16 v4, p3

    .line 91
    .line 92
    move-object/from16 v5, p4

    .line 93
    .line 94
    move-object/from16 v6, p5

    .line 95
    .line 96
    move/from16 v7, p6

    .line 97
    .line 98
    move/from16 v8, p7

    .line 99
    .line 100
    move-object/from16 v9, p8

    .line 101
    .line 102
    move-object/from16 v10, p9

    .line 103
    .line 104
    move/from16 v11, p11

    .line 105
    .line 106
    .line 107
    invoke-static/range {v2 .. v12}, Lha/a0;->g(ZLja/h;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;ILjava/lang/String;)V

    .line 108
    :goto_2
    return-void
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
.end method

.method public clearAd()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 10
    move-result v0

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 15
    .line 16
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 17
    .line 18
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 19
    .line 20
    const/16 v1, 0x8

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->e(I)V

    .line 24
    .line 25
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G:Lja/c;

    .line 26
    const/4 v1, 0x0

    .line 27
    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Lja/c;->b()V

    .line 32
    .line 33
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G:Lja/c;

    .line 34
    .line 35
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H:Lja/h;

    .line 36
    .line 37
    if-eqz v0, :cond_2

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Lja/h;->a()V

    .line 41
    .line 42
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H:Lja/h;

    .line 43
    .line 44
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T0:Lja/d;

    .line 45
    .line 46
    if-eqz v0, :cond_3

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Lja/d;->d()V

    .line 50
    .line 51
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T0:Lja/d;

    .line 52
    :cond_3
    return-void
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
.end method

.method public enterLoadAd()V
    .locals 11

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->v()I

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 11
    .line 12
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 13
    .line 14
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 15
    .line 16
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 17
    .line 18
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 19
    .line 20
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 21
    .line 22
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 23
    .line 24
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 25
    move-object v1, p0

    .line 26
    move-object v4, p0

    .line 27
    .line 28
    .line 29
    invoke-virtual/range {v1 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 30
    goto :goto_0

    .line 31
    .line 32
    .line 33
    :cond_0
    invoke-static {}, Lha/l0;->U()J

    .line 34
    move-result-wide v0

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lha/l0;->j()J

    .line 38
    move-result-wide v2

    .line 39
    .line 40
    cmp-long v0, v0, v2

    .line 41
    .line 42
    if-ltz v0, :cond_1

    .line 43
    const/4 v2, 0x0

    .line 44
    const/4 v3, 0x0

    .line 45
    .line 46
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 47
    .line 48
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 49
    .line 50
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 51
    .line 52
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 53
    .line 54
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 55
    .line 56
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 57
    .line 58
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 59
    .line 60
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 61
    move-object v1, p0

    .line 62
    move-object v4, p0

    .line 63
    .line 64
    .line 65
    invoke-virtual/range {v1 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 66
    goto :goto_0

    .line 67
    .line 68
    .line 69
    :cond_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 70
    :goto_0
    return-void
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
.end method

.method public enterLoadAdNew()V
    .locals 11

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->v()I

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x1

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 11
    .line 12
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 13
    .line 14
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 15
    .line 16
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 17
    .line 18
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 19
    .line 20
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 21
    .line 22
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 23
    .line 24
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 25
    move-object v1, p0

    .line 26
    move-object v4, p0

    .line 27
    .line 28
    .line 29
    invoke-virtual/range {v1 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 30
    goto :goto_0

    .line 31
    .line 32
    .line 33
    :cond_0
    invoke-static {}, Lha/l0;->U()J

    .line 34
    move-result-wide v0

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lha/l0;->j()J

    .line 38
    move-result-wide v2

    .line 39
    .line 40
    cmp-long v0, v0, v2

    .line 41
    .line 42
    if-ltz v0, :cond_1

    .line 43
    const/4 v2, 0x0

    .line 44
    const/4 v3, 0x1

    .line 45
    .line 46
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 47
    .line 48
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 49
    .line 50
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 51
    .line 52
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 53
    .line 54
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 55
    .line 56
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 57
    .line 58
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 59
    .line 60
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 61
    move-object v1, p0

    .line 62
    move-object v4, p0

    .line 63
    .line 64
    .line 65
    invoke-virtual/range {v1 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 66
    goto :goto_0

    .line 67
    .line 68
    .line 69
    :cond_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 70
    :goto_0
    return-void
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
.end method

.method public getSignInfo()V
    .locals 3

    .line 1
    .line 2
    sget v0, Lcom/moviecine/movieid/app/AppApplication;->port:I

    .line 3
    .line 4
    if-lez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 13
    move-result-wide v1

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v1, ""

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    move-result-object v0

    .line 26
    .line 27
    new-instance v1, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 31
    .line 32
    const-string v2, "http://127.0.0.1:"

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    sget v2, Lcom/moviecine/movieid/app/AppApplication;->port:I

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    const-string v2, "/control?msg=verify&device_id="

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 49
    move-result-object v2

    .line 50
    .line 51
    .line 52
    invoke-static {v2}, Lj9/a;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 53
    move-result-object v2

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    const-string v2, "&ts="

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    move-result-object v1

    .line 74
    .line 75
    new-instance v2, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$s;

    .line 76
    .line 77
    .line 78
    invoke-direct {v2, p0, v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$s;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    invoke-static {v1, v2}, Lha/x;->a(Ljava/lang/String;Lha/x$b;)V

    .line 82
    goto :goto_0

    .line 83
    .line 84
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 85
    .line 86
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 87
    .line 88
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->D:Landroidx/databinding/ObservableField;

    .line 89
    .line 90
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 94
    .line 95
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 96
    .line 97
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 98
    .line 99
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->x:Landroidx/databinding/ObservableField;

    .line 100
    .line 101
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 105
    :goto_0
    return-void
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public getip()Ljava/lang/String;
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    const-string/jumbo v1, "wifi"

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    .line 21
    move-result v0

    .line 22
    .line 23
    .line 24
    invoke-static {v0}, Landroid/text/format/Formatter;->formatIpAddress(I)Ljava/lang/String;

    .line 25
    move-result-object v0

    .line 26
    return-object v0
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
.end method

.method public initBarrage(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/BarrageListEntry;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    new-instance v0, Ljava/util/HashMap;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 6
    const/4 v1, 0x1

    .line 7
    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    move-result-object v2

    .line 11
    const/4 v3, 0x2

    .line 12
    .line 13
    .line 14
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    move-result-object v4

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    new-instance v4, Ljava/util/HashMap;

    .line 21
    .line 22
    .line 23
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 24
    .line 25
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v4, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    const/4 v2, 0x5

    .line 30
    .line 31
    .line 32
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    move-result-object v2

    .line 34
    .line 35
    .line 36
    invoke-virtual {v4, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    const v2, 0x7f0a06cd

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v2}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 43
    move-result-object v2

    .line 44
    .line 45
    check-cast v2, Ltk/f;

    .line 46
    .line 47
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 48
    .line 49
    .line 50
    invoke-static {}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->a()Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 51
    move-result-object v2

    .line 52
    .line 53
    iput-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G0:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 54
    .line 55
    new-array v5, v1, [F

    .line 56
    .line 57
    const/high16 v6, 0x40400000    # 3.0f

    .line 58
    const/4 v7, 0x0

    .line 59
    .line 60
    aput v6, v5, v7

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2, v3, v5}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->l(I[F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 64
    move-result-object v2

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2, v7}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->m(Z)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 68
    move-result-object v2

    .line 69
    .line 70
    .line 71
    const v3, 0x3f99999a    # 1.2f

    .line 72
    .line 73
    .line 74
    invoke-virtual {v2, v3}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->q(F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 75
    move-result-object v2

    .line 76
    .line 77
    .line 78
    invoke-virtual {v2, v3}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->p(F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 79
    move-result-object v2

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->o(Ljava/util/Map;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 83
    move-result-object v0

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v4}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->i(Ljava/util/Map;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 87
    move-result-object v0

    .line 88
    .line 89
    const/16 v2, 0x28

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, v2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->k(I)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 93
    .line 94
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 95
    .line 96
    if-eqz v0, :cond_0

    .line 97
    .line 98
    .line 99
    invoke-static {}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getDefaultDanmakuParser()Lxk/a;

    .line 100
    move-result-object v0

    .line 101
    .line 102
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->I0:Lxk/a;

    .line 103
    .line 104
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 105
    .line 106
    new-instance v2, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$j;

    .line 107
    .line 108
    .line 109
    invoke-direct {v2, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$j;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 110
    .line 111
    .line 112
    invoke-interface {v0, v2}, Ltk/f;->setCallback(Ltk/c$d;)V

    .line 113
    .line 114
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 115
    .line 116
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->I0:Lxk/a;

    .line 117
    .line 118
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G0:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 119
    .line 120
    .line 121
    invoke-interface {v0, v2, v3}, Ltk/f;->g(Lxk/a;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    .line 122
    .line 123
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 124
    .line 125
    .line 126
    invoke-interface {v0, v1}, Ltk/f;->h(Z)V

    .line 127
    .line 128
    if-eqz p1, :cond_0

    .line 129
    .line 130
    .line 131
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 132
    move-result v0

    .line 133
    .line 134
    if-lez v0, :cond_0

    .line 135
    .line 136
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 137
    .line 138
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$l;

    .line 139
    .line 140
    .line 141
    invoke-direct {v1, p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$l;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/util/List;)V

    .line 142
    .line 143
    const-wide/16 v2, 0xa

    .line 144
    .line 145
    .line 146
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 147
    :cond_0
    return-void
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
.end method

.method public initContentView(Landroid/os/Bundle;)I
    .locals 0

    const p1, 0x7f0d0039

    return p1
.end method

.method public initData()V
    .locals 9

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initData()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lha/l0;->O()Ljava/lang/String;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    .line 10
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 11
    move-result v0

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const-string v0, ""

    .line 16
    .line 17
    .line 18
    invoke-static {v0}, Lha/c;->f(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    const-string v1, "id"

    .line 25
    const/4 v2, 0x0

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 29
    move-result v0

    .line 30
    .line 31
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 35
    move-result-object v0

    .line 36
    .line 37
    const-string v1, "language_type"

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 41
    move-result v0

    .line 42
    .line 43
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D:I

    .line 44
    .line 45
    .line 46
    const v0, 0x7f0a0205

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 50
    move-result-object v0

    .line 51
    .line 52
    check-cast v0, Landroid/widget/ProgressBar;

    .line 53
    .line 54
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->W:Landroid/widget/ProgressBar;

    .line 55
    .line 56
    .line 57
    const v0, 0x7f0a0207

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 61
    move-result-object v0

    .line 62
    .line 63
    check-cast v0, Landroid/widget/ProgressBar;

    .line 64
    .line 65
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->V:Landroid/widget/ProgressBar;

    .line 66
    .line 67
    .line 68
    const v0, 0x7f0a020c

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 72
    move-result-object v0

    .line 73
    .line 74
    check-cast v0, Landroid/widget/ImageView;

    .line 75
    .line 76
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->X:Landroid/widget/ImageView;

    .line 77
    .line 78
    .line 79
    const v0, 0x7f0a038d

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 83
    move-result-object v0

    .line 84
    .line 85
    check-cast v0, Landroid/widget/ImageView;

    .line 86
    .line 87
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M:Landroid/widget/ImageView;

    .line 88
    .line 89
    .line 90
    const v0, 0x7f0a038e

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 94
    move-result-object v0

    .line 95
    .line 96
    check-cast v0, Landroid/widget/ImageView;

    .line 97
    .line 98
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->O:Landroid/widget/ImageView;

    .line 99
    .line 100
    .line 101
    const v0, 0x7f0a039c

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 105
    move-result-object v0

    .line 106
    .line 107
    check-cast v0, Landroid/widget/ImageView;

    .line 108
    .line 109
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N:Landroid/widget/ImageView;

    .line 110
    .line 111
    .line 112
    const v0, 0x7f0a0782

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 116
    move-result-object v0

    .line 117
    .line 118
    check-cast v0, Landroid/widget/TextView;

    .line 119
    .line 120
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Y:Landroid/widget/TextView;

    .line 121
    .line 122
    .line 123
    const v0, 0x7f0a077c

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 127
    move-result-object v0

    .line 128
    .line 129
    check-cast v0, Landroid/widget/TextView;

    .line 130
    .line 131
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->c0:Landroid/widget/TextView;

    .line 132
    .line 133
    .line 134
    const v0, 0x7f0a077d

    .line 135
    .line 136
    .line 137
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 138
    move-result-object v0

    .line 139
    .line 140
    check-cast v0, Landroid/widget/TextView;

    .line 141
    .line 142
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z:Landroid/widget/TextView;

    .line 143
    .line 144
    .line 145
    const v0, 0x7f0a0223

    .line 146
    .line 147
    .line 148
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 149
    move-result-object v0

    .line 150
    .line 151
    check-cast v0, Landroid/widget/FrameLayout;

    .line 152
    .line 153
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A0:Landroid/widget/FrameLayout;

    .line 154
    .line 155
    .line 156
    const v0, 0x7f0a0644

    .line 157
    .line 158
    .line 159
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 160
    move-result-object v0

    .line 161
    .line 162
    check-cast v0, Landroid/widget/LinearLayout;

    .line 163
    .line 164
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J:Landroid/widget/LinearLayout;

    .line 165
    .line 166
    .line 167
    const v0, 0x7f0a03f6

    .line 168
    .line 169
    .line 170
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 171
    move-result-object v0

    .line 172
    .line 173
    check-cast v0, Landroid/widget/LinearLayout;

    .line 174
    .line 175
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K:Landroid/widget/LinearLayout;

    .line 176
    .line 177
    .line 178
    const v0, 0x7f0a0407

    .line 179
    .line 180
    .line 181
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 182
    move-result-object v0

    .line 183
    .line 184
    check-cast v0, Landroid/widget/LinearLayout;

    .line 185
    .line 186
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L:Landroid/widget/LinearLayout;

    .line 187
    .line 188
    .line 189
    const v0, 0x7f0a0638

    .line 190
    .line 191
    .line 192
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 193
    move-result-object v0

    .line 194
    .line 195
    check-cast v0, Landroid/widget/RelativeLayout;

    .line 196
    .line 197
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e0:Landroid/widget/RelativeLayout;

    .line 198
    .line 199
    .line 200
    const v0, 0x7f0a0639

    .line 201
    .line 202
    .line 203
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 204
    move-result-object v0

    .line 205
    .line 206
    check-cast v0, Landroid/widget/RelativeLayout;

    .line 207
    .line 208
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->f0:Landroid/widget/RelativeLayout;

    .line 209
    .line 210
    .line 211
    const v0, 0x7f0a038f

    .line 212
    .line 213
    .line 214
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 215
    move-result-object v0

    .line 216
    .line 217
    check-cast v0, Landroid/widget/ImageView;

    .line 218
    .line 219
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 220
    .line 221
    .line 222
    const v0, 0x7f0a0741

    .line 223
    .line 224
    .line 225
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 226
    move-result-object v0

    .line 227
    .line 228
    check-cast v0, Landroid/widget/TextView;

    .line 229
    .line 230
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 231
    .line 232
    .line 233
    const v0, 0x7f0a0390

    .line 234
    .line 235
    .line 236
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 237
    move-result-object v0

    .line 238
    .line 239
    check-cast v0, Landroid/widget/ImageView;

    .line 240
    .line 241
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 242
    .line 243
    .line 244
    const v0, 0x7f0a0391

    .line 245
    .line 246
    .line 247
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 248
    move-result-object v0

    .line 249
    .line 250
    check-cast v0, Landroid/widget/ImageView;

    .line 251
    .line 252
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 253
    .line 254
    .line 255
    const v0, 0x7f0a03c7

    .line 256
    .line 257
    .line 258
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 259
    move-result-object v0

    .line 260
    .line 261
    check-cast v0, Landroid/widget/ImageView;

    .line 262
    .line 263
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->S:Landroid/widget/ImageView;

    .line 264
    .line 265
    .line 266
    const v0, 0x7f0a0770

    .line 267
    .line 268
    .line 269
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 270
    move-result-object v0

    .line 271
    .line 272
    check-cast v0, Landroid/widget/TextView;

    .line 273
    .line 274
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->b0:Landroid/widget/TextView;

    .line 275
    .line 276
    .line 277
    const v0, 0x7f0a07c3

    .line 278
    .line 279
    .line 280
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 281
    move-result-object v0

    .line 282
    .line 283
    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 284
    .line 285
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->d0:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 286
    .line 287
    .line 288
    const v0, 0x7f0a03aa

    .line 289
    .line 290
    .line 291
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 292
    move-result-object v0

    .line 293
    .line 294
    check-cast v0, Landroid/widget/ImageView;

    .line 295
    .line 296
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->U:Landroid/widget/ImageView;

    .line 297
    .line 298
    .line 299
    const v0, 0x7f0a03ab

    .line 300
    .line 301
    .line 302
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 303
    move-result-object v0

    .line 304
    .line 305
    check-cast v0, Landroid/widget/ImageView;

    .line 306
    .line 307
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 308
    .line 309
    .line 310
    const v0, 0x7f0a01ea

    .line 311
    .line 312
    .line 313
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 314
    move-result-object v0

    .line 315
    .line 316
    check-cast v0, Landroidx/appcompat/widget/AppCompatTextView;

    .line 317
    .line 318
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->g0:Landroidx/appcompat/widget/AppCompatTextView;

    .line 319
    .line 320
    .line 321
    const v0, 0x7f0a0278

    .line 322
    .line 323
    .line 324
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 325
    move-result-object v0

    .line 326
    .line 327
    check-cast v0, Landroid/widget/ImageView;

    .line 328
    .line 329
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E0:Landroid/widget/ImageView;

    .line 330
    .line 331
    .line 332
    const v0, 0x7f0a0279

    .line 333
    .line 334
    .line 335
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 336
    move-result-object v0

    .line 337
    .line 338
    check-cast v0, Landroid/widget/ImageView;

    .line 339
    .line 340
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F0:Landroid/widget/ImageView;

    .line 341
    .line 342
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->U:Landroid/widget/ImageView;

    .line 343
    .line 344
    .line 345
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 346
    .line 347
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 348
    .line 349
    .line 350
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 351
    .line 352
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M:Landroid/widget/ImageView;

    .line 353
    .line 354
    .line 355
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 356
    .line 357
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N:Landroid/widget/ImageView;

    .line 358
    .line 359
    .line 360
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    .line 362
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J:Landroid/widget/LinearLayout;

    .line 363
    .line 364
    .line 365
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    .line 367
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K:Landroid/widget/LinearLayout;

    .line 368
    .line 369
    .line 370
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 371
    .line 372
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L:Landroid/widget/LinearLayout;

    .line 373
    .line 374
    .line 375
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 376
    .line 377
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 378
    .line 379
    .line 380
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    .line 382
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 383
    .line 384
    .line 385
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 386
    .line 387
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 388
    .line 389
    .line 390
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 391
    .line 392
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 393
    .line 394
    .line 395
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 396
    .line 397
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->S:Landroid/widget/ImageView;

    .line 398
    .line 399
    .line 400
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 401
    .line 402
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->b0:Landroid/widget/TextView;

    .line 403
    .line 404
    .line 405
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    .line 407
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 408
    .line 409
    .line 410
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 411
    .line 412
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->U:Landroid/widget/ImageView;

    .line 413
    .line 414
    .line 415
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 416
    .line 417
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->g0:Landroidx/appcompat/widget/AppCompatTextView;

    .line 418
    .line 419
    .line 420
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    .line 422
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F0:Landroid/widget/ImageView;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 426
    .line 427
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E0:Landroid/widget/ImageView;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 431
    .line 432
    .line 433
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    .line 434
    move-result-object v0

    .line 435
    .line 436
    .line 437
    const v1, 0x7f080285

    .line 438
    .line 439
    .line 440
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 441
    move-result-object v1

    .line 442
    .line 443
    .line 444
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    .line 445
    move-result-object v0

    .line 446
    .line 447
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 448
    .line 449
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 450
    .line 451
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->e:Landroid/widget/ImageView;

    .line 452
    .line 453
    .line 454
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 455
    .line 456
    .line 457
    const v0, 0x7f0a0224

    .line 458
    .line 459
    .line 460
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 461
    move-result-object v0

    .line 462
    .line 463
    check-cast v0, Landroid/widget/RelativeLayout;

    .line 464
    .line 465
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l0:Landroid/widget/RelativeLayout;

    .line 466
    .line 467
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$k;

    .line 468
    .line 469
    .line 470
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$k;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 474
    .line 475
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l0:Landroid/widget/RelativeLayout;

    .line 476
    .line 477
    const/16 v1, 0x8

    .line 478
    .line 479
    .line 480
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 481
    .line 482
    .line 483
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 484
    move-result-object v0

    .line 485
    .line 486
    .line 487
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 488
    move-result-object v0

    .line 489
    .line 490
    .line 491
    const v1, 0x7f0d026a

    .line 492
    const/4 v3, 0x0

    .line 493
    .line 494
    .line 495
    invoke-static {v0, v1, v3, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    .line 496
    move-result-object v0

    .line 497
    .line 498
    check-cast v0, Lcom/moviecine/movieid/databinding/PopLayoutVideoCommentItemBinding;

    .line 499
    .line 500
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n0:Lcom/moviecine/movieid/databinding/PopLayoutVideoCommentItemBinding;

    .line 501
    .line 502
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 503
    .line 504
    check-cast v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 505
    .line 506
    .line 507
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/databinding/PopLayoutVideoCommentItemBinding;->a(Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;)V

    .line 508
    .line 509
    .line 510
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 511
    move-result-object v0

    .line 512
    .line 513
    .line 514
    const v1, 0x7f0d0110

    .line 515
    .line 516
    .line 517
    invoke-static {v0, v1, v3, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    .line 518
    move-result-object v0

    .line 519
    .line 520
    check-cast v0, Lcom/moviecine/movieid/databinding/DialogClingOpenFloatBinding;

    .line 521
    .line 522
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x0:Lcom/moviecine/movieid/databinding/DialogClingOpenFloatBinding;

    .line 523
    .line 524
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 525
    .line 526
    check-cast v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 527
    .line 528
    .line 529
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/databinding/DialogClingOpenFloatBinding;->a(Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;)V

    .line 530
    .line 531
    .line 532
    invoke-static {}, Lha/l0;->P()Ljava/lang/String;

    .line 533
    move-result-object v0

    .line 534
    .line 535
    .line 536
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 537
    move-result v0

    .line 538
    .line 539
    if-nez v0, :cond_1

    .line 540
    .line 541
    .line 542
    invoke-static {}, Lha/l0;->P()Ljava/lang/String;

    .line 543
    move-result-object v4

    .line 544
    .line 545
    .line 546
    const v5, 0x7f08024e

    .line 547
    .line 548
    .line 549
    const v6, 0x7f08024e

    .line 550
    .line 551
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 552
    .line 553
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 554
    .line 555
    iget-object v7, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->h:Lcom/moviecine/movieid/widgets/CircularImageView;

    .line 556
    const/4 v8, 0x0

    .line 557
    move-object v3, p0

    .line 558
    .line 559
    .line 560
    invoke-static/range {v3 .. v8}, Lya/c;->c(Landroid/content/Context;Ljava/lang/String;IILandroid/widget/ImageView;Z)V

    .line 561
    goto :goto_0

    .line 562
    .line 563
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 564
    .line 565
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 566
    .line 567
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->h:Lcom/moviecine/movieid/widgets/CircularImageView;

    .line 568
    .line 569
    .line 570
    const v1, 0x7f08024f

    .line 571
    .line 572
    .line 573
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/widgets/CircularImageView;->setImageResource(I)V

    .line 574
    .line 575
    :goto_0
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/TvAndComicAdapter;

    .line 576
    .line 577
    .line 578
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/TvAndComicAdapter;-><init>(Landroid/content/Context;)V

    .line 579
    .line 580
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j0:Lcom/moviecine/movieid/ui/homecontent/videodetail/TvAndComicAdapter;

    .line 581
    .line 582
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 583
    .line 584
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 585
    .line 586
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->x:Landroidx/recyclerview/widget/RecyclerView;

    .line 587
    .line 588
    .line 589
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 590
    .line 591
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VarietyAdapter;

    .line 592
    .line 593
    .line 594
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VarietyAdapter;-><init>(Landroid/content/Context;)V

    .line 595
    .line 596
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k0:Lcom/moviecine/movieid/ui/homecontent/videodetail/VarietyAdapter;

    .line 597
    .line 598
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 599
    .line 600
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 601
    .line 602
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->y:Landroidx/recyclerview/widget/RecyclerView;

    .line 603
    .line 604
    .line 605
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 606
    .line 607
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 608
    .line 609
    .line 610
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;-><init>(Landroid/content/Context;)V

    .line 611
    .line 612
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i0:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 613
    .line 614
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 615
    .line 616
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 617
    .line 618
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->w:Landroidx/recyclerview/widget/RecyclerView;

    .line 619
    .line 620
    .line 621
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 622
    .line 623
    .line 624
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->initPlayer()V

    .line 625
    .line 626
    .line 627
    invoke-static {}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->getInstance()Lcom/moviecine/movieid/db/VideoLookHistoryDao;

    .line 628
    move-result-object v0

    .line 629
    .line 630
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 631
    .line 632
    .line 633
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->queryItemHistory(I)Ljava/util/ArrayList;

    .line 634
    move-result-object v0

    .line 635
    .line 636
    .line 637
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 638
    move-result v1

    .line 639
    .line 640
    if-lez v1, :cond_2

    .line 641
    .line 642
    .line 643
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 644
    move-result-object v0

    .line 645
    .line 646
    check-cast v0, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 647
    .line 648
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 649
    .line 650
    .line 651
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getAudiotype()Ljava/lang/String;

    .line 652
    move-result-object v0

    .line 653
    .line 654
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C0:Ljava/lang/String;

    .line 655
    .line 656
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 657
    .line 658
    .line 659
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getSubtitletype()Ljava/lang/String;

    .line 660
    move-result-object v0

    .line 661
    .line 662
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0:Ljava/lang/String;

    .line 663
    .line 664
    .line 665
    :cond_2
    invoke-static {}, Lcom/moviecine/movieid/db/VideoSkipDao;->getInstance()Lcom/moviecine/movieid/db/VideoSkipDao;

    .line 666
    move-result-object v0

    .line 667
    .line 668
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 669
    .line 670
    .line 671
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/VideoSkipDao;->queryItemSkipVideo(I)Ljava/util/ArrayList;

    .line 672
    move-result-object v0

    .line 673
    .line 674
    .line 675
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 676
    move-result v1

    .line 677
    .line 678
    if-lez v1, :cond_3

    .line 679
    .line 680
    .line 681
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 682
    move-result-object v0

    .line 683
    .line 684
    check-cast v0, Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 685
    .line 686
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 687
    const/4 v0, 0x1

    .line 688
    .line 689
    iput-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z0:Z

    .line 690
    .line 691
    .line 692
    :cond_3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k1()V

    .line 693
    .line 694
    .line 695
    invoke-static {}, Lha/l0;->G()Ljava/lang/String;

    .line 696
    move-result-object v0

    .line 697
    .line 698
    .line 699
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 700
    move-result v0

    .line 701
    .line 702
    if-eqz v0, :cond_4

    .line 703
    .line 704
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 705
    .line 706
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 707
    .line 708
    .line 709
    invoke-virtual {v0}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->e0()V

    .line 710
    goto :goto_1

    .line 711
    .line 712
    :cond_4
    sget v0, Lcom/moviecine/movieid/app/AppApplication;->port:I

    .line 713
    .line 714
    const/16 v1, 0x1b58

    .line 715
    .line 716
    if-ge v0, v1, :cond_5

    .line 717
    .line 718
    .line 719
    invoke-static {}, Lcom/moviecine/movieid/app/AppApplication;->loadP2pSdk()V

    .line 720
    .line 721
    .line 722
    :cond_5
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getSignInfo()V

    .line 723
    .line 724
    .line 725
    :goto_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdInfo()V

    .line 726
    .line 727
    .line 728
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdFloatViewAd()V

    .line 729
    return-void
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
    .line 1503
    .line 1504
    .line 1505
    .line 1506
    .line 1507
    .line 1508
    .line 1509
    .line 1510
    .line 1511
    .line 1512
    .line 1513
    .line 1514
    .line 1515
    .line 1516
    .line 1517
    .line 1518
    .line 1519
    .line 1520
    .line 1521
    .line 1522
    .line 1523
    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    .line 1529
    .line 1530
    .line 1531
    .line 1532
    .line 1533
    .line 1534
    .line 1535
    .line 1536
    .line 1537
    .line 1538
    .line 1539
    .line 1540
    .line 1541
    .line 1542
    .line 1543
    .line 1544
    .line 1545
    .line 1546
    .line 1547
    .line 1548
    .line 1549
    .line 1550
    .line 1551
    .line 1552
    .line 1553
    .line 1554
    .line 1555
    .line 1556
    .line 1557
    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    .line 1572
    .line 1573
    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    .line 1579
    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    .line 1744
    .line 1745
    .line 1746
    .line 1747
    .line 1748
    .line 1749
    .line 1750
    .line 1751
    .line 1752
    .line 1753
    .line 1754
    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    .line 1760
    .line 1761
    .line 1762
    .line 1763
    .line 1764
    .line 1765
    .line 1766
    .line 1767
    .line 1768
    .line 1769
    .line 1770
    .line 1771
    .line 1772
    .line 1773
    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    .line 1797
    .line 1798
    .line 1799
    .line 1800
    .line 1801
    .line 1802
    .line 1803
    .line 1804
    .line 1805
    .line 1806
    .line 1807
    .line 1808
    .line 1809
    .line 1810
    .line 1811
    .line 1812
    .line 1813
    .line 1814
    .line 1815
    .line 1816
    .line 1817
    .line 1818
    .line 1819
    .line 1820
    .line 1821
    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    .line 1827
    .line 1828
    .line 1829
    .line 1830
    .line 1831
    .line 1832
    .line 1833
    .line 1834
    .line 1835
    .line 1836
    .line 1837
    .line 1838
    .line 1839
    .line 1840
    .line 1841
    .line 1842
    .line 1843
    .line 1844
    .line 1845
    .line 1846
    .line 1847
    .line 1848
    .line 1849
    .line 1850
    .line 1851
    .line 1852
    .line 1853
    .line 1854
    .line 1855
    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
    .line 1911
    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    .line 1918
    .line 1919
    .line 1920
    .line 1921
    .line 1922
    .line 1923
    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    .line 1932
    .line 1933
    .line 1934
    .line 1935
    .line 1936
    .line 1937
    .line 1938
    .line 1939
    .line 1940
    .line 1941
    .line 1942
    .line 1943
    .line 1944
    .line 1945
    .line 1946
    .line 1947
    .line 1948
    .line 1949
    .line 1950
    .line 1951
    .line 1952
    .line 1953
    .line 1954
    .line 1955
    .line 1956
    .line 1957
    .line 1958
    .line 1959
    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    .line 1965
    .line 1966
    .line 1967
    .line 1968
    .line 1969
    .line 1970
    .line 1971
    .line 1972
    .line 1973
    .line 1974
    .line 1975
    .line 1976
    .line 1977
    .line 1978
    .line 1979
    .line 1980
    .line 1981
    .line 1982
    .line 1983
    .line 1984
    .line 1985
    .line 1986
    .line 1987
    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    .line 2004
    .line 2005
    .line 2006
    .line 2007
    .line 2008
    .line 2009
    .line 2010
    .line 2011
    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    .line 2017
    .line 2018
    .line 2019
    .line 2020
.end method

.method public initLeLinkView()V
    .locals 2

    .line 1
    .line 2
    .line 3
    const v0, 0x7f0a0764

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    check-cast v0, Landroid/widget/TextView;

    .line 10
    .line 11
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L0:Landroid/widget/TextView;

    .line 12
    .line 13
    .line 14
    const v0, 0x7f0a0763

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    check-cast v0, Landroid/widget/TextView;

    .line 21
    .line 22
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M0:Landroid/widget/TextView;

    .line 23
    .line 24
    .line 25
    const v0, 0x7f0a03ff

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 29
    move-result-object v0

    .line 30
    .line 31
    check-cast v0, Landroid/widget/LinearLayout;

    .line 32
    .line 33
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->O0:Landroid/widget/LinearLayout;

    .line 34
    .line 35
    .line 36
    const v0, 0x7f0a0400

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    check-cast v0, Landroid/widget/LinearLayout;

    .line 43
    .line 44
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N0:Landroid/widget/LinearLayout;

    .line 45
    .line 46
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$o;

    .line 47
    .line 48
    .line 49
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$o;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    .line 54
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->O0:Landroid/widget/LinearLayout;

    .line 55
    .line 56
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$p;

    .line 57
    .line 58
    .line 59
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$p;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    return-void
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
.end method

.method public initPlayer()V
    .locals 4

    .line 1
    .line 2
    new-instance v0, Lu/a;

    .line 3
    .line 4
    .line 5
    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    .line 6
    move-result-object v1

    .line 7
    .line 8
    new-instance v2, Lla/a;

    .line 9
    .line 10
    .line 11
    invoke-direct {v2, p0}, Lla/a;-><init>(Landroid/content/Context;)V

    .line 12
    .line 13
    .line 14
    invoke-direct {v0, v1, v2}, Lu/a;-><init>(Landroid/content/Context;Lq/b;)V

    .line 15
    .line 16
    new-instance v1, Lt/e$b;

    .line 17
    const/4 v2, 0x1

    .line 18
    .line 19
    .line 20
    const v3, 0x7f0a01e2

    .line 21
    .line 22
    .line 23
    invoke-direct {v1, p0, v2, v3}, Lt/e$b;-><init>(Landroid/app/Activity;II)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v0}, Lt/e$b;->d(Lt/c;)Lt/e$b;

    .line 27
    move-result-object v0

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v2}, Lt/e$b;->h(Z)Lt/e$b;

    .line 31
    move-result-object v0

    .line 32
    const/4 v1, 0x0

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Lt/e$b;->i(Z)Lt/e$b;

    .line 36
    move-result-object v0

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lt/e$b;->k(Z)Lt/e$b;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    new-instance v3, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$v;

    .line 43
    .line 44
    .line 45
    invoke-direct {v3, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$v;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, v3}, Lt/e$b;->e(Lq/g;)Lt/e$b;

    .line 49
    move-result-object v0

    .line 50
    .line 51
    new-instance v3, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$u;

    .line 52
    .line 53
    .line 54
    invoke-direct {v3, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$u;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0, v3}, Lt/e$b;->g(Lq/j;)Lt/e$b;

    .line 58
    move-result-object v0

    .line 59
    .line 60
    new-instance v3, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$t;

    .line 61
    .line 62
    .line 63
    invoke-direct {v3, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$t;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v3}, Lt/e$b;->f(Lq/h;)Lt/e$b;

    .line 67
    move-result-object v0

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Lt/e$b;->b()Lt/a;

    .line 71
    move-result-object v0

    .line 72
    .line 73
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v0}, Lt/a;->N()V

    .line 77
    .line 78
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v2}, Lt/a;->d0(Z)V

    .line 82
    .line 83
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 87
    move-result-object v0

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->I()V

    .line 91
    .line 92
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 96
    move-result-object v0

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 100
    move-result-object v0

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->setFull(Z)V

    .line 104
    .line 105
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 109
    move-result-object v0

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 113
    move-result-object v0

    .line 114
    .line 115
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$w;

    .line 116
    .line 117
    .line 118
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$w;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->setCallBack(Lcom/google/android/exoplayer2/ui/PlayerControlView$d;)V

    .line 122
    return-void
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public initVariableId()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public initViewModel()Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;
    .locals 3

    .line 2
    new-instance v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    move-result-object v1

    invoke-static {}, Ly8/a;->a()Ld9/a;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;-><init>(Landroid/app/Application;Ld9/a;)V

    return-object v0
.end method

.method public bridge synthetic initViewModel()Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->initViewModel()Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    move-result-object v0

    return-object v0
.end method

.method public initViewObservable()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initViewObservable()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 6
    .line 7
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 8
    .line 9
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->E:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 10
    .line 11
    new-instance v1, Lu9/l;

    .line 12
    .line 13
    .line 14
    invoke-direct {v1, p0}, Lu9/l;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 18
    .line 19
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 20
    .line 21
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 22
    .line 23
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->G:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 24
    .line 25
    new-instance v1, Lu9/d;

    .line 26
    .line 27
    .line 28
    invoke-direct {v1, p0}, Lu9/d;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 32
    .line 33
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 34
    .line 35
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 36
    .line 37
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->i0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 38
    .line 39
    new-instance v1, Lu9/p;

    .line 40
    .line 41
    .line 42
    invoke-direct {v1, p0}, Lu9/p;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 46
    .line 47
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 48
    .line 49
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 50
    .line 51
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->N:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 52
    .line 53
    new-instance v1, Lu9/b0;

    .line 54
    .line 55
    .line 56
    invoke-direct {v1, p0}, Lu9/b0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 60
    .line 61
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 62
    .line 63
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 64
    .line 65
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->M:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 66
    .line 67
    new-instance v1, Lu9/l0;

    .line 68
    .line 69
    .line 70
    invoke-direct {v1, p0}, Lu9/l0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 74
    .line 75
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 76
    .line 77
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 78
    .line 79
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->O:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 80
    .line 81
    new-instance v1, Lu9/m0;

    .line 82
    .line 83
    .line 84
    invoke-direct {v1, p0}, Lu9/m0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 88
    .line 89
    .line 90
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 91
    move-result-object v0

    .line 92
    .line 93
    const-class v1, Ln9/a0;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 97
    move-result-object v0

    .line 98
    .line 99
    new-instance v1, Lu9/n0;

    .line 100
    .line 101
    .line 102
    invoke-direct {v1, p0}, Lu9/n0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 106
    move-result-object v0

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 110
    .line 111
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 112
    .line 113
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 114
    .line 115
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->D0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 116
    .line 117
    new-instance v1, Lu9/o0;

    .line 118
    .line 119
    .line 120
    invoke-direct {v1, p0}, Lu9/o0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 124
    .line 125
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 126
    .line 127
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 128
    .line 129
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->f0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 130
    .line 131
    new-instance v1, Lu9/p0;

    .line 132
    .line 133
    .line 134
    invoke-direct {v1, p0}, Lu9/p0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 138
    .line 139
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 140
    .line 141
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 142
    .line 143
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->g0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 144
    .line 145
    new-instance v1, Lu9/q0;

    .line 146
    .line 147
    .line 148
    invoke-direct {v1, p0}, Lu9/q0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 152
    .line 153
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 154
    .line 155
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 156
    .line 157
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->h0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 158
    .line 159
    new-instance v1, Lu9/w;

    .line 160
    .line 161
    .line 162
    invoke-direct {v1, p0}, Lu9/w;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 166
    .line 167
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 168
    .line 169
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->b0()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 173
    move-result-object v0

    .line 174
    .line 175
    new-instance v1, Lu9/h0;

    .line 176
    .line 177
    .line 178
    invoke-direct {v1, p0}, Lu9/h0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 182
    .line 183
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 184
    .line 185
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v0}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->c0()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 189
    move-result-object v0

    .line 190
    .line 191
    new-instance v1, Lu9/r0;

    .line 192
    .line 193
    .line 194
    invoke-direct {v1, p0}, Lu9/r0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 198
    .line 199
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 200
    .line 201
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v0}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->d0()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 205
    move-result-object v0

    .line 206
    .line 207
    new-instance v1, Lu9/s0;

    .line 208
    .line 209
    .line 210
    invoke-direct {v1, p0}, Lu9/s0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 214
    .line 215
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 216
    .line 217
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 218
    .line 219
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->a0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 220
    .line 221
    new-instance v1, Lu9/t0;

    .line 222
    .line 223
    .line 224
    invoke-direct {v1, p0}, Lu9/t0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 228
    .line 229
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 230
    .line 231
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 232
    .line 233
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->F:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 234
    .line 235
    new-instance v1, Lu9/u0;

    .line 236
    .line 237
    .line 238
    invoke-direct {v1, p0}, Lu9/u0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 242
    .line 243
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 244
    .line 245
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 246
    .line 247
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->b0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 248
    .line 249
    new-instance v1, Lu9/v0;

    .line 250
    .line 251
    .line 252
    invoke-direct {v1, p0}, Lu9/v0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 256
    .line 257
    .line 258
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 259
    move-result-object v0

    .line 260
    .line 261
    const-class v1, Ln9/e0;

    .line 262
    .line 263
    .line 264
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 265
    move-result-object v0

    .line 266
    .line 267
    new-instance v1, Lu9/w0;

    .line 268
    .line 269
    .line 270
    invoke-direct {v1, p0}, Lu9/w0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 271
    .line 272
    .line 273
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 274
    move-result-object v0

    .line 275
    .line 276
    .line 277
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 278
    .line 279
    .line 280
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 281
    move-result-object v0

    .line 282
    .line 283
    const-class v1, Ln9/c;

    .line 284
    .line 285
    .line 286
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 287
    move-result-object v0

    .line 288
    .line 289
    new-instance v1, Lu9/b;

    .line 290
    .line 291
    .line 292
    invoke-direct {v1, p0}, Lu9/b;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 296
    move-result-object v0

    .line 297
    .line 298
    .line 299
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 300
    .line 301
    .line 302
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 303
    move-result-object v0

    .line 304
    .line 305
    const-class v1, Ln9/o;

    .line 306
    .line 307
    .line 308
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 309
    move-result-object v0

    .line 310
    .line 311
    new-instance v1, Lu9/c;

    .line 312
    .line 313
    .line 314
    invoke-direct {v1, p0}, Lu9/c;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 315
    .line 316
    .line 317
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 318
    move-result-object v0

    .line 319
    .line 320
    .line 321
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 322
    .line 323
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 324
    .line 325
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 326
    .line 327
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->U:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 328
    .line 329
    new-instance v1, Lu9/e;

    .line 330
    .line 331
    .line 332
    invoke-direct {v1, p0}, Lu9/e;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 333
    .line 334
    .line 335
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 336
    .line 337
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 338
    .line 339
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 340
    .line 341
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Z:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 342
    .line 343
    new-instance v1, Lu9/f;

    .line 344
    .line 345
    .line 346
    invoke-direct {v1, p0}, Lu9/f;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 347
    .line 348
    .line 349
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 350
    .line 351
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 352
    .line 353
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 354
    .line 355
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->n:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 356
    .line 357
    new-instance v1, Lu9/g;

    .line 358
    .line 359
    .line 360
    invoke-direct {v1, p0}, Lu9/g;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 364
    .line 365
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 366
    .line 367
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 368
    .line 369
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->V:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 370
    .line 371
    new-instance v1, Lu9/h;

    .line 372
    .line 373
    .line 374
    invoke-direct {v1, p0}, Lu9/h;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 375
    .line 376
    .line 377
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 378
    .line 379
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 380
    .line 381
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 382
    .line 383
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->W:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 384
    .line 385
    new-instance v1, Lu9/i;

    .line 386
    .line 387
    .line 388
    invoke-direct {v1, p0}, Lu9/i;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 392
    .line 393
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 394
    .line 395
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 396
    .line 397
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->X:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 398
    .line 399
    new-instance v1, Lu9/j;

    .line 400
    .line 401
    .line 402
    invoke-direct {v1, p0}, Lu9/j;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 403
    .line 404
    .line 405
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 406
    .line 407
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 408
    .line 409
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 410
    .line 411
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Y:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 412
    .line 413
    new-instance v1, Lu9/k;

    .line 414
    .line 415
    .line 416
    invoke-direct {v1, p0}, Lu9/k;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 417
    .line 418
    .line 419
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 420
    .line 421
    .line 422
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 423
    move-result-object v0

    .line 424
    .line 425
    const-class v1, Ln9/v;

    .line 426
    .line 427
    .line 428
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 429
    move-result-object v0

    .line 430
    .line 431
    new-instance v1, Lu9/m;

    .line 432
    .line 433
    .line 434
    invoke-direct {v1, p0}, Lu9/m;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 435
    .line 436
    .line 437
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 438
    move-result-object v0

    .line 439
    .line 440
    .line 441
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 442
    .line 443
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 444
    .line 445
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 446
    .line 447
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->R:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 448
    .line 449
    new-instance v1, Lu9/n;

    .line 450
    .line 451
    .line 452
    invoke-direct {v1, p0}, Lu9/n;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 453
    .line 454
    .line 455
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 456
    .line 457
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 458
    .line 459
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 460
    .line 461
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->T:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 462
    .line 463
    new-instance v1, Lu9/o;

    .line 464
    .line 465
    .line 466
    invoke-direct {v1, p0}, Lu9/o;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 467
    .line 468
    .line 469
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 470
    .line 471
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 472
    .line 473
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 474
    .line 475
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->P:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 476
    .line 477
    new-instance v1, Lu9/q;

    .line 478
    .line 479
    .line 480
    invoke-direct {v1, p0}, Lu9/q;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 481
    .line 482
    .line 483
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 484
    .line 485
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 486
    .line 487
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 488
    .line 489
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 490
    .line 491
    new-instance v1, Lu9/r;

    .line 492
    .line 493
    .line 494
    invoke-direct {v1, p0}, Lu9/r;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 495
    .line 496
    .line 497
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 498
    .line 499
    .line 500
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 501
    move-result-object v0

    .line 502
    .line 503
    const-class v1, Ln9/c0;

    .line 504
    .line 505
    .line 506
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 507
    move-result-object v0

    .line 508
    .line 509
    new-instance v1, Lu9/s;

    .line 510
    .line 511
    .line 512
    invoke-direct {v1, p0}, Lu9/s;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 513
    .line 514
    .line 515
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 516
    move-result-object v0

    .line 517
    .line 518
    .line 519
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 520
    .line 521
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 522
    .line 523
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 524
    .line 525
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->d0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 526
    .line 527
    new-instance v1, Lu9/t;

    .line 528
    .line 529
    .line 530
    invoke-direct {v1, p0}, Lu9/t;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 531
    .line 532
    .line 533
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 534
    .line 535
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 536
    .line 537
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 538
    .line 539
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->e0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 540
    .line 541
    new-instance v1, Lu9/u;

    .line 542
    .line 543
    .line 544
    invoke-direct {v1, p0}, Lu9/u;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 545
    .line 546
    .line 547
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 548
    .line 549
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 550
    .line 551
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 552
    .line 553
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->V0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 554
    .line 555
    new-instance v1, Lu9/v;

    .line 556
    .line 557
    .line 558
    invoke-direct {v1, p0}, Lu9/v;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 559
    .line 560
    .line 561
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 562
    .line 563
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 564
    .line 565
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 566
    .line 567
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Y0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 568
    .line 569
    new-instance v1, Lu9/x;

    .line 570
    .line 571
    .line 572
    invoke-direct {v1, p0}, Lu9/x;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 573
    .line 574
    .line 575
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 576
    .line 577
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 578
    .line 579
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 580
    .line 581
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Z0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 582
    .line 583
    new-instance v1, Lu9/y;

    .line 584
    .line 585
    .line 586
    invoke-direct {v1, p0}, Lu9/y;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 587
    .line 588
    .line 589
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 590
    .line 591
    .line 592
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 593
    move-result-object v0

    .line 594
    .line 595
    const-class v1, Ln9/g0;

    .line 596
    .line 597
    .line 598
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 599
    move-result-object v0

    .line 600
    .line 601
    new-instance v1, Lu9/z;

    .line 602
    .line 603
    .line 604
    invoke-direct {v1, p0}, Lu9/z;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 605
    .line 606
    .line 607
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 608
    move-result-object v0

    .line 609
    .line 610
    .line 611
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 612
    .line 613
    .line 614
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 615
    move-result-object v0

    .line 616
    .line 617
    const-class v1, Ln9/d;

    .line 618
    .line 619
    .line 620
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 621
    move-result-object v0

    .line 622
    .line 623
    new-instance v1, Lu9/a0;

    .line 624
    .line 625
    .line 626
    invoke-direct {v1, p0}, Lu9/a0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 627
    .line 628
    .line 629
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 630
    move-result-object v0

    .line 631
    .line 632
    .line 633
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 634
    .line 635
    .line 636
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 637
    move-result-object v0

    .line 638
    .line 639
    const-class v1, Ln9/e;

    .line 640
    .line 641
    .line 642
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 643
    move-result-object v0

    .line 644
    .line 645
    new-instance v1, Lu9/c0;

    .line 646
    .line 647
    .line 648
    invoke-direct {v1, p0}, Lu9/c0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 649
    .line 650
    .line 651
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 652
    move-result-object v0

    .line 653
    .line 654
    .line 655
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 656
    .line 657
    .line 658
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 659
    move-result-object v0

    .line 660
    .line 661
    const-class v1, Ln9/f;

    .line 662
    .line 663
    .line 664
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 665
    move-result-object v0

    .line 666
    .line 667
    new-instance v1, Lu9/d0;

    .line 668
    .line 669
    .line 670
    invoke-direct {v1, p0}, Lu9/d0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 671
    .line 672
    .line 673
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 674
    move-result-object v0

    .line 675
    .line 676
    .line 677
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 678
    .line 679
    .line 680
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 681
    move-result-object v0

    .line 682
    .line 683
    const-class v1, Ln9/i;

    .line 684
    .line 685
    .line 686
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 687
    move-result-object v0

    .line 688
    .line 689
    new-instance v1, Lu9/e0;

    .line 690
    .line 691
    .line 692
    invoke-direct {v1, p0}, Lu9/e0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 693
    .line 694
    .line 695
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 696
    move-result-object v0

    .line 697
    .line 698
    .line 699
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 700
    .line 701
    .line 702
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 703
    move-result-object v0

    .line 704
    .line 705
    const-class v1, Ln9/f0;

    .line 706
    .line 707
    .line 708
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 709
    move-result-object v0

    .line 710
    .line 711
    new-instance v1, Lu9/f0;

    .line 712
    .line 713
    .line 714
    invoke-direct {v1, p0}, Lu9/f0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 715
    .line 716
    .line 717
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 718
    move-result-object v0

    .line 719
    .line 720
    .line 721
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 722
    .line 723
    .line 724
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 725
    move-result-object v0

    .line 726
    .line 727
    const-class v1, Ln9/b;

    .line 728
    .line 729
    .line 730
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 731
    move-result-object v0

    .line 732
    .line 733
    new-instance v1, Lu9/g0;

    .line 734
    .line 735
    .line 736
    invoke-direct {v1, p0}, Lu9/g0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 737
    .line 738
    .line 739
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 740
    move-result-object v0

    .line 741
    .line 742
    .line 743
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 744
    .line 745
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 746
    .line 747
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 748
    .line 749
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->c0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 750
    .line 751
    new-instance v1, Lu9/i0;

    .line 752
    .line 753
    .line 754
    invoke-direct {v1, p0}, Lu9/i0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 755
    .line 756
    .line 757
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 758
    .line 759
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 760
    .line 761
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 762
    .line 763
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 764
    .line 765
    new-instance v1, Lu9/j0;

    .line 766
    .line 767
    .line 768
    invoke-direct {v1, p0}, Lu9/j0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 769
    .line 770
    .line 771
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 772
    .line 773
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 774
    .line 775
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 776
    .line 777
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->w0:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 778
    .line 779
    new-instance v1, Lu9/k0;

    .line 780
    .line 781
    .line 782
    invoke-direct {v1, p0}, Lu9/k0;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 783
    .line 784
    .line 785
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 786
    return-void
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
    .line 1503
    .line 1504
    .line 1505
    .line 1506
    .line 1507
    .line 1508
    .line 1509
    .line 1510
    .line 1511
    .line 1512
    .line 1513
    .line 1514
    .line 1515
    .line 1516
    .line 1517
    .line 1518
    .line 1519
    .line 1520
    .line 1521
    .line 1522
    .line 1523
    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    .line 1529
    .line 1530
    .line 1531
    .line 1532
    .line 1533
    .line 1534
    .line 1535
    .line 1536
    .line 1537
    .line 1538
    .line 1539
    .line 1540
    .line 1541
    .line 1542
    .line 1543
    .line 1544
    .line 1545
    .line 1546
    .line 1547
    .line 1548
    .line 1549
    .line 1550
    .line 1551
    .line 1552
    .line 1553
    .line 1554
    .line 1555
    .line 1556
    .line 1557
    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    .line 1572
    .line 1573
    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    .line 1579
    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    .line 1744
    .line 1745
    .line 1746
    .line 1747
    .line 1748
    .line 1749
    .line 1750
    .line 1751
    .line 1752
    .line 1753
    .line 1754
    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    .line 1760
    .line 1761
    .line 1762
    .line 1763
    .line 1764
    .line 1765
    .line 1766
    .line 1767
    .line 1768
    .line 1769
    .line 1770
    .line 1771
    .line 1772
    .line 1773
    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    .line 1797
    .line 1798
    .line 1799
    .line 1800
    .line 1801
    .line 1802
    .line 1803
    .line 1804
    .line 1805
    .line 1806
    .line 1807
    .line 1808
    .line 1809
    .line 1810
    .line 1811
    .line 1812
    .line 1813
    .line 1814
    .line 1815
    .line 1816
    .line 1817
    .line 1818
    .line 1819
    .line 1820
    .line 1821
    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    .line 1827
    .line 1828
    .line 1829
    .line 1830
    .line 1831
    .line 1832
    .line 1833
    .line 1834
    .line 1835
    .line 1836
    .line 1837
    .line 1838
    .line 1839
    .line 1840
    .line 1841
    .line 1842
    .line 1843
    .line 1844
    .line 1845
    .line 1846
    .line 1847
    .line 1848
    .line 1849
    .line 1850
    .line 1851
    .line 1852
    .line 1853
    .line 1854
    .line 1855
    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
    .line 1911
    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    .line 1918
    .line 1919
    .line 1920
    .line 1921
    .line 1922
    .line 1923
    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    .line 1932
    .line 1933
    .line 1934
    .line 1935
    .line 1936
    .line 1937
    .line 1938
    .line 1939
    .line 1940
    .line 1941
    .line 1942
    .line 1943
    .line 1944
    .line 1945
    .line 1946
    .line 1947
    .line 1948
    .line 1949
    .line 1950
    .line 1951
    .line 1952
    .line 1953
    .line 1954
    .line 1955
    .line 1956
    .line 1957
    .line 1958
    .line 1959
    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    .line 1965
    .line 1966
    .line 1967
    .line 1968
    .line 1969
    .line 1970
    .line 1971
    .line 1972
    .line 1973
    .line 1974
    .line 1975
    .line 1976
    .line 1977
    .line 1978
    .line 1979
    .line 1980
    .line 1981
    .line 1982
    .line 1983
    .line 1984
    .line 1985
    .line 1986
    .line 1987
    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    .line 2004
    .line 2005
    .line 2006
    .line 2007
    .line 2008
    .line 2009
    .line 2010
    .line 2011
    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    .line 2017
    .line 2018
    .line 2019
    .line 2020
.end method

.method public insertHistory()V
    .locals 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    .line 4
    if-eqz v0, :cond_3

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    if-eqz v0, :cond_3

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ll3/t0;->getContentPosition()J

    .line 20
    move-result-wide v0

    .line 21
    .line 22
    const-wide/16 v2, 0x0

    .line 23
    .line 24
    cmp-long v0, v0, v2

    .line 25
    .line 26
    if-ltz v0, :cond_3

    .line 27
    .line 28
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 29
    .line 30
    if-eqz v0, :cond_3

    .line 31
    .line 32
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 33
    .line 34
    .line 35
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 36
    move-result v0

    .line 37
    .line 38
    if-lez v0, :cond_3

    .line 39
    .line 40
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 44
    move-result-object v0

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Ll3/t0;->getContentPosition()J

    .line 48
    move-result-wide v0

    .line 49
    .line 50
    cmp-long v0, v0, v2

    .line 51
    .line 52
    if-gtz v0, :cond_0

    .line 53
    .line 54
    iget-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q0:Z

    .line 55
    .line 56
    if-eqz v0, :cond_3

    .line 57
    .line 58
    :cond_0
    new-instance v0, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 59
    .line 60
    .line 61
    invoke-direct {v0}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;-><init>()V

    .line 62
    .line 63
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 67
    move-result v1

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setId(I)V

    .line 71
    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 81
    move-result-object v4

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    const-string v4, " "

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 92
    .line 93
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 94
    .line 95
    .line 96
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 97
    move-result-object v4

    .line 98
    .line 99
    check-cast v4, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 103
    move-result-object v4

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 110
    move-result-object v1

    .line 111
    .line 112
    .line 113
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setName(Ljava/lang/String;)V

    .line 114
    .line 115
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_pic()Ljava/lang/String;

    .line 119
    move-result-object v1

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setCoverUrl(Ljava/lang/String;)V

    .line 123
    .line 124
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 125
    .line 126
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 127
    .line 128
    .line 129
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 130
    move-result-object v1

    .line 131
    .line 132
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getOrginal_url()Ljava/lang/String;

    .line 136
    move-result-object v1

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setVideoDesc(Ljava/lang/String;)V

    .line 140
    .line 141
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D:I

    .line 142
    .line 143
    .line 144
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setVideoType(I)V

    .line 145
    .line 146
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C0:Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setAudiotype(Ljava/lang/String;)V

    .line 150
    .line 151
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0:Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setSubtitletype(Ljava/lang/String;)V

    .line 155
    .line 156
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 157
    .line 158
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 159
    .line 160
    .line 161
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 162
    move-result-object v1

    .line 163
    .line 164
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->is_p2p()I

    .line 168
    move-result v1

    .line 169
    const/4 v4, 0x1

    .line 170
    .line 171
    if-ne v1, v4, :cond_1

    .line 172
    .line 173
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 174
    .line 175
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 176
    .line 177
    .line 178
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 179
    move-result-object v1

    .line 180
    .line 181
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 182
    .line 183
    .line 184
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 185
    move-result-object v1

    .line 186
    .line 187
    .line 188
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setUrl(Ljava/lang/String;)V

    .line 189
    goto :goto_0

    .line 190
    .line 191
    :cond_1
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 192
    .line 193
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 194
    .line 195
    .line 196
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 197
    move-result-object v1

    .line 198
    .line 199
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getOrginal_url()Ljava/lang/String;

    .line 203
    move-result-object v1

    .line 204
    .line 205
    .line 206
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setUrl(Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 210
    move-result-wide v4

    .line 211
    .line 212
    .line 213
    invoke-virtual {v0, v4, v5}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setUpdateTime(J)V

    .line 214
    .line 215
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 216
    .line 217
    .line 218
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setCurrent(I)V

    .line 219
    .line 220
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 221
    .line 222
    .line 223
    invoke-virtual {v1}, Lt/a;->A()J

    .line 224
    move-result-wide v4

    .line 225
    .line 226
    cmp-long v1, v4, v2

    .line 227
    .line 228
    if-gtz v1, :cond_2

    .line 229
    .line 230
    .line 231
    invoke-virtual {v0, v2, v3}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setContentPosition(J)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v0, v2, v3}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setDuration(J)V

    .line 235
    goto :goto_1

    .line 236
    .line 237
    :cond_2
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v1}, Lt/a;->D()Ll3/t0;

    .line 241
    move-result-object v1

    .line 242
    .line 243
    .line 244
    invoke-virtual {v1}, Ll3/t0;->getContentPosition()J

    .line 245
    move-result-wide v1

    .line 246
    .line 247
    .line 248
    invoke-virtual {v0, v1, v2}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setContentPosition(J)V

    .line 249
    .line 250
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 251
    .line 252
    .line 253
    invoke-virtual {v1}, Lt/a;->A()J

    .line 254
    move-result-wide v1

    .line 255
    .line 256
    .line 257
    invoke-virtual {v0, v1, v2}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->setDuration(J)V

    .line 258
    .line 259
    .line 260
    :goto_1
    invoke-static {}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->getInstance()Lcom/moviecine/movieid/db/VideoLookHistoryDao;

    .line 261
    move-result-object v1

    .line 262
    .line 263
    .line 264
    invoke-virtual {v1, v0}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->insertHistory(Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;)J

    .line 265
    :cond_3
    return-void
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public insertVideoShare()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 12
    move-result v0

    .line 13
    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    new-instance v0, Lcom/moviecine/movieid/dbtable/VideoShareEntry;

    .line 17
    .line 18
    .line 19
    invoke-direct {v0}, Lcom/moviecine/movieid/dbtable/VideoShareEntry;-><init>()V

    .line 20
    .line 21
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoShareEntry;->setId(I)V

    .line 25
    .line 26
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoShareEntry;->setName(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Lcom/moviecine/movieid/db/VideoShareDao;->getInstance()Lcom/moviecine/movieid/db/VideoShareDao;

    .line 37
    move-result-object v1

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v0}, Lcom/moviecine/movieid/db/VideoShareDao;->insertStayTime(Lcom/moviecine/movieid/dbtable/VideoShareEntry;)J

    .line 41
    :cond_0
    return-void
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
.end method

.method public insertVideoStay()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 12
    move-result v0

    .line 13
    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    new-instance v0, Lcom/moviecine/movieid/dbtable/VideoStayTimeEntry;

    .line 17
    .line 18
    .line 19
    invoke-direct {v0}, Lcom/moviecine/movieid/dbtable/VideoStayTimeEntry;-><init>()V

    .line 20
    .line 21
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoStayTimeEntry;->setId(I)V

    .line 25
    .line 26
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/dbtable/VideoStayTimeEntry;->setName(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Lcom/moviecine/movieid/db/VideoStayTimeDao;->getInstance()Lcom/moviecine/movieid/db/VideoStayTimeDao;

    .line 37
    move-result-object v1

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v0}, Lcom/moviecine/movieid/db/VideoStayTimeDao;->insertStayTime(Lcom/moviecine/movieid/dbtable/VideoStayTimeEntry;)J

    .line 41
    :cond_0
    return-void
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
.end method

.method public final j1(ZLjava/lang/String;JI)V
    .locals 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G0:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    .line 3
    .line 4
    if-eqz v0, :cond_2

    .line 5
    .line 6
    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->z:Lvk/d;

    .line 7
    const/4 v1, 0x1

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lvk/d;->b(I)Luk/c;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    if-eqz v0, :cond_2

    .line 14
    .line 15
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    goto :goto_1

    .line 19
    .line 20
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    .line 21
    .line 22
    const/16 v2, 0x10

    .line 23
    .line 24
    .line 25
    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 26
    .line 27
    iput-object v1, v0, Luk/c;->e:Ljava/lang/Object;

    .line 28
    .line 29
    iput-object p2, v0, Luk/c;->c:Ljava/lang/CharSequence;

    .line 30
    const/4 p2, 0x5

    .line 31
    .line 32
    iput p2, v0, Luk/c;->m:I

    .line 33
    const/4 p2, 0x0

    .line 34
    .line 35
    iput-byte p2, v0, Luk/c;->n:B

    .line 36
    .line 37
    iput-boolean p1, v0, Luk/c;->y:Z

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, p3, p4}, Luk/c;->A(J)V

    .line 41
    .line 42
    const/high16 p1, 0x41700000    # 15.0f

    .line 43
    .line 44
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->I0:Lxk/a;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p2}, Lxk/a;->b()Luk/l;

    .line 48
    move-result-object p2

    .line 49
    .line 50
    .line 51
    invoke-interface {p2}, Luk/l;->i()F

    .line 52
    move-result p2

    .line 53
    .line 54
    .line 55
    const p3, 0x3f19999a    # 0.6f

    .line 56
    sub-float/2addr p2, p3

    .line 57
    mul-float/2addr p2, p1

    .line 58
    .line 59
    iput p2, v0, Luk/c;->k:F

    .line 60
    const/4 p1, 0x2

    .line 61
    .line 62
    if-ne p5, p1, :cond_1

    .line 63
    .line 64
    const-string p1, "#2d72ee"

    .line 65
    .line 66
    .line 67
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 68
    move-result p1

    .line 69
    .line 70
    iput p1, v0, Luk/c;->f:I

    .line 71
    goto :goto_0

    .line 72
    :cond_1
    const/4 p1, -0x1

    .line 73
    .line 74
    iput p1, v0, Luk/c;->f:I

    .line 75
    .line 76
    :goto_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 77
    .line 78
    .line 79
    invoke-interface {p1, v0}, Ltk/f;->a(Luk/c;)V

    .line 80
    nop

    .line 81
    :cond_2
    :goto_1
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
.end method

.method public final j2(I)V
    .locals 4

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->x()Z

    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_21()Ljava/util/List;

    .line 13
    move-result-object v0

    .line 14
    .line 15
    if-eqz v0, :cond_2

    .line 16
    .line 17
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_21()Ljava/util/List;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    .line 24
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 25
    move-result v0

    .line 26
    .line 27
    if-lez v0, :cond_2

    .line 28
    .line 29
    sget-object p1, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_21()Ljava/util/List;

    .line 33
    move-result-object p1

    .line 34
    .line 35
    .line 36
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 37
    move-result-object v0

    .line 38
    .line 39
    const/16 v2, 0x6c

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 43
    move-result v0

    .line 44
    .line 45
    .line 46
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 47
    move-result v2

    .line 48
    sub-int/2addr v2, v1

    .line 49
    const/4 v3, 0x0

    .line 50
    .line 51
    if-lt v0, v2, :cond_0

    .line 52
    move v0, v3

    .line 53
    goto :goto_0

    .line 54
    :cond_0
    add-int/2addr v0, v1

    .line 55
    .line 56
    .line 57
    :goto_0
    invoke-static {}, Lha/l0;->h()I

    .line 58
    move-result v2

    .line 59
    .line 60
    if-ne v2, v1, :cond_1

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0, p1, p0, v0, v3}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdType(Ljava/util/List;Landroid/app/Activity;IZ)V

    .line 64
    goto :goto_1

    .line 65
    .line 66
    .line 67
    :cond_1
    invoke-virtual {p0, p1, p0, v0, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdType(Ljava/util/List;Landroid/app/Activity;IZ)V

    .line 68
    goto :goto_1

    .line 69
    .line 70
    :cond_2
    if-ne p1, v1, :cond_3

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->LeLinkHorizalPop()V

    .line 74
    goto :goto_1

    .line 75
    .line 76
    .line 77
    :cond_3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->LelinkPop()V

    .line 78
    :goto_1
    return-void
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

.method public final k1()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    .line 4
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->t:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 7
    const/4 v1, 0x1

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->H(Z)Lpb/f;

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 13
    .line 14
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 15
    .line 16
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->t:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 17
    const/4 v1, 0x0

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->I(Z)Lpb/f;

    .line 21
    .line 22
    new-instance v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;

    .line 23
    .line 24
    .line 25
    invoke-direct {v0, p0}, Lcom/scwang/smart/refresh/footer/ClassicsFooter;-><init>(Landroid/content/Context;)V

    .line 26
    .line 27
    const/high16 v1, 0x41400000    # 12.0f

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->u(F)Lcom/scwang/smart/refresh/classics/ClassicsAbstract;

    .line 31
    .line 32
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 33
    .line 34
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 35
    .line 36
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->t:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 37
    .line 38
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$h;

    .line 39
    .line 40
    .line 41
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$h;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->L(Lrb/g;)Lpb/f;

    .line 45
    .line 46
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 47
    .line 48
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 49
    .line 50
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->t:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 51
    .line 52
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$i;

    .line 53
    .line 54
    .line 55
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$i;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->K(Lrb/e;)Lpb/f;

    .line 59
    return-void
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
.end method

.method public final k2(Landroid/view/View;)V
    .locals 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m0:Landroid/widget/PopupWindow;

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Landroid/widget/PopupWindow;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n0:Lcom/moviecine/movieid/databinding/PopLayoutVideoCommentItemBinding;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    .line 12
    move-result-object v1

    .line 13
    const/4 v2, 0x1

    .line 14
    const/4 v3, -0x2

    .line 15
    .line 16
    .line 17
    invoke-direct {v0, v1, v3, v3, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 18
    .line 19
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m0:Landroid/widget/PopupWindow;

    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m0:Landroid/widget/PopupWindow;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 25
    move-result v1

    .line 26
    .line 27
    div-int/lit8 v1, v1, 0x2

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    .line 31
    move-result v2

    .line 32
    neg-int v2, v2

    .line 33
    .line 34
    const/high16 v3, 0x41f00000    # 30.0f

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 38
    move-result-object v4

    .line 39
    .line 40
    .line 41
    invoke-static {v3, v4}, Lql/j;->a(FLandroid/content/Context;)I

    .line 42
    move-result v3

    .line 43
    sub-int/2addr v2, v3

    .line 44
    .line 45
    const/16 v3, 0x11

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    .line 49
    .line 50
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 51
    .line 52
    check-cast p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 53
    .line 54
    iget-object p1, p1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->R:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 55
    const/4 v0, 0x0

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1, v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 59
    return-void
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

.method public final l1(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V
    .locals 10

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getAudio_type()I

    .line 4
    move-result v0

    .line 5
    .line 6
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D:I

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lha/l0;->i()I

    .line 10
    move-result v0

    .line 11
    .line 12
    .line 13
    const v1, 0x7f0a07af

    .line 14
    const/4 v2, 0x0

    .line 15
    const/4 v3, 0x1

    .line 16
    .line 17
    if-ne v0, v3, :cond_0

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 25
    goto :goto_0

    .line 26
    .line 27
    .line 28
    :cond_0
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getHide_ad()I

    .line 29
    move-result v0

    .line 30
    .line 31
    if-ne v0, v3, :cond_1

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 35
    move-result-object v0

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 39
    .line 40
    .line 41
    :cond_1
    :goto_0
    invoke-static {}, Lha/l0;->x()Z

    .line 42
    move-result v0

    .line 43
    .line 44
    if-nez v0, :cond_3

    .line 45
    .line 46
    .line 47
    invoke-static {}, Lha/l0;->E()Ljava/lang/String;

    .line 48
    move-result-object v0

    .line 49
    .line 50
    const-string v1, "none"

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 54
    move-result v0

    .line 55
    .line 56
    if-eqz v0, :cond_2

    .line 57
    goto :goto_1

    .line 58
    .line 59
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->b0:Landroid/widget/TextView;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 63
    .line 64
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->d0:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 68
    goto :goto_2

    .line 69
    .line 70
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->b0:Landroid/widget/TextView;

    .line 71
    .line 72
    const/16 v1, 0x8

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 76
    .line 77
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->d0:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 81
    .line 82
    :goto_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 83
    .line 84
    .line 85
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_duration_free()I

    .line 86
    move-result v1

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0, v1}, Lt/a;->l0(I)V

    .line 90
    .line 91
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 92
    .line 93
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 94
    .line 95
    .line 96
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 97
    move-result v1

    .line 98
    .line 99
    .line 100
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_tag()Ljava/lang/String;

    .line 101
    move-result-object v4

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_area()Ljava/lang/String;

    .line 105
    move-result-object v5

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0, v1, v4, v5}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Q0(ILjava/lang/String;Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_collection()Ljava/util/List;

    .line 112
    move-result-object v0

    .line 113
    .line 114
    if-eqz v0, :cond_1c

    .line 115
    .line 116
    .line 117
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_collection()Ljava/util/List;

    .line 118
    move-result-object v0

    .line 119
    .line 120
    .line 121
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 122
    move-result v0

    .line 123
    .line 124
    if-lez v0, :cond_1c

    .line 125
    .line 126
    .line 127
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_collection()Ljava/util/List;

    .line 128
    move-result-object v0

    .line 129
    .line 130
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 131
    .line 132
    .line 133
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 134
    move-result v0

    .line 135
    .line 136
    if-lez v0, :cond_d

    .line 137
    .line 138
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 139
    .line 140
    .line 141
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 142
    move-result-object v0

    .line 143
    .line 144
    .line 145
    :cond_4
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 146
    move-result v1

    .line 147
    .line 148
    if-eqz v1, :cond_5

    .line 149
    .line 150
    .line 151
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 152
    move-result-object v1

    .line 153
    .line 154
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 158
    move-result-object v4

    .line 159
    .line 160
    .line 161
    invoke-virtual {v1, v4}, Lcom/moviecine/movieid/netbean/VideoBean;->setOrginal_url(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->is_p2p()I

    .line 165
    move-result v4

    .line 166
    .line 167
    if-ne v4, v3, :cond_4

    .line 168
    .line 169
    .line 170
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 171
    move-result-object v4

    .line 172
    .line 173
    .line 174
    invoke-static {v4}, Lha/e;->B(Ljava/lang/String;)Ljava/lang/String;

    .line 175
    move-result-object v4

    .line 176
    .line 177
    .line 178
    invoke-virtual {v1, v4}, Lcom/moviecine/movieid/netbean/VideoBean;->setVod_url(Ljava/lang/String;)V

    .line 179
    goto :goto_3

    .line 180
    .line 181
    .line 182
    :cond_5
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 183
    move-result v0

    .line 184
    .line 185
    const-string v1, " "

    .line 186
    .line 187
    if-eq v0, v3, :cond_a

    .line 188
    .line 189
    .line 190
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 191
    move-result v0

    .line 192
    const/4 v4, 0x2

    .line 193
    .line 194
    if-eq v0, v4, :cond_a

    .line 195
    .line 196
    .line 197
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 198
    move-result v0

    .line 199
    const/4 v4, 0x4

    .line 200
    .line 201
    if-ne v0, v4, :cond_6

    .line 202
    .line 203
    goto/16 :goto_5

    .line 204
    .line 205
    .line 206
    :cond_6
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 207
    move-result v0

    .line 208
    const/4 v4, 0x3

    .line 209
    .line 210
    if-ne v0, v4, :cond_9

    .line 211
    .line 212
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 213
    .line 214
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 215
    .line 216
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->z:Landroidx/databinding/ObservableField;

    .line 217
    .line 218
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v0, v4}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 222
    .line 223
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 224
    .line 225
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 226
    .line 227
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->y:Landroidx/databinding/ObservableField;

    .line 228
    .line 229
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 230
    .line 231
    .line 232
    invoke-virtual {v0, v4}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 233
    .line 234
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 235
    .line 236
    if-eqz v0, :cond_8

    .line 237
    .line 238
    .line 239
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getCurrent()I

    .line 240
    move-result v0

    .line 241
    .line 242
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 243
    .line 244
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 245
    .line 246
    .line 247
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 248
    move-result v4

    .line 249
    .line 250
    if-lt v0, v4, :cond_7

    .line 251
    .line 252
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 253
    .line 254
    .line 255
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 256
    move-result v0

    .line 257
    sub-int/2addr v0, v3

    .line 258
    .line 259
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 260
    .line 261
    :cond_7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 262
    .line 263
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 264
    .line 265
    .line 266
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 267
    move-result-object v0

    .line 268
    .line 269
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 270
    .line 271
    .line 272
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 273
    move-result v0

    .line 274
    .line 275
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 276
    .line 277
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 278
    .line 279
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 280
    .line 281
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 282
    .line 283
    iget-object v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 284
    .line 285
    .line 286
    invoke-virtual {v5}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getCurrent()I

    .line 287
    move-result v5

    .line 288
    .line 289
    .line 290
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_pic()Ljava/lang/String;

    .line 291
    move-result-object v6

    .line 292
    .line 293
    .line 294
    invoke-virtual {v0, v4, v5, v6}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->R0(Ljava/util/List;ILjava/lang/String;)V

    .line 295
    .line 296
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 297
    .line 298
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 299
    .line 300
    .line 301
    invoke-virtual {v4}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getContentPosition()J

    .line 302
    move-result-wide v4

    .line 303
    .line 304
    .line 305
    invoke-virtual {v0, v4, v5}, Lt/a;->c0(J)V

    .line 306
    goto :goto_4

    .line 307
    .line 308
    :cond_8
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 309
    .line 310
    .line 311
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 312
    move-result-object v0

    .line 313
    .line 314
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 315
    .line 316
    .line 317
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 318
    move-result v0

    .line 319
    .line 320
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 321
    .line 322
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 323
    .line 324
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 325
    .line 326
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 327
    .line 328
    .line 329
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_pic()Ljava/lang/String;

    .line 330
    move-result-object v5

    .line 331
    .line 332
    .line 333
    invoke-virtual {v0, v4, v2, v5}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->R0(Ljava/util/List;ILjava/lang/String;)V

    .line 334
    .line 335
    :goto_4
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 336
    .line 337
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 338
    .line 339
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 340
    .line 341
    new-instance v4, Ljava/lang/StringBuilder;

    .line 342
    .line 343
    .line 344
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 345
    .line 346
    .line 347
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 348
    move-result-object v5

    .line 349
    .line 350
    .line 351
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    .line 353
    .line 354
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    .line 356
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 357
    .line 358
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 359
    .line 360
    .line 361
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 362
    move-result-object v1

    .line 363
    .line 364
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 365
    .line 366
    .line 367
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 368
    move-result-object v1

    .line 369
    .line 370
    .line 371
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    .line 373
    .line 374
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 375
    move-result-object v1

    .line 376
    .line 377
    .line 378
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setTitle(Ljava/lang/String;)V

    .line 379
    .line 380
    goto/16 :goto_7

    .line 381
    .line 382
    :cond_9
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 383
    .line 384
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 385
    .line 386
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->z:Landroidx/databinding/ObservableField;

    .line 387
    .line 388
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 392
    .line 393
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 394
    .line 395
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 396
    .line 397
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->y:Landroidx/databinding/ObservableField;

    .line 398
    .line 399
    .line 400
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 401
    .line 402
    goto/16 :goto_7

    .line 403
    .line 404
    :cond_a
    :goto_5
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 405
    .line 406
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 407
    .line 408
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->y:Landroidx/databinding/ObservableField;

    .line 409
    .line 410
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 411
    .line 412
    .line 413
    invoke-virtual {v0, v4}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 414
    .line 415
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 416
    .line 417
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 418
    .line 419
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->z:Landroidx/databinding/ObservableField;

    .line 420
    .line 421
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 422
    .line 423
    .line 424
    invoke-virtual {v0, v4}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 425
    .line 426
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 427
    .line 428
    if-eqz v0, :cond_c

    .line 429
    .line 430
    .line 431
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getCurrent()I

    .line 432
    move-result v0

    .line 433
    .line 434
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 435
    .line 436
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 437
    .line 438
    .line 439
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 440
    move-result v4

    .line 441
    .line 442
    if-lt v0, v4, :cond_b

    .line 443
    .line 444
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 445
    .line 446
    .line 447
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 448
    move-result v0

    .line 449
    sub-int/2addr v0, v3

    .line 450
    .line 451
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 452
    .line 453
    :cond_b
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 454
    .line 455
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 456
    .line 457
    .line 458
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 459
    move-result-object v0

    .line 460
    .line 461
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 465
    move-result v0

    .line 466
    .line 467
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 468
    .line 469
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 470
    .line 471
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 472
    .line 473
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 474
    .line 475
    iget-object v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 476
    .line 477
    .line 478
    invoke-virtual {v5}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getCurrent()I

    .line 479
    move-result v5

    .line 480
    .line 481
    .line 482
    invoke-virtual {v0, v4, v5}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->T0(Ljava/util/List;I)V

    .line 483
    .line 484
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 485
    .line 486
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->E:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 487
    .line 488
    .line 489
    invoke-virtual {v4}, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;->getContentPosition()J

    .line 490
    move-result-wide v4

    .line 491
    .line 492
    .line 493
    invoke-virtual {v0, v4, v5}, Lt/a;->c0(J)V

    .line 494
    goto :goto_6

    .line 495
    .line 496
    :cond_c
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 497
    .line 498
    .line 499
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 500
    move-result-object v0

    .line 501
    .line 502
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 503
    .line 504
    .line 505
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 506
    move-result v0

    .line 507
    .line 508
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 509
    .line 510
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 511
    .line 512
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 513
    .line 514
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 515
    .line 516
    .line 517
    invoke-virtual {v0, v4, v2}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->T0(Ljava/util/List;I)V

    .line 518
    .line 519
    :goto_6
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 520
    .line 521
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 522
    .line 523
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 524
    .line 525
    new-instance v4, Ljava/lang/StringBuilder;

    .line 526
    .line 527
    .line 528
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 529
    .line 530
    .line 531
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 532
    move-result-object v5

    .line 533
    .line 534
    .line 535
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    .line 537
    .line 538
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    .line 540
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 541
    .line 542
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 543
    .line 544
    .line 545
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 546
    move-result-object v1

    .line 547
    .line 548
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 549
    .line 550
    .line 551
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 552
    move-result-object v1

    .line 553
    .line 554
    .line 555
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 556
    .line 557
    .line 558
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 559
    move-result-object v1

    .line 560
    .line 561
    .line 562
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setTitle(Ljava/lang/String;)V

    .line 563
    .line 564
    :cond_d
    :goto_7
    iget-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0:Z

    .line 565
    .line 566
    if-nez v0, :cond_e

    .line 567
    .line 568
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 569
    .line 570
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 571
    .line 572
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 573
    .line 574
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 575
    .line 576
    .line 577
    invoke-virtual {v0, v1, v4}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->K0(II)V

    .line 578
    .line 579
    iput-boolean v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0:Z

    .line 580
    .line 581
    :cond_e
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 582
    .line 583
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 584
    .line 585
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 586
    .line 587
    .line 588
    invoke-virtual {v0, v3, v1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->M0(ZI)V

    .line 589
    .line 590
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 591
    .line 592
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 593
    .line 594
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 595
    .line 596
    .line 597
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 598
    move-result-object v1

    .line 599
    .line 600
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 601
    .line 602
    .line 603
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 604
    move-result-object v1

    .line 605
    .line 606
    .line 607
    invoke-virtual {v0, v1}, Lt/a;->Z(Ljava/lang/String;)V

    .line 608
    .line 609
    .line 610
    invoke-static {}, Lcom/moviecine/movieid/db/VideoShareDao;->getInstance()Lcom/moviecine/movieid/db/VideoShareDao;

    .line 611
    move-result-object v0

    .line 612
    .line 613
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 614
    .line 615
    .line 616
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/VideoShareDao;->isExist(I)Z

    .line 617
    move-result v0

    .line 618
    .line 619
    if-eqz v0, :cond_f

    .line 620
    .line 621
    .line 622
    invoke-virtual {p1, v2}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->set_share(I)V

    .line 623
    .line 624
    .line 625
    :cond_f
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->is_share()I

    .line 626
    move-result v0

    .line 627
    .line 628
    if-ne v0, v3, :cond_10

    .line 629
    .line 630
    .line 631
    invoke-static {}, Lha/l0;->I()I

    .line 632
    move-result v0

    .line 633
    .line 634
    if-ne v0, v3, :cond_10

    .line 635
    .line 636
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 637
    .line 638
    .line 639
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 640
    .line 641
    goto/16 :goto_a

    .line 642
    .line 643
    .line 644
    :cond_10
    invoke-static {}, Lha/e;->a()V

    .line 645
    .line 646
    .line 647
    invoke-static {}, Lha/l0;->x()Z

    .line 648
    move-result v0

    .line 649
    .line 650
    if-nez v0, :cond_1b

    .line 651
    .line 652
    .line 653
    invoke-static {}, Lha/l0;->F()I

    .line 654
    move-result v0

    .line 655
    .line 656
    .line 657
    invoke-static {}, Lha/l0;->A()I

    .line 658
    move-result v1

    .line 659
    .line 660
    if-lt v0, v1, :cond_11

    .line 661
    .line 662
    goto/16 :goto_9

    .line 663
    .line 664
    .line 665
    :cond_11
    invoke-static {}, Lcom/moviecine/movieid/db/VideoAdLookDao;->getInstance()Lcom/moviecine/movieid/db/VideoAdLookDao;

    .line 666
    move-result-object v0

    .line 667
    .line 668
    new-instance v1, Ljava/lang/StringBuilder;

    .line 669
    .line 670
    .line 671
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 672
    .line 673
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 674
    .line 675
    .line 676
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 677
    .line 678
    const-string v2, ""

    .line 679
    .line 680
    .line 681
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    .line 683
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 684
    .line 685
    .line 686
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 687
    .line 688
    .line 689
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 690
    move-result-object v1

    .line 691
    .line 692
    .line 693
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/VideoAdLookDao;->isExist(Ljava/lang/String;)Z

    .line 694
    move-result v0

    .line 695
    .line 696
    if-eqz v0, :cond_18

    .line 697
    .line 698
    .line 699
    invoke-static {}, Lha/l0;->N()I

    .line 700
    move-result v0

    .line 701
    .line 702
    if-nez v0, :cond_16

    .line 703
    .line 704
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 705
    .line 706
    .line 707
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 708
    move-result-object v0

    .line 709
    .line 710
    if-eqz v0, :cond_15

    .line 711
    .line 712
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 713
    .line 714
    .line 715
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 716
    move-result-object v0

    .line 717
    .line 718
    .line 719
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 720
    move-result v0

    .line 721
    .line 722
    if-lez v0, :cond_15

    .line 723
    .line 724
    .line 725
    invoke-static {}, Lha/l0;->U()J

    .line 726
    move-result-wide v0

    .line 727
    .line 728
    .line 729
    invoke-static {}, Lha/l0;->d()J

    .line 730
    move-result-wide v4

    .line 731
    .line 732
    const-wide/16 v6, 0x0

    .line 733
    .line 734
    cmp-long v2, v4, v6

    .line 735
    .line 736
    if-lez v2, :cond_12

    .line 737
    .line 738
    .line 739
    invoke-static {}, Lha/l0;->d()J

    .line 740
    move-result-wide v4

    .line 741
    goto :goto_8

    .line 742
    .line 743
    .line 744
    :cond_12
    const-wide/32 v4, 0x36ee80

    .line 745
    .line 746
    :goto_8
    cmp-long v0, v0, v4

    .line 747
    .line 748
    if-lez v0, :cond_14

    .line 749
    .line 750
    .line 751
    invoke-static {}, Lha/l0;->h()I

    .line 752
    move-result v0

    .line 753
    .line 754
    if-ne v0, v3, :cond_13

    .line 755
    const/4 v1, 0x0

    .line 756
    const/4 v2, 0x0

    .line 757
    .line 758
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 759
    .line 760
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 761
    .line 762
    iget-object v4, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 763
    .line 764
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 765
    .line 766
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 767
    .line 768
    iget-object v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 769
    .line 770
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 771
    .line 772
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 773
    move-object v0, p0

    .line 774
    move-object v3, p0

    .line 775
    .line 776
    .line 777
    invoke-virtual/range {v0 .. v9}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 778
    goto :goto_a

    .line 779
    :cond_13
    const/4 v1, 0x0

    .line 780
    const/4 v2, 0x1

    .line 781
    .line 782
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 783
    .line 784
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 785
    .line 786
    iget-object v4, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 787
    .line 788
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 789
    .line 790
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 791
    .line 792
    iget-object v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 793
    .line 794
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 795
    .line 796
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 797
    move-object v0, p0

    .line 798
    move-object v3, p0

    .line 799
    .line 800
    .line 801
    invoke-virtual/range {v0 .. v9}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 802
    goto :goto_a

    .line 803
    .line 804
    :cond_14
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 805
    .line 806
    .line 807
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 808
    goto :goto_a

    .line 809
    .line 810
    :cond_15
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 811
    .line 812
    .line 813
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 814
    goto :goto_a

    .line 815
    .line 816
    .line 817
    :cond_16
    invoke-static {}, Lha/l0;->h()I

    .line 818
    move-result v0

    .line 819
    .line 820
    if-ne v0, v3, :cond_17

    .line 821
    .line 822
    .line 823
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->enterLoadAd()V

    .line 824
    goto :goto_a

    .line 825
    .line 826
    .line 827
    :cond_17
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->enterLoadAdNew()V

    .line 828
    goto :goto_a

    .line 829
    .line 830
    :cond_18
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 831
    .line 832
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 833
    .line 834
    .line 835
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 836
    move-result-object v0

    .line 837
    .line 838
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 839
    .line 840
    .line 841
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->is_ad()I

    .line 842
    move-result v0

    .line 843
    .line 844
    if-ne v0, v3, :cond_19

    .line 845
    .line 846
    .line 847
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->noChangeAd()V

    .line 848
    goto :goto_a

    .line 849
    .line 850
    .line 851
    :cond_19
    invoke-static {}, Lha/l0;->h()I

    .line 852
    move-result v0

    .line 853
    .line 854
    if-ne v0, v3, :cond_1a

    .line 855
    .line 856
    .line 857
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->enterLoadAd()V

    .line 858
    goto :goto_a

    .line 859
    .line 860
    .line 861
    :cond_1a
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->enterLoadAdNew()V

    .line 862
    goto :goto_a

    .line 863
    .line 864
    :cond_1b
    :goto_9
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 865
    .line 866
    .line 867
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 868
    .line 869
    :goto_a
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 870
    .line 871
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$a;

    .line 872
    .line 873
    .line 874
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 875
    .line 876
    .line 877
    invoke-virtual {v0, v1}, Lt/a;->w(Lq/m;)V

    .line 878
    .line 879
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 880
    .line 881
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;

    .line 882
    .line 883
    .line 884
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 885
    .line 886
    .line 887
    invoke-virtual {v0, v1}, Lt/a;->v(Lq/k;)V

    .line 888
    .line 889
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 890
    .line 891
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 892
    .line 893
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 894
    .line 895
    .line 896
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 897
    move-result-object v0

    .line 898
    .line 899
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$c;

    .line 900
    .line 901
    .line 902
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$c;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 903
    .line 904
    .line 905
    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->y(Ls/a$b;)V

    .line 906
    :cond_1c
    return-void
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
.end method

.method public final l2(Landroid/view/View;)V
    .locals 5

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    const v1, 0x7f0d0278

    .line 12
    const/4 v2, 0x0

    .line 13
    const/4 v3, 0x0

    .line 14
    .line 15
    .line 16
    invoke-static {v0, v1, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    check-cast v0, Lcom/moviecine/movieid/databinding/PopLayoutVideoSeasonItemBinding;

    .line 20
    .line 21
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 22
    .line 23
    check-cast v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/databinding/PopLayoutVideoSeasonItemBinding;->a(Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;)V

    .line 27
    .line 28
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B0:Landroid/widget/PopupWindow;

    .line 29
    const/4 v2, 0x1

    .line 30
    .line 31
    if-nez v1, :cond_0

    .line 32
    .line 33
    new-instance v1, Landroid/widget/PopupWindow;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    .line 37
    move-result-object v0

    .line 38
    const/4 v4, -0x2

    .line 39
    .line 40
    .line 41
    invoke-direct {v1, v0, v4, v4, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 42
    .line 43
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B0:Landroid/widget/PopupWindow;

    .line 44
    .line 45
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B0:Landroid/widget/PopupWindow;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 49
    .line 50
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B0:Landroid/widget/PopupWindow;

    .line 51
    .line 52
    const/16 v1, 0x50

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, p1, v3, v3, v1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    .line 56
    return-void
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

.method public loadAdCenterPlay(ZZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V
    .locals 14

    .line 1
    move-object v13, p0

    .line 2
    .line 3
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    if-eqz v0, :cond_7

    .line 10
    .line 11
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 15
    move-result-object v0

    .line 16
    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 19
    move-result v0

    .line 20
    .line 21
    if-lez v0, :cond_7

    .line 22
    .line 23
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 27
    move-result-object v4

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    const/16 v1, 0x32

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 37
    move-result v0

    .line 38
    .line 39
    .line 40
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 41
    move-result v1

    .line 42
    const/4 v2, 0x1

    .line 43
    sub-int/2addr v1, v2

    .line 44
    .line 45
    if-lt v0, v1, :cond_3

    .line 46
    .line 47
    if-eqz p3, :cond_2

    .line 48
    const/4 v0, 0x0

    .line 49
    .line 50
    .line 51
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 52
    move-result-object v0

    .line 53
    .line 54
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 58
    move-result v0

    .line 59
    .line 60
    if-ne v0, v2, :cond_0

    .line 61
    .line 62
    iget-object v0, v13, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 63
    .line 64
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 65
    .line 66
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 70
    move-result v0

    .line 71
    .line 72
    if-eqz v0, :cond_1

    .line 73
    return-void

    .line 74
    .line 75
    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 77
    .line 78
    :cond_1
    iget-object v11, v13, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 79
    const/4 v12, 0x0

    .line 80
    move-object v0, p0

    .line 81
    move v1, p1

    .line 82
    .line 83
    move/from16 v2, p2

    .line 84
    .line 85
    move/from16 v3, p3

    .line 86
    .line 87
    move-object/from16 v5, p4

    .line 88
    .line 89
    move-object/from16 v6, p5

    .line 90
    .line 91
    move/from16 v7, p6

    .line 92
    .line 93
    move/from16 v8, p7

    .line 94
    .line 95
    move-object/from16 v9, p8

    .line 96
    .line 97
    move-object/from16 v10, p9

    .line 98
    .line 99
    .line 100
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 101
    .line 102
    goto/16 :goto_0

    .line 103
    .line 104
    :cond_2
    iget-object v11, v13, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 105
    const/4 v12, 0x0

    .line 106
    move-object v0, p0

    .line 107
    move v1, p1

    .line 108
    .line 109
    move/from16 v2, p2

    .line 110
    .line 111
    move/from16 v3, p3

    .line 112
    .line 113
    move-object/from16 v5, p4

    .line 114
    .line 115
    move-object/from16 v6, p5

    .line 116
    .line 117
    move/from16 v7, p6

    .line 118
    .line 119
    move/from16 v8, p7

    .line 120
    .line 121
    move-object/from16 v9, p8

    .line 122
    .line 123
    move-object/from16 v10, p9

    .line 124
    .line 125
    .line 126
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 127
    goto :goto_0

    .line 128
    .line 129
    :cond_3
    if-eqz p3, :cond_6

    .line 130
    .line 131
    add-int/lit8 v12, v0, 0x1

    .line 132
    .line 133
    .line 134
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 135
    move-result-object v0

    .line 136
    .line 137
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 138
    .line 139
    .line 140
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 141
    move-result v0

    .line 142
    .line 143
    if-ne v0, v2, :cond_4

    .line 144
    .line 145
    iget-object v0, v13, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 146
    .line 147
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 148
    .line 149
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 153
    move-result v0

    .line 154
    .line 155
    if-eqz v0, :cond_5

    .line 156
    return-void

    .line 157
    .line 158
    .line 159
    :cond_4
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 160
    .line 161
    :cond_5
    iget-object v11, v13, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 162
    move-object v0, p0

    .line 163
    move v1, p1

    .line 164
    .line 165
    move/from16 v2, p2

    .line 166
    .line 167
    move/from16 v3, p3

    .line 168
    .line 169
    move-object/from16 v5, p4

    .line 170
    .line 171
    move-object/from16 v6, p5

    .line 172
    .line 173
    move/from16 v7, p6

    .line 174
    .line 175
    move/from16 v8, p7

    .line 176
    .line 177
    move-object/from16 v9, p8

    .line 178
    .line 179
    move-object/from16 v10, p9

    .line 180
    .line 181
    .line 182
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 183
    goto :goto_0

    .line 184
    .line 185
    :cond_6
    iget-object v11, v13, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 186
    .line 187
    add-int/lit8 v12, v0, 0x1

    .line 188
    move-object v0, p0

    .line 189
    move v1, p1

    .line 190
    .line 191
    move/from16 v2, p2

    .line 192
    .line 193
    move/from16 v3, p3

    .line 194
    .line 195
    move-object/from16 v5, p4

    .line 196
    .line 197
    move-object/from16 v6, p5

    .line 198
    .line 199
    move/from16 v7, p6

    .line 200
    .line 201
    move/from16 v8, p7

    .line 202
    .line 203
    move-object/from16 v9, p8

    .line 204
    .line 205
    move-object/from16 v10, p9

    .line 206
    .line 207
    .line 208
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 209
    goto :goto_0

    .line 210
    .line 211
    :cond_7
    iget-object v0, v13, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 212
    .line 213
    .line 214
    invoke-virtual {v0}, Lt/a;->M()V

    .line 215
    :goto_0
    return-void
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
.end method

.method public loadAdFloatAdOnce(Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;",
            ">;I)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x2

    .line 12
    .line 13
    if-ne v1, v2, :cond_3

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 17
    move-result v1

    .line 18
    .line 19
    if-lez v1, :cond_2

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 23
    move-result v1

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 27
    move-result-object v2

    .line 28
    .line 29
    const/16 v3, 0x67

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2, v3}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 33
    move-result v2

    .line 34
    .line 35
    if-le v1, v2, :cond_0

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 39
    move-result-object p1

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/db/AdNumShowDao;->updateFloatAdIndexNum(I)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadFloatAdWX(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 46
    goto :goto_0

    .line 47
    .line 48
    :cond_0
    add-int/lit8 p2, p2, 0x1

    .line 49
    .line 50
    .line 51
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 52
    move-result v0

    .line 53
    .line 54
    if-ne p2, v0, :cond_1

    .line 55
    const/4 p2, 0x0

    .line 56
    .line 57
    .line 58
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdFloatAdOnce(Ljava/util/List;I)V

    .line 59
    goto :goto_0

    .line 60
    .line 61
    .line 62
    :cond_2
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 63
    move-result-object p1

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/db/AdNumShowDao;->updateFloatAdIndexNum(I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadFloatAdWX(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 70
    :cond_3
    :goto_0
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
.end method

.method public loadAdFloatViewAd()V
    .locals 3

    .line 1
    .line 2
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_18()Ljava/util/List;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_18()Ljava/util/List;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 18
    move-result v0

    .line 19
    .line 20
    if-lez v0, :cond_1

    .line 21
    .line 22
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_18()Ljava/util/List;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    .line 29
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    const/16 v2, 0x66

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 36
    move-result v1

    .line 37
    .line 38
    .line 39
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 40
    move-result v2

    .line 41
    .line 42
    add-int/lit8 v2, v2, -0x1

    .line 43
    .line 44
    if-lt v1, v2, :cond_0

    .line 45
    const/4 v1, 0x0

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v0, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdFloatAdOnce(Ljava/util/List;I)V

    .line 49
    goto :goto_0

    .line 50
    .line 51
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v0, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdFloatAdOnce(Ljava/util/List;I)V

    .line 55
    :cond_1
    :goto_0
    return-void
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
.end method

.method public loadAdInfo()V
    .locals 3

    .line 1
    .line 2
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_8()Ljava/util/List;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_8()Ljava/util/List;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 18
    move-result v0

    .line 19
    .line 20
    if-lez v0, :cond_1

    .line 21
    .line 22
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_8()Ljava/util/List;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    .line 29
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    const/16 v2, 0x19

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 36
    move-result v1

    .line 37
    .line 38
    .line 39
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 40
    move-result v2

    .line 41
    .line 42
    add-int/lit8 v2, v2, -0x1

    .line 43
    .line 44
    if-lt v1, v2, :cond_0

    .line 45
    const/4 v1, 0x0

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v0, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlayInfoOnce(Ljava/util/List;I)V

    .line 49
    goto :goto_0

    .line 50
    .line 51
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v0, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlayInfoOnce(Ljava/util/List;I)V

    .line 55
    .line 56
    :cond_1
    :goto_0
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_2()Ljava/util/List;

    .line 60
    move-result-object v0

    .line 61
    .line 62
    if-eqz v0, :cond_2

    .line 63
    .line 64
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_2()Ljava/util/List;

    .line 68
    move-result-object v0

    .line 69
    .line 70
    .line 71
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 72
    :cond_2
    return-void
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
.end method

.method public loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V
    .locals 13

    .line 1
    move-object v12, p0

    .line 2
    .line 3
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_4()Ljava/util/List;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    if-eqz v0, :cond_7

    .line 10
    .line 11
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_4()Ljava/util/List;

    .line 15
    move-result-object v0

    .line 16
    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 19
    move-result v0

    .line 20
    .line 21
    if-lez v0, :cond_7

    .line 22
    .line 23
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_4()Ljava/util/List;

    .line 27
    move-result-object v3

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    const/16 v1, 0x17

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 37
    move-result v0

    .line 38
    .line 39
    .line 40
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 41
    move-result v1

    .line 42
    const/4 v2, 0x1

    .line 43
    sub-int/2addr v1, v2

    .line 44
    .line 45
    if-lt v0, v1, :cond_3

    .line 46
    .line 47
    if-eqz p2, :cond_2

    .line 48
    const/4 v0, 0x0

    .line 49
    .line 50
    .line 51
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 52
    move-result-object v0

    .line 53
    .line 54
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 58
    move-result v0

    .line 59
    .line 60
    if-ne v0, v2, :cond_0

    .line 61
    .line 62
    iget-object v0, v12, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 63
    .line 64
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 65
    .line 66
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 70
    move-result v0

    .line 71
    .line 72
    if-eqz v0, :cond_1

    .line 73
    return-void

    .line 74
    .line 75
    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 77
    .line 78
    :cond_1
    iget-object v10, v12, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 79
    const/4 v11, 0x0

    .line 80
    move-object v0, p0

    .line 81
    move v1, p1

    .line 82
    move v2, p2

    .line 83
    .line 84
    move-object/from16 v4, p3

    .line 85
    .line 86
    move-object/from16 v5, p4

    .line 87
    .line 88
    move/from16 v6, p5

    .line 89
    .line 90
    move/from16 v7, p6

    .line 91
    .line 92
    move-object/from16 v8, p7

    .line 93
    .line 94
    move-object/from16 v9, p8

    .line 95
    .line 96
    .line 97
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 98
    .line 99
    goto/16 :goto_0

    .line 100
    .line 101
    :cond_2
    iget-object v10, v12, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 102
    const/4 v11, 0x0

    .line 103
    move-object v0, p0

    .line 104
    move v1, p1

    .line 105
    move v2, p2

    .line 106
    .line 107
    move-object/from16 v4, p3

    .line 108
    .line 109
    move-object/from16 v5, p4

    .line 110
    .line 111
    move/from16 v6, p5

    .line 112
    .line 113
    move/from16 v7, p6

    .line 114
    .line 115
    move-object/from16 v8, p7

    .line 116
    .line 117
    move-object/from16 v9, p8

    .line 118
    .line 119
    .line 120
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 121
    goto :goto_0

    .line 122
    .line 123
    :cond_3
    if-eqz p2, :cond_6

    .line 124
    .line 125
    add-int/lit8 v11, v0, 0x1

    .line 126
    .line 127
    .line 128
    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 129
    move-result-object v0

    .line 130
    .line 131
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 135
    move-result v0

    .line 136
    .line 137
    if-ne v0, v2, :cond_4

    .line 138
    .line 139
    iget-object v0, v12, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 140
    .line 141
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 142
    .line 143
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 147
    move-result v0

    .line 148
    .line 149
    if-eqz v0, :cond_5

    .line 150
    return-void

    .line 151
    .line 152
    .line 153
    :cond_4
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 154
    .line 155
    :cond_5
    iget-object v10, v12, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 156
    move-object v0, p0

    .line 157
    move v1, p1

    .line 158
    move v2, p2

    .line 159
    .line 160
    move-object/from16 v4, p3

    .line 161
    .line 162
    move-object/from16 v5, p4

    .line 163
    .line 164
    move/from16 v6, p5

    .line 165
    .line 166
    move/from16 v7, p6

    .line 167
    .line 168
    move-object/from16 v8, p7

    .line 169
    .line 170
    move-object/from16 v9, p8

    .line 171
    .line 172
    .line 173
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 174
    goto :goto_0

    .line 175
    .line 176
    :cond_6
    iget-object v10, v12, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 177
    .line 178
    add-int/lit8 v11, v0, 0x1

    .line 179
    move-object v0, p0

    .line 180
    move v1, p1

    .line 181
    move v2, p2

    .line 182
    .line 183
    move-object/from16 v4, p3

    .line 184
    .line 185
    move-object/from16 v5, p4

    .line 186
    .line 187
    move/from16 v6, p5

    .line 188
    .line 189
    move/from16 v7, p6

    .line 190
    .line 191
    move-object/from16 v8, p7

    .line 192
    .line 193
    move-object/from16 v9, p8

    .line 194
    .line 195
    .line 196
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 197
    goto :goto_0

    .line 198
    .line 199
    .line 200
    :cond_7
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 201
    :goto_0
    return-void
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
.end method

.method public loadAdPlayInfoOnce(Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;",
            ">;I)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x0

    .line 14
    const/4 v2, 0x2

    .line 15
    .line 16
    if-ne v0, v2, :cond_3

    .line 17
    .line 18
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 22
    move-result v0

    .line 23
    .line 24
    if-lez v0, :cond_2

    .line 25
    .line 26
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 30
    move-result v0

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 34
    move-result-object v2

    .line 35
    .line 36
    const/16 v3, 0xc

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v3}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 40
    move-result v2

    .line 41
    .line 42
    if-le v0, v2, :cond_0

    .line 43
    .line 44
    .line 45
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 46
    move-result-object p1

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayInfoIndex(I)V

    .line 50
    .line 51
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdWX(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 55
    goto :goto_2

    .line 56
    .line 57
    :cond_0
    add-int/lit8 p2, p2, 0x1

    .line 58
    .line 59
    .line 60
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 61
    move-result v0

    .line 62
    .line 63
    if-ne p2, v0, :cond_1

    .line 64
    goto :goto_0

    .line 65
    :cond_1
    move v1, p2

    .line 66
    .line 67
    .line 68
    :goto_0
    invoke-virtual {p0, p1, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlayInfoOnce(Ljava/util/List;I)V

    .line 69
    goto :goto_2

    .line 70
    .line 71
    .line 72
    :cond_2
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 73
    move-result-object p1

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayInfoIndex(I)V

    .line 77
    .line 78
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdWX(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 82
    goto :goto_2

    .line 83
    .line 84
    :cond_3
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 88
    move-result v0

    .line 89
    const/4 v2, 0x4

    .line 90
    .line 91
    if-ne v0, v2, :cond_7

    .line 92
    .line 93
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 97
    move-result v0

    .line 98
    .line 99
    if-lez v0, :cond_6

    .line 100
    .line 101
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 105
    move-result v0

    .line 106
    .line 107
    .line 108
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 109
    move-result-object v2

    .line 110
    .line 111
    const/16 v3, 0xd

    .line 112
    .line 113
    .line 114
    invoke-virtual {v2, v3}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 115
    move-result v2

    .line 116
    .line 117
    if-le v0, v2, :cond_4

    .line 118
    .line 119
    .line 120
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 121
    move-result-object p1

    .line 122
    .line 123
    .line 124
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayInfoIndex(I)V

    .line 125
    .line 126
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 127
    .line 128
    .line 129
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdTd1(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 130
    goto :goto_2

    .line 131
    .line 132
    :cond_4
    add-int/lit8 p2, p2, 0x1

    .line 133
    .line 134
    .line 135
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 136
    move-result v0

    .line 137
    .line 138
    if-ne p2, v0, :cond_5

    .line 139
    goto :goto_1

    .line 140
    :cond_5
    move v1, p2

    .line 141
    .line 142
    .line 143
    :goto_1
    invoke-virtual {p0, p1, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlayInfoOnce(Ljava/util/List;I)V

    .line 144
    goto :goto_2

    .line 145
    .line 146
    .line 147
    :cond_6
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 148
    move-result-object p1

    .line 149
    .line 150
    .line 151
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayInfoIndex(I)V

    .line 152
    .line 153
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K0:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 154
    .line 155
    .line 156
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdTd1(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 157
    :cond_7
    :goto_2
    return-void
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
.end method

.method public loadAdTd1(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V
    .locals 3

    .line 1
    .line 2
    new-instance v0, Lia/b;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0, p0}, Lia/b;-><init>(Landroid/app/Activity;)V

    .line 6
    .line 7
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 8
    .line 9
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 10
    .line 11
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->s:Landroid/widget/FrameLayout;

    .line 12
    .line 13
    const/16 v2, 0x8

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1, p1, v2}, Lia/b;->b(Landroid/widget/FrameLayout;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;I)V

    .line 17
    .line 18
    .line 19
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 20
    move-result-object p1

    .line 21
    .line 22
    .line 23
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 24
    move-result-object v0

    .line 25
    .line 26
    const/16 v1, 0xd

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 30
    move-result v0

    .line 31
    .line 32
    add-int/lit8 v0, v0, 0x1

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayInfoTd1Num(I)V

    .line 36
    return-void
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

.method public loadAdWX(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V
    .locals 10

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 8
    move-result-object v1

    .line 9
    .line 10
    const/16 v2, 0xc

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 14
    move-result v1

    .line 15
    .line 16
    add-int/lit8 v1, v1, 0x1

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/AdNumShowDao;->updatePlayInfoTdNum(I)V

    .line 20
    .line 21
    new-instance v0, Lja/c;

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, p0}, Lja/c;-><init>(Landroid/app/Activity;)V

    .line 25
    .line 26
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G:Lja/c;

    .line 27
    .line 28
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 29
    .line 30
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 31
    .line 32
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->s:Landroid/widget/FrameLayout;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1, p1}, Lja/c;->a(Landroid/widget/FrameLayout;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_type()I

    .line 39
    move-result v3

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 43
    move-result v4

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_id()I

    .line 47
    move-result v6

    .line 48
    const/4 v2, 0x7

    .line 49
    .line 50
    const/16 v5, 0x8

    .line 51
    const/4 v7, 0x1

    .line 52
    const/4 v8, 0x0

    .line 53
    const/4 v9, 0x0

    .line 54
    .line 55
    .line 56
    invoke-static/range {v2 .. v9}, Lha/c;->c(IIIIIIII)V

    .line 57
    .line 58
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->G:Lja/c;

    .line 59
    .line 60
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$n;

    .line 61
    .line 62
    .line 63
    invoke-direct {v1, p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$n;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v1}, Lja/c;->c(Lja/a;)V

    .line 67
    return-void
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

.method public loadClingAdLovin(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;IZ)V
    .locals 7

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 4
    move-result-object p4

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4, p3}, Lcom/moviecine/movieid/db/AdNumShowDao;->updateClingRewardIndex(I)V

    .line 8
    .line 9
    new-instance v0, Lia/c;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p2}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getSdk_ad_id()Ljava/lang/String;

    .line 13
    move-result-object p3

    .line 14
    .line 15
    .line 16
    invoke-direct {v0, p1, p3}, Lia/c;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 17
    .line 18
    new-instance v3, Lxa/a;

    .line 19
    const/4 p3, 0x0

    .line 20
    .line 21
    .line 22
    invoke-direct {v3, p0, p3, v0}, Lxa/a;-><init>(Landroid/content/Context;Lja/h;Lia/c;)V

    .line 23
    .line 24
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 25
    .line 26
    iget-object p3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p3}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 30
    move-result v5

    .line 31
    .line 32
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 33
    move-object v2, p2

    .line 34
    move-object v4, p1

    .line 35
    .line 36
    .line 37
    invoke-static/range {v0 .. v6}, Lha/a0;->c(Lia/c;Landroid/view/View;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;Lxa/a;Landroid/app/Activity;II)V

    .line 38
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
.end method

.method public loadClingAdType(Ljava/util/List;Landroid/app/Activity;IZ)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;",
            ">;",
            "Landroid/app/Activity;",
            "IZ)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    check-cast v0, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, 0x2

    .line 13
    .line 14
    if-ne v1, v3, :cond_3

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 18
    move-result v1

    .line 19
    .line 20
    if-lez v1, :cond_2

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 24
    move-result v1

    .line 25
    .line 26
    .line 27
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 28
    move-result-object v3

    .line 29
    .line 30
    const/16 v4, 0x6d

    .line 31
    .line 32
    .line 33
    invoke-virtual {v3, v4}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 34
    move-result v3

    .line 35
    .line 36
    if-le v1, v3, :cond_0

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, p2, v0, p3, p4}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdWx(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;IZ)V

    .line 40
    goto :goto_2

    .line 41
    .line 42
    :cond_0
    add-int/lit8 p3, p3, 0x1

    .line 43
    .line 44
    .line 45
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 46
    move-result v0

    .line 47
    .line 48
    if-ne p3, v0, :cond_1

    .line 49
    goto :goto_0

    .line 50
    :cond_1
    move v2, p3

    .line 51
    .line 52
    .line 53
    :goto_0
    invoke-virtual {p0, p1, p2, v2, p4}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdType(Ljava/util/List;Landroid/app/Activity;IZ)V

    .line 54
    goto :goto_2

    .line 55
    .line 56
    .line 57
    :cond_2
    invoke-virtual {p0, p2, v0, p3, p4}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdWx(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;IZ)V

    .line 58
    goto :goto_2

    .line 59
    .line 60
    .line 61
    :cond_3
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 62
    move-result v1

    .line 63
    const/4 v3, 0x4

    .line 64
    .line 65
    if-ne v1, v3, :cond_7

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 69
    move-result v1

    .line 70
    .line 71
    if-lez v1, :cond_6

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 75
    move-result v1

    .line 76
    .line 77
    .line 78
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 79
    move-result-object v3

    .line 80
    .line 81
    const/16 v4, 0x6e

    .line 82
    .line 83
    .line 84
    invoke-virtual {v3, v4}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 85
    move-result v3

    .line 86
    .line 87
    if-le v1, v3, :cond_4

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0, p2, v0, p3, p4}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdLovin(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;IZ)V

    .line 91
    goto :goto_2

    .line 92
    .line 93
    :cond_4
    add-int/lit8 p3, p3, 0x1

    .line 94
    .line 95
    .line 96
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 97
    move-result v0

    .line 98
    .line 99
    if-ne p3, v0, :cond_5

    .line 100
    goto :goto_1

    .line 101
    :cond_5
    move v2, p3

    .line 102
    .line 103
    .line 104
    :goto_1
    invoke-virtual {p0, p1, p2, v2, p4}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdType(Ljava/util/List;Landroid/app/Activity;IZ)V

    .line 105
    goto :goto_2

    .line 106
    .line 107
    .line 108
    :cond_6
    invoke-virtual {p0, p2, v0, p3, p4}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadClingAdLovin(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;IZ)V

    .line 109
    :cond_7
    :goto_2
    return-void
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
.end method

.method public loadClingAdWx(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;IZ)V
    .locals 7

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 4
    move-result-object p4

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4, p3}, Lcom/moviecine/movieid/db/AdNumShowDao;->updateClingRewardIndex(I)V

    .line 8
    .line 9
    new-instance v0, Lja/h;

    .line 10
    .line 11
    .line 12
    invoke-direct {v0, p1, p2}, Lja/h;-><init>(Landroid/app/Activity;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 13
    .line 14
    new-instance v3, Lxa/a;

    .line 15
    const/4 p1, 0x0

    .line 16
    .line 17
    .line 18
    invoke-direct {v3, p0, v0, p1}, Lxa/a;-><init>(Landroid/content/Context;Lja/h;Lia/c;)V

    .line 19
    .line 20
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 21
    .line 22
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 26
    move-result v5

    .line 27
    .line 28
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 29
    move-object v2, p2

    .line 30
    move-object v4, p0

    .line 31
    .line 32
    .line 33
    invoke-static/range {v0 .. v6}, Lha/a0;->d(Lja/h;Landroid/view/View;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;Lxa/a;Landroid/app/Activity;II)V

    .line 34
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
.end method

.method public loadFloatAdWX(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V
    .locals 2

    .line 1
    .line 2
    new-instance v0, Lja/d;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0, p0}, Lja/d;-><init>(Landroid/app/Activity;)V

    .line 6
    .line 7
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T0:Lja/d;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Lja/d;->c(Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;)V

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 14
    move-result-object p1

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    const/16 v1, 0x67

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 24
    move-result v0

    .line 25
    .line 26
    add-int/lit8 v0, v0, 0x1

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/db/AdNumShowDao;->updateWxFloatAdNum(I)V

    .line 30
    return-void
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
.end method

.method public loadVideoNext()V
    .locals 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 3
    .line 4
    if-eqz v0, :cond_d

    .line 5
    .line 6
    .line 7
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 8
    move-result v0

    .line 9
    .line 10
    if-lez v0, :cond_d

    .line 11
    .line 12
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 13
    .line 14
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 15
    .line 16
    .line 17
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 18
    move-result v1

    .line 19
    const/4 v2, 0x1

    .line 20
    sub-int/2addr v1, v2

    .line 21
    .line 22
    if-lt v0, v1, :cond_0

    .line 23
    .line 24
    .line 25
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    .line 33
    const v1, 0x7f1202c3

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 37
    move-result-object v0

    .line 38
    .line 39
    .line 40
    invoke-static {v0}, Lql/p;->b(Ljava/lang/CharSequence;)V

    .line 41
    return-void

    .line 42
    .line 43
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 44
    const/4 v1, 0x0

    .line 45
    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 50
    .line 51
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 52
    .line 53
    :cond_1
    iput-boolean v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q0:Z

    .line 54
    .line 55
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 56
    add-int/2addr v0, v2

    .line 57
    .line 58
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 59
    .line 60
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 61
    .line 62
    .line 63
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    move-result-object v0

    .line 65
    .line 66
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 70
    move-result v0

    .line 71
    .line 72
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 73
    .line 74
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0}, Lt/a;->S()V

    .line 78
    .line 79
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 80
    .line 81
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 82
    .line 83
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 84
    .line 85
    .line 86
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    move-result-object v3

    .line 88
    .line 89
    check-cast v3, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 93
    move-result-object v3

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, v3}, Lt/a;->Z(Ljava/lang/String;)V

    .line 97
    .line 98
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 99
    .line 100
    if-eqz v0, :cond_2

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoSkipEntry;->getProgress_head()I

    .line 104
    move-result v0

    .line 105
    .line 106
    if-lez v0, :cond_2

    .line 107
    .line 108
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 109
    .line 110
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->F:Lcom/moviecine/movieid/dbtable/VideoSkipEntry;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v3}, Lcom/moviecine/movieid/dbtable/VideoSkipEntry;->getProgress_head()I

    .line 114
    move-result v3

    .line 115
    .line 116
    mul-int/lit16 v3, v3, 0x3e8

    .line 117
    int-to-long v3, v3

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0, v3, v4}, Lt/a;->c0(J)V

    .line 121
    goto :goto_0

    .line 122
    .line 123
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 124
    .line 125
    const-wide/16 v3, 0x0

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0, v3, v4}, Lt/a;->c0(J)V

    .line 129
    .line 130
    :goto_0
    iput-boolean v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z0:Z

    .line 131
    .line 132
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 133
    .line 134
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 135
    .line 136
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 137
    .line 138
    const/16 v3, 0x8

    .line 139
    .line 140
    .line 141
    invoke-virtual {v0, v3}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->f(I)V

    .line 142
    .line 143
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 144
    .line 145
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 146
    .line 147
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 148
    .line 149
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 150
    .line 151
    .line 152
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 153
    move-result-object v3

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0, v3}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 157
    .line 158
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 159
    .line 160
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 161
    .line 162
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 166
    move-result v3

    .line 167
    .line 168
    iget v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 169
    .line 170
    .line 171
    invoke-virtual {v0, v3, v4}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Y0(II)V

    .line 172
    .line 173
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 174
    .line 175
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 176
    .line 177
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 178
    .line 179
    new-instance v3, Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    .line 184
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 185
    .line 186
    .line 187
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 188
    move-result-object v4

    .line 189
    .line 190
    .line 191
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    const-string v4, " "

    .line 194
    .line 195
    .line 196
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 199
    .line 200
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 201
    .line 202
    .line 203
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 204
    move-result-object v4

    .line 205
    .line 206
    check-cast v4, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 207
    .line 208
    .line 209
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 210
    move-result-object v4

    .line 211
    .line 212
    .line 213
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 217
    move-result-object v3

    .line 218
    .line 219
    .line 220
    invoke-virtual {v0, v3}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setTitle(Ljava/lang/String;)V

    .line 221
    .line 222
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 223
    .line 224
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 225
    .line 226
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 227
    .line 228
    iget-object v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 229
    .line 230
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 231
    .line 232
    .line 233
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 234
    move-result-object v4

    .line 235
    .line 236
    check-cast v4, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 237
    .line 238
    .line 239
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/VideoBean;->getCollection()I

    .line 240
    move-result v4

    .line 241
    .line 242
    .line 243
    invoke-virtual {v0, v3, v4}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->K0(II)V

    .line 244
    .line 245
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 246
    .line 247
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 248
    .line 249
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 250
    .line 251
    .line 252
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 253
    move-result v0

    .line 254
    .line 255
    if-nez v0, :cond_4

    .line 256
    .line 257
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 258
    .line 259
    if-eqz v0, :cond_3

    .line 260
    .line 261
    .line 262
    invoke-virtual {v0}, Lha/d0;->b()V

    .line 263
    .line 264
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 265
    .line 266
    .line 267
    :cond_3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->lookAdArrivalTime()V

    .line 268
    .line 269
    :cond_4
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 270
    .line 271
    if-eqz v0, :cond_5

    .line 272
    .line 273
    .line 274
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->is_share()I

    .line 275
    move-result v0

    .line 276
    .line 277
    if-ne v0, v2, :cond_5

    .line 278
    .line 279
    .line 280
    invoke-static {}, Lha/l0;->I()I

    .line 281
    move-result v0

    .line 282
    .line 283
    if-ne v0, v2, :cond_5

    .line 284
    .line 285
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 286
    .line 287
    .line 288
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 289
    .line 290
    goto/16 :goto_2

    .line 291
    .line 292
    .line 293
    :cond_5
    invoke-static {}, Lha/e;->a()V

    .line 294
    .line 295
    .line 296
    invoke-static {}, Lha/l0;->x()Z

    .line 297
    move-result v0

    .line 298
    .line 299
    if-nez v0, :cond_c

    .line 300
    .line 301
    .line 302
    invoke-static {}, Lha/l0;->F()I

    .line 303
    move-result v0

    .line 304
    .line 305
    .line 306
    invoke-static {}, Lha/l0;->A()I

    .line 307
    move-result v1

    .line 308
    .line 309
    if-lt v0, v1, :cond_6

    .line 310
    goto :goto_1

    .line 311
    .line 312
    .line 313
    :cond_6
    invoke-static {}, Lcom/moviecine/movieid/db/VideoAdLookDao;->getInstance()Lcom/moviecine/movieid/db/VideoAdLookDao;

    .line 314
    move-result-object v0

    .line 315
    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 320
    .line 321
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 322
    .line 323
    .line 324
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 325
    .line 326
    const-string v3, ""

    .line 327
    .line 328
    .line 329
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    .line 331
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 332
    .line 333
    .line 334
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 335
    .line 336
    .line 337
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 338
    move-result-object v1

    .line 339
    .line 340
    .line 341
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/db/VideoAdLookDao;->isExist(Ljava/lang/String;)Z

    .line 342
    move-result v0

    .line 343
    .line 344
    if-eqz v0, :cond_9

    .line 345
    .line 346
    .line 347
    invoke-static {}, Lha/l0;->N()I

    .line 348
    move-result v0

    .line 349
    .line 350
    if-nez v0, :cond_7

    .line 351
    .line 352
    .line 353
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 354
    .line 355
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 356
    .line 357
    .line 358
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 359
    goto :goto_2

    .line 360
    .line 361
    .line 362
    :cond_7
    invoke-static {}, Lha/l0;->h()I

    .line 363
    move-result v0

    .line 364
    .line 365
    if-ne v0, v2, :cond_8

    .line 366
    .line 367
    .line 368
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAd()V

    .line 369
    goto :goto_2

    .line 370
    .line 371
    .line 372
    :cond_8
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAdNew()V

    .line 373
    goto :goto_2

    .line 374
    .line 375
    :cond_9
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 376
    .line 377
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 378
    .line 379
    .line 380
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 381
    move-result-object v0

    .line 382
    .line 383
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 384
    .line 385
    .line 386
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->is_ad()I

    .line 387
    move-result v0

    .line 388
    .line 389
    if-ne v0, v2, :cond_a

    .line 390
    .line 391
    .line 392
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->noChangeAd()V

    .line 393
    goto :goto_2

    .line 394
    .line 395
    .line 396
    :cond_a
    invoke-static {}, Lha/l0;->h()I

    .line 397
    move-result v0

    .line 398
    .line 399
    if-ne v0, v2, :cond_b

    .line 400
    .line 401
    .line 402
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAd()V

    .line 403
    goto :goto_2

    .line 404
    .line 405
    .line 406
    :cond_b
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->selectLoadAdNew()V

    .line 407
    goto :goto_2

    .line 408
    .line 409
    .line 410
    :cond_c
    :goto_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 411
    .line 412
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 413
    .line 414
    .line 415
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

    .line 416
    :cond_d
    :goto_2
    return-void
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
    .line 1503
    .line 1504
    .line 1505
    .line 1506
    .line 1507
    .line 1508
    .line 1509
    .line 1510
    .line 1511
    .line 1512
    .line 1513
    .line 1514
    .line 1515
    .line 1516
    .line 1517
    .line 1518
    .line 1519
    .line 1520
    .line 1521
    .line 1522
    .line 1523
    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    .line 1529
    .line 1530
    .line 1531
    .line 1532
    .line 1533
    .line 1534
    .line 1535
    .line 1536
    .line 1537
    .line 1538
    .line 1539
    .line 1540
    .line 1541
    .line 1542
    .line 1543
    .line 1544
    .line 1545
    .line 1546
    .line 1547
    .line 1548
    .line 1549
    .line 1550
    .line 1551
    .line 1552
    .line 1553
    .line 1554
    .line 1555
    .line 1556
    .line 1557
    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    .line 1572
    .line 1573
    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    .line 1579
    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    .line 1744
    .line 1745
    .line 1746
    .line 1747
    .line 1748
    .line 1749
    .line 1750
    .line 1751
    .line 1752
    .line 1753
    .line 1754
    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    .line 1760
    .line 1761
    .line 1762
    .line 1763
    .line 1764
    .line 1765
    .line 1766
    .line 1767
    .line 1768
    .line 1769
    .line 1770
    .line 1771
    .line 1772
    .line 1773
    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    .line 1797
    .line 1798
    .line 1799
    .line 1800
    .line 1801
    .line 1802
    .line 1803
    .line 1804
    .line 1805
    .line 1806
    .line 1807
    .line 1808
    .line 1809
    .line 1810
    .line 1811
    .line 1812
    .line 1813
    .line 1814
    .line 1815
    .line 1816
    .line 1817
    .line 1818
    .line 1819
    .line 1820
    .line 1821
    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    .line 1827
    .line 1828
    .line 1829
    .line 1830
    .line 1831
    .line 1832
    .line 1833
    .line 1834
    .line 1835
    .line 1836
    .line 1837
    .line 1838
    .line 1839
    .line 1840
    .line 1841
    .line 1842
    .line 1843
    .line 1844
    .line 1845
    .line 1846
    .line 1847
    .line 1848
    .line 1849
    .line 1850
    .line 1851
    .line 1852
    .line 1853
    .line 1854
    .line 1855
    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
    .line 1911
    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    .line 1918
    .line 1919
    .line 1920
    .line 1921
    .line 1922
    .line 1923
    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    .line 1932
    .line 1933
    .line 1934
    .line 1935
    .line 1936
    .line 1937
    .line 1938
    .line 1939
    .line 1940
    .line 1941
    .line 1942
    .line 1943
    .line 1944
    .line 1945
    .line 1946
    .line 1947
    .line 1948
    .line 1949
    .line 1950
    .line 1951
    .line 1952
    .line 1953
    .line 1954
    .line 1955
    .line 1956
    .line 1957
    .line 1958
    .line 1959
    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    .line 1965
    .line 1966
    .line 1967
    .line 1968
    .line 1969
    .line 1970
    .line 1971
    .line 1972
    .line 1973
    .line 1974
    .line 1975
    .line 1976
    .line 1977
    .line 1978
    .line 1979
    .line 1980
    .line 1981
    .line 1982
    .line 1983
    .line 1984
    .line 1985
    .line 1986
    .line 1987
    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    .line 2004
    .line 2005
    .line 2006
    .line 2007
    .line 2008
    .line 2009
    .line 2010
    .line 2011
    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    .line 2017
    .line 2018
    .line 2019
    .line 2020
.end method

.method public lookAdArrivalTime()V
    .locals 4

    .line 1
    .line 2
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 18
    move-result v0

    .line 19
    .line 20
    if-lez v0, :cond_1

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 23
    .line 24
    if-nez v0, :cond_0

    .line 25
    .line 26
    new-instance v0, Lha/d0;

    .line 27
    .line 28
    .line 29
    invoke-direct {v0}, Lha/d0;-><init>()V

    .line 30
    .line 31
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 32
    .line 33
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 34
    .line 35
    .line 36
    const-wide/32 v1, 0x2bf20

    .line 37
    .line 38
    new-instance v3, Lu9/a;

    .line 39
    .line 40
    .line 41
    invoke-direct {v3, p0}, Lu9/a;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v1, v2, v3}, Lha/d0;->c(JLha/d0$b;)V

    .line 45
    :cond_1
    return-void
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
.end method

.method public final m2()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lt/a;->h0()Lt/a;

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
.end method

.method public noChangeAd()V
    .locals 10

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->h()I

    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    .line 7
    if-ne v0, v1, :cond_1

    .line 8
    .line 9
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 10
    .line 11
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 12
    .line 13
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 17
    move-result v0

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    return-void

    .line 21
    :cond_0
    const/4 v1, 0x0

    .line 22
    const/4 v2, 0x0

    .line 23
    .line 24
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 25
    .line 26
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 27
    .line 28
    iget-object v4, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 29
    .line 30
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 31
    .line 32
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 33
    .line 34
    iget-object v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 35
    .line 36
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 37
    .line 38
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 39
    move-object v0, p0

    .line 40
    move-object v3, p0

    .line 41
    .line 42
    .line 43
    invoke-virtual/range {v0 .. v9}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 44
    goto :goto_0

    .line 45
    :cond_1
    const/4 v1, 0x0

    .line 46
    const/4 v2, 0x1

    .line 47
    .line 48
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 49
    .line 50
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 51
    .line 52
    iget-object v4, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 53
    .line 54
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 55
    .line 56
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 57
    .line 58
    iget-object v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 59
    .line 60
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 61
    .line 62
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 63
    move-object v0, p0

    .line 64
    move-object v3, p0

    .line 65
    .line 66
    .line 67
    invoke-virtual/range {v0 .. v9}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 68
    :goto_0
    return-void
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
.end method

.method public onBackPressed()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lt/a;->I()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 14
    .line 15
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    .line 20
    invoke-interface {v0}, Ltk/f;->release()V

    .line 21
    const/4 v0, 0x0

    .line 22
    .line 23
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 24
    :cond_1
    return-void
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
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    .line 7
    .line 8
    const-string/jumbo v2, "unSelect"

    .line 9
    .line 10
    .line 11
    const v3, 0x7f0802e6

    .line 12
    .line 13
    .line 14
    const v4, 0x7f0802e7

    .line 15
    .line 16
    const-wide/16 v5, 0x2710

    .line 17
    .line 18
    const/16 v7, 0x8

    .line 19
    const/4 v9, 0x5

    .line 20
    .line 21
    const-string v8, "select"

    .line 22
    const/4 v10, 0x0

    .line 23
    .line 24
    .line 25
    sparse-switch v0, :sswitch_data_0

    .line 26
    .line 27
    goto/16 :goto_1

    .line 28
    .line 29
    :sswitch_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 30
    .line 31
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 32
    .line 33
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->Z:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

    .line 37
    .line 38
    goto/16 :goto_1

    .line 39
    .line 40
    :sswitch_1
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 41
    .line 42
    .line 43
    invoke-direct {v0, p0, p0}, Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    .line 44
    .line 45
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;->show()V

    .line 49
    .line 50
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 51
    .line 52
    if-eqz v0, :cond_0

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 56
    move-result-object v0

    .line 57
    .line 58
    if-eqz v0, :cond_0

    .line 59
    .line 60
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 64
    move-result-object v0

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v10}, Ll3/t0;->setPlayWhenReady(Z)V

    .line 68
    .line 69
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 70
    .line 71
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$e;

    .line 72
    .line 73
    .line 74
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$e;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 78
    .line 79
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 80
    .line 81
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$f;

    .line 82
    .line 83
    .line 84
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$f;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;->i(Lcom/moviecine/movieid/widgets/dialog/BarrageDialog$d;)V

    .line 88
    .line 89
    goto/16 :goto_1

    .line 90
    .line 91
    :sswitch_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 92
    .line 93
    if-nez v0, :cond_1

    .line 94
    .line 95
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/g;

    .line 96
    .line 97
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 98
    .line 99
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Y:Landroid/widget/TextView;

    .line 100
    .line 101
    .line 102
    invoke-direct {v0, p0, v1, v2}, Lcom/moviecine/movieid/widgets/dialog/g;-><init>(Landroid/content/Context;Lt/a;Landroid/widget/TextView;)V

    .line 103
    .line 104
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 105
    .line 106
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 107
    .line 108
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 109
    .line 110
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 111
    .line 112
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->l:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v0, v1, v9, v10, v10}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 116
    .line 117
    goto/16 :goto_1

    .line 118
    .line 119
    :sswitch_3
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 120
    .line 121
    if-eqz v0, :cond_8

    .line 122
    .line 123
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 127
    move-result v0

    .line 128
    .line 129
    if-eq v0, v1, :cond_3

    .line 130
    .line 131
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 135
    move-result v0

    .line 136
    const/4 v1, 0x2

    .line 137
    .line 138
    if-eq v0, v1, :cond_3

    .line 139
    .line 140
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 144
    move-result v0

    .line 145
    const/4 v1, 0x4

    .line 146
    .line 147
    if-ne v0, v1, :cond_2

    .line 148
    goto :goto_0

    .line 149
    .line 150
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 154
    move-result v0

    .line 155
    const/4 v1, 0x3

    .line 156
    .line 157
    if-ne v0, v1, :cond_8

    .line 158
    .line 159
    new-instance v6, Lcom/moviecine/movieid/widgets/dialog/e;

    .line 160
    .line 161
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 162
    .line 163
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getCoverUrl()Ljava/lang/String;

    .line 167
    move-result-object v3

    .line 168
    .line 169
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 173
    move-result-object v4

    .line 174
    .line 175
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 176
    .line 177
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 178
    .line 179
    iget-object v0, v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 183
    move-result-object v0

    .line 184
    .line 185
    check-cast v0, Ljava/lang/Integer;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 189
    move-result v5

    .line 190
    move-object v0, v6

    .line 191
    move-object v1, p0

    .line 192
    .line 193
    .line 194
    invoke-direct/range {v0 .. v5}, Lcom/moviecine/movieid/widgets/dialog/e;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;I)V

    .line 195
    .line 196
    iput-object v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t:Lcom/moviecine/movieid/widgets/dialog/e;

    .line 197
    .line 198
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 199
    .line 200
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 201
    .line 202
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->o:Landroid/widget/ImageView;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v6, v0, v9, v10, v10}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 206
    .line 207
    goto/16 :goto_1

    .line 208
    .line 209
    :cond_3
    :goto_0
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/d;

    .line 210
    .line 211
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 212
    .line 213
    iget-object v2, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 214
    .line 215
    check-cast v2, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 216
    .line 217
    iget-object v2, v2, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->A:Landroidx/databinding/ObservableField;

    .line 218
    .line 219
    .line 220
    invoke-virtual {v2}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 221
    move-result-object v2

    .line 222
    .line 223
    check-cast v2, Ljava/lang/Integer;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 227
    move-result v2

    .line 228
    .line 229
    .line 230
    invoke-direct {v0, p0, v1, v2}, Lcom/moviecine/movieid/widgets/dialog/d;-><init>(Landroid/content/Context;Ljava/util/List;I)V

    .line 231
    .line 232
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s:Lcom/moviecine/movieid/widgets/dialog/d;

    .line 233
    .line 234
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 235
    .line 236
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 237
    .line 238
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->o:Landroid/widget/ImageView;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v0, v1, v9, v10, v10}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 242
    .line 243
    goto/16 :goto_1

    .line 244
    .line 245
    :sswitch_4
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 246
    .line 247
    if-nez v0, :cond_4

    .line 248
    .line 249
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/b;

    .line 250
    .line 251
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 252
    .line 253
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C0:Ljava/lang/String;

    .line 254
    .line 255
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->D0:Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    invoke-direct {v0, p0, v1, v2, v3}, Lcom/moviecine/movieid/widgets/dialog/b;-><init>(Landroid/content/Context;Lt/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    .line 260
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 261
    .line 262
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$d;

    .line 263
    .line 264
    .line 265
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$d;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 266
    .line 267
    .line 268
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/widgets/dialog/b;->b(Lcom/moviecine/movieid/widgets/dialog/b$c;)V

    .line 269
    .line 270
    :cond_4
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 271
    .line 272
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 273
    .line 274
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 275
    .line 276
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->l:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 277
    .line 278
    .line 279
    invoke-virtual {v0, v1, v9, v10, v10}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 280
    .line 281
    goto/16 :goto_1

    .line 282
    .line 283
    :sswitch_5
    new-instance v11, Lcom/moviecine/movieid/widgets/dialog/f;

    .line 284
    .line 285
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 286
    .line 287
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 288
    move-object v4, v0

    .line 289
    .line 290
    check-cast v4, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 291
    .line 292
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 293
    .line 294
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 295
    .line 296
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 297
    .line 298
    iget-object v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 299
    .line 300
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 301
    .line 302
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 303
    .line 304
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 305
    .line 306
    .line 307
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 308
    move-result-object v0

    .line 309
    .line 310
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 311
    .line 312
    .line 313
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 314
    move-result-object v8

    .line 315
    move-object v0, v11

    .line 316
    move-object v1, p0

    .line 317
    move-object v2, p0

    .line 318
    .line 319
    .line 320
    invoke-direct/range {v0 .. v8}, Lcom/moviecine/movieid/widgets/dialog/f;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Landroid/content/Context;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;Lcom/moviecine/movieid/widgets/dialog/c;ILjava/lang/String;)V

    .line 321
    .line 322
    iput-object v11, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 323
    .line 324
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 325
    .line 326
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 327
    .line 328
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->l:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 329
    .line 330
    .line 331
    invoke-virtual {v11, v0, v9, v10, v10}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 332
    .line 333
    goto/16 :goto_1

    .line 334
    .line 335
    :sswitch_6
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 336
    .line 337
    .line 338
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 339
    move-result-object v0

    .line 340
    .line 341
    .line 342
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 343
    move-result v0

    .line 344
    .line 345
    if-nez v0, :cond_8

    .line 346
    .line 347
    .line 348
    invoke-virtual {p0, v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j2(I)V

    .line 349
    .line 350
    goto/16 :goto_1

    .line 351
    .line 352
    :sswitch_7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 353
    .line 354
    .line 355
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 356
    move-result-object v0

    .line 357
    .line 358
    .line 359
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 360
    move-result v0

    .line 361
    .line 362
    if-nez v0, :cond_8

    .line 363
    .line 364
    .line 365
    invoke-virtual {p0, v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j2(I)V

    .line 366
    .line 367
    goto/16 :goto_1

    .line 368
    .line 369
    :sswitch_8
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 370
    .line 371
    if-eqz v0, :cond_8

    .line 372
    .line 373
    .line 374
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadVideoNext()V

    .line 375
    .line 376
    goto/16 :goto_1

    .line 377
    .line 378
    :sswitch_9
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 379
    .line 380
    .line 381
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;-><init>(Landroid/content/Context;)V

    .line 382
    .line 383
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 384
    .line 385
    .line 386
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 387
    .line 388
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 389
    .line 390
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;

    .line 391
    .line 392
    .line 393
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$g;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V

    .line 394
    .line 395
    .line 396
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;->i(Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog$d;)V

    .line 397
    .line 398
    goto/16 :goto_1

    .line 399
    .line 400
    :sswitch_a
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 401
    .line 402
    .line 403
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 404
    move-result-object v0

    .line 405
    .line 406
    .line 407
    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 408
    move-result v0

    .line 409
    .line 410
    if-eqz v0, :cond_5

    .line 411
    .line 412
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 413
    .line 414
    .line 415
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 416
    .line 417
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 418
    .line 419
    .line 420
    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 421
    .line 422
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 426
    .line 427
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 431
    .line 432
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 433
    .line 434
    .line 435
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 436
    .line 437
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 438
    .line 439
    .line 440
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 441
    .line 442
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 443
    .line 444
    if-eqz v0, :cond_8

    .line 445
    .line 446
    .line 447
    invoke-interface {v0}, Ltk/f;->hide()V

    .line 448
    .line 449
    goto/16 :goto_1

    .line 450
    .line 451
    :cond_5
    iget-boolean v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0:Z

    .line 452
    .line 453
    if-nez v0, :cond_6

    .line 454
    .line 455
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 456
    .line 457
    check-cast v0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 458
    .line 459
    iget v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 460
    .line 461
    iget v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 462
    .line 463
    .line 464
    invoke-virtual {v0, v2, v3}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->K0(II)V

    .line 465
    .line 466
    iput-boolean v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0:Z

    .line 467
    .line 468
    :cond_6
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 469
    .line 470
    .line 471
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 472
    .line 473
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 474
    .line 475
    .line 476
    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 477
    .line 478
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 479
    .line 480
    .line 481
    invoke-virtual {v0, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 482
    .line 483
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 484
    .line 485
    .line 486
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 487
    .line 488
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 489
    .line 490
    .line 491
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 492
    .line 493
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 494
    .line 495
    .line 496
    invoke-virtual {v0, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 497
    .line 498
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 499
    .line 500
    if-eqz v0, :cond_8

    .line 501
    .line 502
    .line 503
    invoke-interface {v0}, Ltk/f;->show()V

    .line 504
    .line 505
    goto/16 :goto_1

    .line 506
    .line 507
    :sswitch_b
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 508
    .line 509
    .line 510
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 511
    move-result-object v0

    .line 512
    .line 513
    .line 514
    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 515
    move-result v0

    .line 516
    .line 517
    if-eqz v0, :cond_7

    .line 518
    .line 519
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 520
    .line 521
    .line 522
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 523
    .line 524
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 525
    .line 526
    .line 527
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 528
    .line 529
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 530
    .line 531
    .line 532
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 533
    .line 534
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 535
    .line 536
    .line 537
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 538
    .line 539
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 540
    .line 541
    .line 542
    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 543
    .line 544
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 545
    .line 546
    .line 547
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 548
    .line 549
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 550
    .line 551
    if-eqz v0, :cond_8

    .line 552
    .line 553
    .line 554
    invoke-interface {v0}, Ltk/f;->hide()V

    .line 555
    goto :goto_1

    .line 556
    .line 557
    :cond_7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 558
    .line 559
    .line 560
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 561
    .line 562
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 563
    .line 564
    .line 565
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 566
    .line 567
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P:Landroid/widget/ImageView;

    .line 568
    .line 569
    .line 570
    invoke-virtual {v0, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 571
    .line 572
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 573
    .line 574
    .line 575
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 576
    .line 577
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 578
    .line 579
    .line 580
    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 581
    .line 582
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 583
    .line 584
    .line 585
    invoke-virtual {v0, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 586
    .line 587
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 588
    .line 589
    if-eqz v0, :cond_8

    .line 590
    .line 591
    .line 592
    invoke-interface {v0}, Ltk/f;->show()V

    .line 593
    goto :goto_1

    .line 594
    .line 595
    .line 596
    :sswitch_c
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 597
    goto :goto_1

    .line 598
    .line 599
    :sswitch_d
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 600
    .line 601
    .line 602
    invoke-virtual {v0}, Lt/a;->z()J

    .line 603
    move-result-wide v0

    .line 604
    sub-long/2addr v0, v5

    .line 605
    .line 606
    const-wide/16 v2, 0x0

    .line 607
    .line 608
    cmp-long v0, v0, v2

    .line 609
    .line 610
    if-ltz v0, :cond_8

    .line 611
    .line 612
    .line 613
    invoke-static {p0}, Ls/e;->k(Landroid/content/Context;)Z

    .line 614
    move-result v0

    .line 615
    .line 616
    if-eqz v0, :cond_8

    .line 617
    .line 618
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 619
    .line 620
    .line 621
    invoke-virtual {v0}, Lt/a;->z()J

    .line 622
    move-result-wide v1

    .line 623
    sub-long/2addr v1, v5

    .line 624
    .line 625
    .line 626
    invoke-virtual {v0, v1, v2}, Lt/a;->V(J)V

    .line 627
    goto :goto_1

    .line 628
    .line 629
    :sswitch_e
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 630
    .line 631
    .line 632
    invoke-virtual {v0}, Lt/a;->z()J

    .line 633
    move-result-wide v0

    .line 634
    add-long/2addr v0, v5

    .line 635
    .line 636
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 637
    .line 638
    .line 639
    invoke-virtual {v2}, Lt/a;->A()J

    .line 640
    move-result-wide v2

    .line 641
    .line 642
    cmp-long v0, v0, v2

    .line 643
    .line 644
    if-gtz v0, :cond_8

    .line 645
    .line 646
    .line 647
    invoke-static {p0}, Ls/e;->k(Landroid/content/Context;)Z

    .line 648
    move-result v0

    .line 649
    .line 650
    if-eqz v0, :cond_8

    .line 651
    .line 652
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 653
    .line 654
    .line 655
    invoke-virtual {v0}, Lt/a;->z()J

    .line 656
    move-result-wide v1

    .line 657
    add-long/2addr v1, v5

    .line 658
    .line 659
    .line 660
    invoke-virtual {v0, v1, v2}, Lt/a;->V(J)V

    .line 661
    goto :goto_1

    .line 662
    .line 663
    .line 664
    :sswitch_f
    invoke-static {p0}, Lha/e;->z(Landroid/content/Context;)V

    .line 665
    :cond_8
    :goto_1
    return-void

    .line 666
    nop

    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    :sswitch_data_0
    .sparse-switch
        0x7f0a01ea -> :sswitch_f
        0x7f0a0278 -> :sswitch_e
        0x7f0a0279 -> :sswitch_d
        0x7f0a038d -> :sswitch_c
        0x7f0a038f -> :sswitch_b
        0x7f0a0390 -> :sswitch_a
        0x7f0a0391 -> :sswitch_9
        0x7f0a039c -> :sswitch_8
        0x7f0a03aa -> :sswitch_7
        0x7f0a03ab -> :sswitch_6
        0x7f0a03c7 -> :sswitch_5
        0x7f0a03f6 -> :sswitch_4
        0x7f0a0407 -> :sswitch_3
        0x7f0a0644 -> :sswitch_2
        0x7f0a0741 -> :sswitch_1
        0x7f0a0770 -> :sswitch_0
    .end sparse-switch
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lt/a;->J(Landroid/content/res/Configuration;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 11
    .line 12
    .line 13
    invoke-static {p0}, Ls/e;->k(Landroid/content/Context;)Z

    .line 14
    move-result p1

    .line 15
    .line 16
    .line 17
    const-string/jumbo v0, "wangyi"

    .line 18
    const/4 v1, 0x0

    .line 19
    .line 20
    const/16 v2, 0x8

    .line 21
    .line 22
    if-eqz p1, :cond_d

    .line 23
    .line 24
    .line 25
    const-string/jumbo p1, "\u6a2a\u5c4f"

    .line 26
    .line 27
    .line 28
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 31
    .line 32
    if-eqz p1, :cond_1

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 36
    move-result-object p1

    .line 37
    .line 38
    if-eqz p1, :cond_1

    .line 39
    .line 40
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 44
    move-result-object p1

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 48
    move-result-object p1

    .line 49
    .line 50
    if-eqz p1, :cond_1

    .line 51
    .line 52
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 56
    move-result-object p1

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 60
    move-result-object p1

    .line 61
    const/4 v0, 0x1

    .line 62
    .line 63
    .line 64
    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->setFull(Z)V

    .line 65
    .line 66
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e0:Landroid/widget/RelativeLayout;

    .line 67
    .line 68
    if-eqz p1, :cond_2

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 72
    .line 73
    :cond_2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->f0:Landroid/widget/RelativeLayout;

    .line 74
    .line 75
    if-eqz p1, :cond_3

    .line 76
    .line 77
    .line 78
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 79
    .line 80
    :cond_3
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->O:Landroid/widget/ImageView;

    .line 81
    .line 82
    if-eqz p1, :cond_4

    .line 83
    .line 84
    .line 85
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 86
    .line 87
    :cond_4
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M:Landroid/widget/ImageView;

    .line 88
    .line 89
    if-eqz p1, :cond_5

    .line 90
    .line 91
    .line 92
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 93
    .line 94
    :cond_5
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J:Landroid/widget/LinearLayout;

    .line 95
    .line 96
    if-eqz p1, :cond_6

    .line 97
    .line 98
    .line 99
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 100
    .line 101
    :cond_6
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L:Landroid/widget/LinearLayout;

    .line 102
    .line 103
    if-eqz p1, :cond_7

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 107
    .line 108
    :cond_7
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 109
    .line 110
    if-eqz p1, :cond_8

    .line 111
    .line 112
    .line 113
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 114
    .line 115
    :cond_8
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 116
    .line 117
    if-eqz p1, :cond_9

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 121
    .line 122
    :cond_9
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 123
    .line 124
    if-eqz p1, :cond_a

    .line 125
    .line 126
    .line 127
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 128
    .line 129
    :cond_a
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 130
    .line 131
    if-eqz p1, :cond_b

    .line 132
    .line 133
    .line 134
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    .line 135
    move-result p1

    .line 136
    .line 137
    if-eqz p1, :cond_b

    .line 138
    .line 139
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 140
    .line 141
    .line 142
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V

    .line 143
    .line 144
    :cond_b
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 145
    .line 146
    if-eqz p1, :cond_c

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    .line 150
    move-result p1

    .line 151
    .line 152
    if-eqz p1, :cond_c

    .line 153
    .line 154
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 155
    .line 156
    .line 157
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V

    .line 158
    .line 159
    :cond_c
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->i:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 160
    .line 161
    if-eqz p1, :cond_1f

    .line 162
    .line 163
    .line 164
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getType_pid()I

    .line 165
    move-result p1

    .line 166
    .line 167
    if-eqz p1, :cond_1f

    .line 168
    .line 169
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N:Landroid/widget/ImageView;

    .line 170
    .line 171
    if-eqz p1, :cond_1f

    .line 172
    .line 173
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z:Landroid/widget/TextView;

    .line 174
    .line 175
    if-eqz v0, :cond_1f

    .line 176
    .line 177
    .line 178
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 179
    .line 180
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z:Landroid/widget/TextView;

    .line 181
    .line 182
    .line 183
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 184
    .line 185
    goto/16 :goto_0

    .line 186
    .line 187
    .line 188
    :cond_d
    const-string/jumbo p1, "\u7ad6\u5c4f"

    .line 189
    .line 190
    .line 191
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    .line 193
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 194
    .line 195
    if-eqz p1, :cond_e

    .line 196
    .line 197
    .line 198
    invoke-virtual {p1}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 199
    move-result-object p1

    .line 200
    .line 201
    if-eqz p1, :cond_e

    .line 202
    .line 203
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 204
    .line 205
    .line 206
    invoke-virtual {p1}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 207
    move-result-object p1

    .line 208
    .line 209
    .line 210
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 211
    move-result-object p1

    .line 212
    .line 213
    if-eqz p1, :cond_e

    .line 214
    .line 215
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 216
    .line 217
    .line 218
    invoke-virtual {p1}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 219
    move-result-object p1

    .line 220
    .line 221
    .line 222
    invoke-virtual {p1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getPlaybackControlView()Lcom/google/android/exoplayer2/ui/PlayerControlView;

    .line 223
    move-result-object p1

    .line 224
    .line 225
    .line 226
    invoke-virtual {p1, v1}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->setFull(Z)V

    .line 227
    .line 228
    :cond_e
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e0:Landroid/widget/RelativeLayout;

    .line 229
    .line 230
    if-eqz p1, :cond_f

    .line 231
    .line 232
    .line 233
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 234
    .line 235
    :cond_f
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->f0:Landroid/widget/RelativeLayout;

    .line 236
    .line 237
    if-eqz p1, :cond_10

    .line 238
    .line 239
    .line 240
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 241
    .line 242
    :cond_10
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->O:Landroid/widget/ImageView;

    .line 243
    .line 244
    if-eqz p1, :cond_11

    .line 245
    const/4 v0, 0x4

    .line 246
    .line 247
    .line 248
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 249
    .line 250
    :cond_11
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->M:Landroid/widget/ImageView;

    .line 251
    .line 252
    if-eqz p1, :cond_12

    .line 253
    .line 254
    .line 255
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 256
    .line 257
    :cond_12
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N:Landroid/widget/ImageView;

    .line 258
    .line 259
    if-eqz p1, :cond_13

    .line 260
    .line 261
    .line 262
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 263
    .line 264
    :cond_13
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J:Landroid/widget/LinearLayout;

    .line 265
    .line 266
    if-eqz p1, :cond_14

    .line 267
    .line 268
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z:Landroid/widget/TextView;

    .line 269
    .line 270
    if-eqz v0, :cond_14

    .line 271
    .line 272
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K:Landroid/widget/LinearLayout;

    .line 273
    .line 274
    if-eqz v0, :cond_14

    .line 275
    .line 276
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L:Landroid/widget/LinearLayout;

    .line 277
    .line 278
    if-eqz v0, :cond_14

    .line 279
    .line 280
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 281
    .line 282
    if-eqz v0, :cond_14

    .line 283
    .line 284
    .line 285
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 286
    .line 287
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z:Landroid/widget/TextView;

    .line 288
    .line 289
    .line 290
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 291
    .line 292
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->K:Landroid/widget/LinearLayout;

    .line 293
    .line 294
    .line 295
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 296
    .line 297
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->L:Landroid/widget/LinearLayout;

    .line 298
    .line 299
    .line 300
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 301
    .line 302
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 303
    .line 304
    .line 305
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 306
    .line 307
    :cond_14
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q:Landroid/widget/ImageView;

    .line 308
    .line 309
    if-eqz p1, :cond_15

    .line 310
    .line 311
    .line 312
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 313
    move-result-object p1

    .line 314
    .line 315
    const-string v0, "select"

    .line 316
    .line 317
    .line 318
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 319
    move-result p1

    .line 320
    .line 321
    if-eqz p1, :cond_15

    .line 322
    .line 323
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->R:Landroid/widget/ImageView;

    .line 324
    .line 325
    .line 326
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 327
    .line 328
    :cond_15
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 329
    .line 330
    if-eqz p1, :cond_16

    .line 331
    .line 332
    .line 333
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    .line 334
    move-result p1

    .line 335
    .line 336
    if-eqz p1, :cond_16

    .line 337
    .line 338
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 339
    .line 340
    .line 341
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V

    .line 342
    .line 343
    :cond_16
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 344
    .line 345
    if-eqz p1, :cond_17

    .line 346
    .line 347
    .line 348
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 349
    move-result p1

    .line 350
    .line 351
    if-eqz p1, :cond_17

    .line 352
    .line 353
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 354
    .line 355
    .line 356
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 357
    .line 358
    :cond_17
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 359
    .line 360
    if-eqz p1, :cond_19

    .line 361
    .line 362
    .line 363
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 364
    move-result p1

    .line 365
    .line 366
    if-eqz p1, :cond_18

    .line 367
    .line 368
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 369
    .line 370
    .line 371
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 372
    .line 373
    :cond_18
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 374
    .line 375
    iget-object p1, p1, Lcom/moviecine/movieid/widgets/dialog/f;->w:Lwa/k;

    .line 376
    .line 377
    if-eqz p1, :cond_19

    .line 378
    .line 379
    .line 380
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 381
    move-result p1

    .line 382
    .line 383
    if-eqz p1, :cond_19

    .line 384
    .line 385
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 386
    .line 387
    iget-object p1, p1, Lcom/moviecine/movieid/widgets/dialog/f;->w:Lwa/k;

    .line 388
    .line 389
    .line 390
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 391
    .line 392
    :cond_19
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 393
    .line 394
    if-eqz p1, :cond_1a

    .line 395
    .line 396
    .line 397
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 398
    move-result p1

    .line 399
    .line 400
    if-eqz p1, :cond_1a

    .line 401
    .line 402
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 403
    .line 404
    .line 405
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 406
    .line 407
    :cond_1a
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s:Lcom/moviecine/movieid/widgets/dialog/d;

    .line 408
    .line 409
    if-eqz p1, :cond_1b

    .line 410
    .line 411
    .line 412
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 413
    move-result p1

    .line 414
    .line 415
    if-eqz p1, :cond_1b

    .line 416
    .line 417
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s:Lcom/moviecine/movieid/widgets/dialog/d;

    .line 418
    .line 419
    .line 420
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 421
    .line 422
    :cond_1b
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 423
    .line 424
    if-eqz p1, :cond_1c

    .line 425
    .line 426
    .line 427
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 428
    move-result p1

    .line 429
    .line 430
    if-eqz p1, :cond_1c

    .line 431
    .line 432
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 433
    .line 434
    .line 435
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 436
    .line 437
    :cond_1c
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t:Lcom/moviecine/movieid/widgets/dialog/e;

    .line 438
    .line 439
    if-eqz p1, :cond_1d

    .line 440
    .line 441
    .line 442
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 443
    move-result p1

    .line 444
    .line 445
    if-eqz p1, :cond_1d

    .line 446
    .line 447
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t:Lcom/moviecine/movieid/widgets/dialog/e;

    .line 448
    .line 449
    .line 450
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 451
    .line 452
    :cond_1d
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 453
    .line 454
    if-eqz p1, :cond_1e

    .line 455
    .line 456
    .line 457
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 458
    move-result p1

    .line 459
    .line 460
    if-eqz p1, :cond_1e

    .line 461
    .line 462
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 463
    .line 464
    .line 465
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 466
    .line 467
    :cond_1e
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T:Landroid/widget/ImageView;

    .line 468
    .line 469
    if-eqz p1, :cond_1f

    .line 470
    .line 471
    .line 472
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 473
    :cond_1f
    :goto_0
    return-void
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 4
    const/4 p1, 0x0

    .line 5
    .line 6
    .line 7
    const v0, 0x7f060036

    .line 8
    .line 9
    .line 10
    invoke-static {p0, p1, v0}, Lql/l;->d(Landroid/app/Activity;ZI)V

    .line 11
    .line 12
    const-string p1, "audio"

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 16
    move-result-object p1

    .line 17
    .line 18
    check-cast p1, Landroid/media/AudioManager;

    .line 19
    .line 20
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h0:Landroid/media/AudioManager;

    .line 21
    return-void
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public onDestroy()V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->onDestroy()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 6
    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 16
    .line 17
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 18
    .line 19
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getLeLinkVisibilty()Z

    .line 23
    move-result v0

    .line 24
    .line 25
    if-nez v0, :cond_0

    .line 26
    .line 27
    sget-object v0, Lcom/moviecine/movieid/ui/MainActivity;->mClingPlayControl:Ls8/a;

    .line 28
    .line 29
    if-nez v0, :cond_0

    .line 30
    .line 31
    .line 32
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 33
    move-result-object v0

    .line 34
    .line 35
    new-instance v1, Ln9/y;

    .line 36
    .line 37
    .line 38
    invoke-direct {v1}, Ln9/y;-><init>()V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Ldl/a;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Lt/a;->F()Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 47
    move-result-object v0

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->K()V

    .line 51
    .line 52
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0}, Lt/a;->K()V

    .line 56
    .line 57
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 58
    const/4 v1, 0x0

    .line 59
    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Lha/d0;->b()V

    .line 64
    .line 65
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 66
    .line 67
    :cond_3
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 68
    .line 69
    if-eqz v0, :cond_4

    .line 70
    .line 71
    .line 72
    invoke-interface {v0}, Ltk/f;->release()V

    .line 73
    .line 74
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 75
    .line 76
    :cond_4
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k:Lwa/j;

    .line 77
    .line 78
    if-eqz v0, :cond_5

    .line 79
    .line 80
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k:Lwa/j;

    .line 81
    .line 82
    :cond_5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t:Lcom/moviecine/movieid/widgets/dialog/e;

    .line 83
    .line 84
    if-eqz v0, :cond_6

    .line 85
    .line 86
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t:Lcom/moviecine/movieid/widgets/dialog/e;

    .line 87
    .line 88
    :cond_6
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s:Lcom/moviecine/movieid/widgets/dialog/d;

    .line 89
    .line 90
    if-eqz v0, :cond_7

    .line 91
    .line 92
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s:Lcom/moviecine/movieid/widgets/dialog/d;

    .line 93
    .line 94
    :cond_7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 95
    .line 96
    if-eqz v0, :cond_8

    .line 97
    .line 98
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o:Lcom/moviecine/movieid/widgets/dialog/b;

    .line 99
    .line 100
    :cond_8
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 101
    .line 102
    if-eqz v0, :cond_a

    .line 103
    .line 104
    iget-object v2, v0, Lcom/moviecine/movieid/widgets/dialog/f;->w:Lwa/k;

    .line 105
    .line 106
    if-eqz v2, :cond_9

    .line 107
    .line 108
    iput-object v1, v0, Lcom/moviecine/movieid/widgets/dialog/f;->w:Lwa/k;

    .line 109
    .line 110
    :cond_9
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 111
    .line 112
    :cond_a
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 113
    .line 114
    if-eqz v0, :cond_b

    .line 115
    .line 116
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->n:Lcom/moviecine/movieid/widgets/dialog/g;

    .line 117
    .line 118
    :cond_b
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m:Lcom/moviecine/movieid/widgets/dialog/i;

    .line 119
    .line 120
    if-eqz v0, :cond_c

    .line 121
    .line 122
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m:Lcom/moviecine/movieid/widgets/dialog/i;

    .line 123
    .line 124
    :cond_c
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l:Lcom/moviecine/movieid/widgets/dialog/k;

    .line 125
    .line 126
    if-eqz v0, :cond_d

    .line 127
    .line 128
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k:Lwa/j;

    .line 129
    .line 130
    :cond_d
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B0:Landroid/widget/PopupWindow;

    .line 131
    .line 132
    if-eqz v0, :cond_e

    .line 133
    .line 134
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B0:Landroid/widget/PopupWindow;

    .line 135
    .line 136
    :cond_e
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v:Lcom/moviecine/movieid/widgets/dialog/j;

    .line 137
    .line 138
    if-eqz v0, :cond_f

    .line 139
    .line 140
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v:Lcom/moviecine/movieid/widgets/dialog/j;

    .line 141
    .line 142
    :cond_f
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w:Lcom/moviecine/movieid/widgets/dialog/l;

    .line 143
    .line 144
    if-eqz v0, :cond_10

    .line 145
    .line 146
    iget-object v0, v0, Lcom/moviecine/movieid/widgets/dialog/l;->t:Landroid/os/Handler;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 150
    .line 151
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w:Lcom/moviecine/movieid/widgets/dialog/l;

    .line 152
    .line 153
    :cond_10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u:Lcom/moviecine/movieid/widgets/dialog/h;

    .line 154
    .line 155
    if-eqz v0, :cond_11

    .line 156
    .line 157
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u:Lcom/moviecine/movieid/widgets/dialog/h;

    .line 158
    .line 159
    :cond_11
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 160
    .line 161
    if-eqz v0, :cond_12

    .line 162
    .line 163
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->z:Lcom/moviecine/movieid/widgets/dialog/BarrageHorizonalDialog;

    .line 164
    .line 165
    :cond_12
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 166
    .line 167
    if-eqz v0, :cond_13

    .line 168
    .line 169
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x:Lcom/moviecine/movieid/widgets/dialog/BarrageDialog;

    .line 170
    .line 171
    :cond_13
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y:Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

    .line 172
    .line 173
    if-eqz v0, :cond_14

    .line 174
    .line 175
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->y:Lcom/moviecine/movieid/widgets/dialog/ShareDialog;

    .line 176
    .line 177
    :cond_14
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 178
    .line 179
    if-eqz v0, :cond_15

    .line 180
    .line 181
    .line 182
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 183
    .line 184
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 185
    .line 186
    :cond_15
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0:Lwa/d;

    .line 187
    .line 188
    if-eqz v0, :cond_16

    .line 189
    .line 190
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0:Lwa/d;

    .line 191
    .line 192
    :cond_16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t0:Lwa/g;

    .line 193
    .line 194
    if-eqz v0, :cond_17

    .line 195
    .line 196
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t0:Lwa/g;

    .line 197
    .line 198
    :cond_17
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0:Landroid/app/Dialog;

    .line 199
    .line 200
    if-eqz v0, :cond_18

    .line 201
    .line 202
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0:Landroid/app/Dialog;

    .line 203
    .line 204
    :cond_18
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 205
    .line 206
    if-eqz v0, :cond_19

    .line 207
    .line 208
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 209
    .line 210
    :cond_19
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m0:Landroid/widget/PopupWindow;

    .line 211
    .line 212
    if-eqz v0, :cond_1a

    .line 213
    .line 214
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m0:Landroid/widget/PopupWindow;

    .line 215
    .line 216
    :cond_1a
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 217
    .line 218
    if-eqz v0, :cond_1b

    .line 219
    .line 220
    .line 221
    invoke-virtual {v0}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->i()V

    .line 222
    .line 223
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->P0:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 224
    .line 225
    :cond_1b
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 226
    .line 227
    if-eqz v0, :cond_1c

    .line 228
    .line 229
    .line 230
    invoke-virtual {v0}, Lcom/moviecine/movieid/widgets/dialog/a;->f()V

    .line 231
    .line 232
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Q0:Lcom/moviecine/movieid/widgets/dialog/a;

    .line 233
    .line 234
    :cond_1c
    :try_start_0
    sget-object v0, Lw/a;->b:Lw/a;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v0, p0}, Lw/a;->s(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 238
    :catch_0
    return-void
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    .line 7
    return-void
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

.method public onPause()V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onPause()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->insertHistory()V

    .line 7
    .line 8
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 13
    .line 14
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 15
    .line 16
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 20
    move-result v0

    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    goto :goto_0

    .line 24
    .line 25
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Lt/a;->L()V

    .line 29
    .line 30
    :goto_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 31
    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lha/d0;->b()V

    .line 36
    const/4 v0, 0x0

    .line 37
    .line 38
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 39
    .line 40
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 41
    .line 42
    if-eqz v0, :cond_2

    .line 43
    .line 44
    .line 45
    invoke-interface {v0}, Ltk/f;->c()Z

    .line 46
    move-result v0

    .line 47
    .line 48
    if-eqz v0, :cond_2

    .line 49
    .line 50
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 51
    .line 52
    .line 53
    invoke-interface {v0}, Ltk/f;->pause()V

    .line 54
    :cond_2
    return-void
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
.end method

.method public onResume()V
    .locals 4

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onResume()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h0:Landroid/media/AudioManager;

    .line 6
    const/4 v1, 0x0

    .line 7
    const/4 v2, 0x3

    .line 8
    const/4 v3, 0x1

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    .line 12
    .line 13
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 14
    .line 15
    if-eqz v0, :cond_3

    .line 16
    .line 17
    .line 18
    invoke-static {}, Lha/l0;->I()I

    .line 19
    move-result v0

    .line 20
    .line 21
    if-ne v0, v3, :cond_0

    .line 22
    .line 23
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 24
    .line 25
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 26
    .line 27
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getShareStateVisibilty()Z

    .line 31
    move-result v0

    .line 32
    .line 33
    if-eqz v0, :cond_0

    .line 34
    goto :goto_0

    .line 35
    .line 36
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 37
    .line 38
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 39
    .line 40
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 44
    move-result v0

    .line 45
    .line 46
    if-eqz v0, :cond_1

    .line 47
    goto :goto_0

    .line 48
    .line 49
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0}, Lt/a;->M()V

    .line 53
    .line 54
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 55
    .line 56
    if-nez v0, :cond_2

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->lookAdArrivalTime()V

    .line 60
    .line 61
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l0:Landroid/widget/RelativeLayout;

    .line 62
    .line 63
    if-eqz v0, :cond_3

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 67
    .line 68
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l0:Landroid/widget/RelativeLayout;

    .line 69
    .line 70
    const/16 v1, 0x8

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 74
    .line 75
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 76
    .line 77
    if-eqz v0, :cond_4

    .line 78
    .line 79
    .line 80
    invoke-interface {v0}, Ltk/f;->c()Z

    .line 81
    move-result v0

    .line 82
    .line 83
    if-eqz v0, :cond_4

    .line 84
    .line 85
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 86
    .line 87
    .line 88
    invoke-interface {v0}, Ltk/f;->isPaused()Z

    .line 89
    move-result v0

    .line 90
    .line 91
    if-eqz v0, :cond_4

    .line 92
    .line 93
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->H0:Ltk/f;

    .line 94
    .line 95
    .line 96
    invoke-interface {v0}, Ltk/f;->resume()V

    .line 97
    :cond_4
    return-void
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
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public onStart()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onStart()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 7
    move-result-wide v0

    .line 8
    .line 9
    iput-wide v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 10
    return-void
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

.method public onStop()V
    .locals 10

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onStop()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 7
    move-result-wide v0

    .line 8
    .line 9
    iget-wide v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 10
    sub-long/2addr v0, v2

    .line 11
    .line 12
    const-wide/16 v2, 0x2710

    .line 13
    .line 14
    cmp-long v0, v0, v2

    .line 15
    .line 16
    if-ltz v0, :cond_0

    .line 17
    .line 18
    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 20
    move-result-wide v0

    .line 21
    .line 22
    iget-wide v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 23
    sub-long/2addr v0, v2

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lha/l0;->U()J

    .line 27
    move-result-wide v2

    .line 28
    add-long/2addr v0, v2

    .line 29
    .line 30
    .line 31
    invoke-static {v0, v1}, Lha/l0;->c1(J)V

    .line 32
    .line 33
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 34
    .line 35
    if-eqz v0, :cond_0

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 39
    move-result-object v0

    .line 40
    .line 41
    if-eqz v0, :cond_0

    .line 42
    .line 43
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 47
    move-result-object v0

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Ll3/t0;->getContentPosition()J

    .line 51
    move-result-wide v0

    .line 52
    .line 53
    const-wide/16 v2, 0x0

    .line 54
    .line 55
    cmp-long v0, v0, v2

    .line 56
    .line 57
    if-lez v0, :cond_0

    .line 58
    .line 59
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 63
    move-result-object v0

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Ll3/t0;->getContentPosition()J

    .line 67
    move-result-wide v0

    .line 68
    .line 69
    const-wide/16 v2, 0x3e8

    .line 70
    div-long/2addr v0, v2

    .line 71
    long-to-int v7, v0

    .line 72
    .line 73
    .line 74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 75
    move-result-wide v0

    .line 76
    .line 77
    iget-wide v4, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 78
    sub-long/2addr v0, v4

    .line 79
    div-long/2addr v0, v2

    .line 80
    long-to-int v8, v0

    .line 81
    .line 82
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0}, Lt/a;->D()Ll3/t0;

    .line 86
    move-result-object v0

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Ll3/t0;->getDuration()J

    .line 90
    move-result-wide v0

    .line 91
    div-long/2addr v0, v2

    .line 92
    long-to-int v9, v0

    .line 93
    .line 94
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 95
    move-object v4, v0

    .line 96
    .line 97
    check-cast v4, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 98
    .line 99
    iget v5, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 100
    .line 101
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 102
    .line 103
    .line 104
    invoke-virtual/range {v4 .. v9}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->d1(IIIII)V

    .line 105
    :cond_0
    return-void
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public selectLoadAd()V
    .locals 11

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->v()I

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 10
    move-result-wide v0

    .line 11
    .line 12
    iget-wide v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 13
    sub-long/2addr v0, v2

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lha/l0;->U()J

    .line 17
    move-result-wide v2

    .line 18
    add-long/2addr v0, v2

    .line 19
    .line 20
    .line 21
    invoke-static {}, Lha/l0;->j()J

    .line 22
    move-result-wide v2

    .line 23
    .line 24
    cmp-long v0, v0, v2

    .line 25
    .line 26
    if-ltz v0, :cond_0

    .line 27
    goto :goto_0

    .line 28
    .line 29
    .line 30
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 34
    goto :goto_1

    .line 35
    .line 36
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 37
    .line 38
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 39
    .line 40
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->getAdRewardVisibilty()Z

    .line 44
    move-result v0

    .line 45
    .line 46
    if-eqz v0, :cond_2

    .line 47
    return-void

    .line 48
    :cond_2
    const/4 v2, 0x0

    .line 49
    const/4 v3, 0x0

    .line 50
    .line 51
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 52
    .line 53
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 54
    .line 55
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 56
    .line 57
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 58
    .line 59
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 60
    .line 61
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 62
    .line 63
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 64
    .line 65
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 66
    move-object v1, p0

    .line 67
    move-object v4, p0

    .line 68
    .line 69
    .line 70
    invoke-virtual/range {v1 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 71
    :goto_1
    return-void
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
.end method

.method public selectLoadAdNew()V
    .locals 11

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->v()I

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 10
    move-result-wide v0

    .line 11
    .line 12
    iget-wide v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0:J

    .line 13
    sub-long/2addr v0, v2

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lha/l0;->U()J

    .line 17
    move-result-wide v2

    .line 18
    add-long/2addr v0, v2

    .line 19
    .line 20
    .line 21
    invoke-static {}, Lha/l0;->j()J

    .line 22
    move-result-wide v2

    .line 23
    .line 24
    cmp-long v0, v0, v2

    .line 25
    .line 26
    if-ltz v0, :cond_0

    .line 27
    goto :goto_0

    .line 28
    .line 29
    .line 30
    :cond_0
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->clearAd()V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    :goto_0
    const/4 v2, 0x0

    .line 36
    const/4 v3, 0x1

    .line 37
    .line 38
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 39
    .line 40
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 41
    .line 42
    iget-object v5, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 43
    .line 44
    iget v6, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->A:I

    .line 45
    .line 46
    iget v7, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->B:I

    .line 47
    .line 48
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->a0:Landroid/widget/TextView;

    .line 49
    .line 50
    iget-object v9, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->J0:Landroid/os/Handler;

    .line 51
    .line 52
    iget-object v10, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->h:Lt/a;

    .line 53
    move-object v1, p0

    .line 54
    move-object v4, p0

    .line 55
    .line 56
    .line 57
    invoke-virtual/range {v1 .. v10}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadAdPlay(ZZLandroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;)V

    .line 58
    :goto_1
    return-void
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
.end method

.method public showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;",
            ">;",
            "Landroid/app/Activity;",
            "Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;",
            "II",
            "Landroid/view/View;",
            "Landroid/os/Handler;",
            "Lt/a;",
            "I)V"
        }
    .end annotation

    .line 1
    .line 2
    move/from16 v12, p12

    .line 3
    .line 4
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_13()Ljava/util/List;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 12
    move-result-object v0

    .line 13
    move-object v4, v0

    .line 14
    .line 15
    check-cast v4, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 19
    move-result v0

    .line 20
    const/4 v1, 0x0

    .line 21
    .line 22
    const/16 v2, 0x34

    .line 23
    const/4 v3, 0x2

    .line 24
    .line 25
    if-ne v0, v3, :cond_3

    .line 26
    .line 27
    .line 28
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 29
    move-result v0

    .line 30
    .line 31
    if-lez v0, :cond_2

    .line 32
    .line 33
    .line 34
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 35
    move-result v0

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 39
    move-result-object v3

    .line 40
    .line 41
    .line 42
    invoke-virtual {v3, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 43
    move-result v2

    .line 44
    .line 45
    if-le v0, v2, :cond_0

    .line 46
    .line 47
    move-object/from16 v0, p0

    .line 48
    .line 49
    move/from16 v1, p1

    .line 50
    .line 51
    move/from16 v2, p2

    .line 52
    .line 53
    move/from16 v3, p3

    .line 54
    .line 55
    move-object/from16 v5, p5

    .line 56
    .line 57
    move-object/from16 v6, p6

    .line 58
    .line 59
    move/from16 v7, p7

    .line 60
    .line 61
    move/from16 v8, p8

    .line 62
    .line 63
    move-object/from16 v9, p9

    .line 64
    .line 65
    move-object/from16 v10, p10

    .line 66
    .line 67
    move-object/from16 v11, p11

    .line 68
    .line 69
    move/from16 v12, p12

    .line 70
    .line 71
    .line 72
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->adPlayCenterGDT(ZZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 73
    .line 74
    goto/16 :goto_2

    .line 75
    .line 76
    :cond_0
    add-int/lit8 v0, v12, 0x1

    .line 77
    .line 78
    .line 79
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    .line 80
    move-result v2

    .line 81
    .line 82
    if-ne v0, v2, :cond_1

    .line 83
    move v15, v1

    .line 84
    goto :goto_0

    .line 85
    :cond_1
    move v15, v0

    .line 86
    .line 87
    :goto_0
    move-object/from16 v3, p0

    .line 88
    .line 89
    move/from16 v4, p1

    .line 90
    .line 91
    move/from16 v5, p2

    .line 92
    .line 93
    move/from16 v6, p3

    .line 94
    .line 95
    move-object/from16 v7, p4

    .line 96
    .line 97
    move-object/from16 v8, p5

    .line 98
    .line 99
    move-object/from16 v9, p6

    .line 100
    .line 101
    move/from16 v10, p7

    .line 102
    .line 103
    move/from16 v11, p8

    .line 104
    .line 105
    move-object/from16 v12, p9

    .line 106
    .line 107
    move-object/from16 v13, p10

    .line 108
    .line 109
    move-object/from16 v14, p11

    .line 110
    .line 111
    .line 112
    invoke-virtual/range {v3 .. v15}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 113
    .line 114
    goto/16 :goto_2

    .line 115
    .line 116
    :cond_2
    move-object/from16 v0, p0

    .line 117
    .line 118
    move/from16 v1, p1

    .line 119
    .line 120
    move/from16 v2, p2

    .line 121
    .line 122
    move/from16 v3, p3

    .line 123
    .line 124
    move-object/from16 v5, p5

    .line 125
    .line 126
    move-object/from16 v6, p6

    .line 127
    .line 128
    move/from16 v7, p7

    .line 129
    .line 130
    move/from16 v8, p8

    .line 131
    .line 132
    move-object/from16 v9, p9

    .line 133
    .line 134
    move-object/from16 v10, p10

    .line 135
    .line 136
    move-object/from16 v11, p11

    .line 137
    .line 138
    move/from16 v12, p12

    .line 139
    .line 140
    .line 141
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->adPlayCenterGDT(ZZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 142
    .line 143
    goto/16 :goto_2

    .line 144
    .line 145
    .line 146
    :cond_3
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 147
    move-result v0

    .line 148
    const/4 v3, 0x4

    .line 149
    .line 150
    if-ne v0, v3, :cond_7

    .line 151
    .line 152
    .line 153
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 154
    move-result v0

    .line 155
    .line 156
    if-lez v0, :cond_6

    .line 157
    .line 158
    .line 159
    invoke-virtual {v4}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 160
    move-result v0

    .line 161
    .line 162
    .line 163
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 164
    move-result-object v3

    .line 165
    .line 166
    .line 167
    invoke-virtual {v3, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 168
    move-result v2

    .line 169
    .line 170
    if-le v0, v2, :cond_4

    .line 171
    .line 172
    move-object/from16 v0, p0

    .line 173
    .line 174
    move/from16 v1, p1

    .line 175
    .line 176
    move/from16 v2, p2

    .line 177
    .line 178
    move/from16 v3, p3

    .line 179
    .line 180
    move-object/from16 v5, p5

    .line 181
    .line 182
    move-object/from16 v6, p6

    .line 183
    .line 184
    move/from16 v7, p7

    .line 185
    .line 186
    move/from16 v8, p8

    .line 187
    .line 188
    move-object/from16 v9, p9

    .line 189
    .line 190
    move-object/from16 v10, p10

    .line 191
    .line 192
    move-object/from16 v11, p11

    .line 193
    .line 194
    move/from16 v12, p12

    .line 195
    .line 196
    .line 197
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->adPlayCenterTd(ZZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 198
    goto :goto_2

    .line 199
    .line 200
    :cond_4
    add-int/lit8 v0, v12, 0x1

    .line 201
    .line 202
    .line 203
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    .line 204
    move-result v2

    .line 205
    .line 206
    if-ne v0, v2, :cond_5

    .line 207
    move v15, v1

    .line 208
    goto :goto_1

    .line 209
    :cond_5
    move v15, v0

    .line 210
    .line 211
    :goto_1
    move-object/from16 v3, p0

    .line 212
    .line 213
    move/from16 v4, p1

    .line 214
    .line 215
    move/from16 v5, p2

    .line 216
    .line 217
    move/from16 v6, p3

    .line 218
    .line 219
    move-object/from16 v7, p4

    .line 220
    .line 221
    move-object/from16 v8, p5

    .line 222
    .line 223
    move-object/from16 v9, p6

    .line 224
    .line 225
    move/from16 v10, p7

    .line 226
    .line 227
    move/from16 v11, p8

    .line 228
    .line 229
    move-object/from16 v12, p9

    .line 230
    .line 231
    move-object/from16 v13, p10

    .line 232
    .line 233
    move-object/from16 v14, p11

    .line 234
    .line 235
    .line 236
    invoke-virtual/range {v3 .. v15}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardCenterPlayerType(ZZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 237
    goto :goto_2

    .line 238
    .line 239
    :cond_6
    move-object/from16 v0, p0

    .line 240
    .line 241
    move/from16 v1, p1

    .line 242
    .line 243
    move/from16 v2, p2

    .line 244
    .line 245
    move/from16 v3, p3

    .line 246
    .line 247
    move-object/from16 v5, p5

    .line 248
    .line 249
    move-object/from16 v6, p6

    .line 250
    .line 251
    move/from16 v7, p7

    .line 252
    .line 253
    move/from16 v8, p8

    .line 254
    .line 255
    move-object/from16 v9, p9

    .line 256
    .line 257
    move-object/from16 v10, p10

    .line 258
    .line 259
    move-object/from16 v11, p11

    .line 260
    .line 261
    move/from16 v12, p12

    .line 262
    .line 263
    .line 264
    invoke-virtual/range {v0 .. v12}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->adPlayCenterTd(ZZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 265
    :cond_7
    :goto_2
    return-void
.end method

.method public showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;",
            ">;",
            "Landroid/app/Activity;",
            "Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;",
            "II",
            "Landroid/view/View;",
            "Landroid/os/Handler;",
            "Lt/a;",
            "I)V"
        }
    .end annotation

    .line 1
    .line 2
    move/from16 v11, p11

    .line 3
    .line 4
    sget-object v0, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_4()Ljava/util/List;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 12
    move-result-object v0

    .line 13
    move-object v3, v0

    .line 14
    .line 15
    check-cast v3, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 19
    move-result v0

    .line 20
    const/4 v1, 0x0

    .line 21
    const/4 v2, 0x2

    .line 22
    .line 23
    if-ne v0, v2, :cond_3

    .line 24
    .line 25
    .line 26
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 27
    move-result v0

    .line 28
    .line 29
    if-lez v0, :cond_2

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 33
    move-result v0

    .line 34
    .line 35
    .line 36
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 37
    move-result-object v2

    .line 38
    .line 39
    const/16 v4, 0x8

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v4}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 43
    move-result v2

    .line 44
    .line 45
    if-le v0, v2, :cond_0

    .line 46
    move-object v0, p0

    .line 47
    .line 48
    move/from16 v1, p1

    .line 49
    .line 50
    move/from16 v2, p2

    .line 51
    .line 52
    move-object/from16 v4, p4

    .line 53
    .line 54
    move-object/from16 v5, p5

    .line 55
    .line 56
    move/from16 v6, p6

    .line 57
    .line 58
    move/from16 v7, p7

    .line 59
    .line 60
    move-object/from16 v8, p8

    .line 61
    .line 62
    move-object/from16 v9, p9

    .line 63
    .line 64
    move-object/from16 v10, p10

    .line 65
    .line 66
    move/from16 v11, p11

    .line 67
    .line 68
    .line 69
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->adPlayWx(ZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 70
    .line 71
    goto/16 :goto_2

    .line 72
    .line 73
    :cond_0
    add-int/lit8 v0, v11, 0x1

    .line 74
    .line 75
    .line 76
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    .line 77
    move-result v2

    .line 78
    .line 79
    if-ne v0, v2, :cond_1

    .line 80
    move v14, v1

    .line 81
    goto :goto_0

    .line 82
    :cond_1
    move v14, v0

    .line 83
    :goto_0
    move-object v3, p0

    .line 84
    .line 85
    move/from16 v4, p1

    .line 86
    .line 87
    move/from16 v5, p2

    .line 88
    .line 89
    move-object/from16 v6, p3

    .line 90
    .line 91
    move-object/from16 v7, p4

    .line 92
    .line 93
    move-object/from16 v8, p5

    .line 94
    .line 95
    move/from16 v9, p6

    .line 96
    .line 97
    move/from16 v10, p7

    .line 98
    .line 99
    move-object/from16 v11, p8

    .line 100
    .line 101
    move-object/from16 v12, p9

    .line 102
    .line 103
    move-object/from16 v13, p10

    .line 104
    .line 105
    .line 106
    invoke-virtual/range {v3 .. v14}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 107
    .line 108
    goto/16 :goto_2

    .line 109
    :cond_2
    move-object v0, p0

    .line 110
    .line 111
    move/from16 v1, p1

    .line 112
    .line 113
    move/from16 v2, p2

    .line 114
    .line 115
    move-object/from16 v4, p4

    .line 116
    .line 117
    move-object/from16 v5, p5

    .line 118
    .line 119
    move/from16 v6, p6

    .line 120
    .line 121
    move/from16 v7, p7

    .line 122
    .line 123
    move-object/from16 v8, p8

    .line 124
    .line 125
    move-object/from16 v9, p9

    .line 126
    .line 127
    move-object/from16 v10, p10

    .line 128
    .line 129
    move/from16 v11, p11

    .line 130
    .line 131
    .line 132
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->adPlayWx(ZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 133
    .line 134
    goto/16 :goto_2

    .line 135
    .line 136
    .line 137
    :cond_3
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 138
    move-result v0

    .line 139
    const/4 v2, 0x4

    .line 140
    .line 141
    if-ne v0, v2, :cond_7

    .line 142
    .line 143
    .line 144
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 145
    move-result v0

    .line 146
    .line 147
    if-lez v0, :cond_6

    .line 148
    .line 149
    .line 150
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNum()I

    .line 151
    move-result v0

    .line 152
    .line 153
    .line 154
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 155
    move-result-object v2

    .line 156
    .line 157
    const/16 v4, 0x1d

    .line 158
    .line 159
    .line 160
    invoke-virtual {v2, v4}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 161
    move-result v2

    .line 162
    .line 163
    if-le v0, v2, :cond_4

    .line 164
    move-object v0, p0

    .line 165
    .line 166
    move/from16 v1, p1

    .line 167
    .line 168
    move/from16 v2, p2

    .line 169
    .line 170
    move-object/from16 v4, p4

    .line 171
    .line 172
    move-object/from16 v5, p5

    .line 173
    .line 174
    move/from16 v6, p6

    .line 175
    .line 176
    move/from16 v7, p7

    .line 177
    .line 178
    move-object/from16 v8, p8

    .line 179
    .line 180
    move-object/from16 v9, p9

    .line 181
    .line 182
    move-object/from16 v10, p10

    .line 183
    .line 184
    move/from16 v11, p11

    .line 185
    .line 186
    .line 187
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showOsetPlayAd(ZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 188
    goto :goto_2

    .line 189
    .line 190
    :cond_4
    add-int/lit8 v0, v11, 0x1

    .line 191
    .line 192
    .line 193
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    .line 194
    move-result v2

    .line 195
    .line 196
    if-ne v0, v2, :cond_5

    .line 197
    move v14, v1

    .line 198
    goto :goto_1

    .line 199
    :cond_5
    move v14, v0

    .line 200
    :goto_1
    move-object v3, p0

    .line 201
    .line 202
    move/from16 v4, p1

    .line 203
    .line 204
    move/from16 v5, p2

    .line 205
    .line 206
    move-object/from16 v6, p3

    .line 207
    .line 208
    move-object/from16 v7, p4

    .line 209
    .line 210
    move-object/from16 v8, p5

    .line 211
    .line 212
    move/from16 v9, p6

    .line 213
    .line 214
    move/from16 v10, p7

    .line 215
    .line 216
    move-object/from16 v11, p8

    .line 217
    .line 218
    move-object/from16 v12, p9

    .line 219
    .line 220
    move-object/from16 v13, p10

    .line 221
    .line 222
    .line 223
    invoke-virtual/range {v3 .. v14}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showAdAwardPlayerType(ZZLjava/util/List;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 224
    goto :goto_2

    .line 225
    :cond_6
    move-object v0, p0

    .line 226
    .line 227
    move/from16 v1, p1

    .line 228
    .line 229
    move/from16 v2, p2

    .line 230
    .line 231
    move-object/from16 v4, p4

    .line 232
    .line 233
    move-object/from16 v5, p5

    .line 234
    .line 235
    move/from16 v6, p6

    .line 236
    .line 237
    move/from16 v7, p7

    .line 238
    .line 239
    move-object/from16 v8, p8

    .line 240
    .line 241
    move-object/from16 v9, p9

    .line 242
    .line 243
    move-object/from16 v10, p10

    .line 244
    .line 245
    move/from16 v11, p11

    .line 246
    .line 247
    .line 248
    invoke-virtual/range {v0 .. v11}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->showOsetPlayAd(ZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V

    .line 249
    :cond_7
    :goto_2
    return-void
.end method

.method public showOsetPlayAd(ZZLcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;Lt/a;I)V
    .locals 13

    .line 1
    move-object v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1}, Lha/d0;->b()V

    .line 9
    const/4 v1, 0x0

    .line 10
    .line 11
    iput-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0:Lha/d0;

    .line 12
    .line 13
    :cond_0
    if-eqz p2, :cond_2

    .line 14
    .line 15
    .line 16
    invoke-virtual/range {p3 .. p3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getNew_user_has_ad()I

    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x1

    .line 19
    .line 20
    if-ne v1, v2, :cond_1

    .line 21
    goto :goto_0

    .line 22
    .line 23
    .line 24
    :cond_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->m2()V

    .line 25
    goto :goto_2

    .line 26
    .line 27
    :cond_2
    :goto_0
    new-instance v1, Lia/c;

    .line 28
    .line 29
    .line 30
    invoke-virtual/range {p3 .. p3}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getSdk_ad_id()Ljava/lang/String;

    .line 31
    move-result-object v2

    .line 32
    .line 33
    .line 34
    invoke-direct {v1, p0, v2}, Lia/c;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 35
    .line 36
    iput-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->I:Lia/c;

    .line 37
    .line 38
    iget-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->j:Ljava/util/List;

    .line 39
    .line 40
    iget v2, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->C:I

    .line 41
    .line 42
    .line 43
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 44
    move-result-object v1

    .line 45
    .line 46
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 50
    move-result-object v1

    .line 51
    .line 52
    const-string v2, ".mp4"

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 56
    move-result v2

    .line 57
    .line 58
    if-eqz v2, :cond_3

    .line 59
    const/4 v2, 0x0

    .line 60
    .line 61
    const-string v3, "?src="

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 65
    move-result v3

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 69
    move-result-object v2

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 73
    move-result v2

    .line 74
    .line 75
    add-int/lit8 v2, v2, 0x5

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 79
    move-result v3

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 83
    move-result-object v1

    .line 84
    goto :goto_1

    .line 85
    .line 86
    :cond_3
    const-string v1, ""

    .line 87
    :goto_1
    move-object v12, v1

    .line 88
    .line 89
    iget-object v3, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->I:Lia/c;

    .line 90
    move v2, p1

    .line 91
    .line 92
    move-object/from16 v4, p3

    .line 93
    .line 94
    move-object/from16 v5, p4

    .line 95
    .line 96
    move-object/from16 v6, p5

    .line 97
    .line 98
    move/from16 v7, p6

    .line 99
    .line 100
    move/from16 v8, p7

    .line 101
    .line 102
    move-object/from16 v9, p8

    .line 103
    .line 104
    move-object/from16 v10, p9

    .line 105
    .line 106
    move/from16 v11, p11

    .line 107
    .line 108
    .line 109
    invoke-static/range {v2 .. v12}, Lha/a0;->f(ZLia/c;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/app/Activity;Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;IILandroid/view/View;Landroid/os/Handler;ILjava/lang/String;)V

    .line 110
    :goto_2
    return-void
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
.end method

.method public toggleClingOpenDialog(Z)V
    .locals 1

    .line 1
    .line 2
    if-eqz p1, :cond_1

    .line 3
    .line 4
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->x0:Lcom/moviecine/movieid/databinding/DialogClingOpenFloatBinding;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    .line 12
    move-result-object p1

    .line 13
    const/4 v0, 0x0

    .line 14
    .line 15
    .line 16
    invoke-static {p0, p1, v0}, Lwa/h;->a(Landroid/content/Context;Landroid/view/View;Z)Landroid/app/Dialog;

    .line 17
    move-result-object p1

    .line 18
    .line 19
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 20
    .line 21
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 25
    goto :goto_0

    .line 26
    .line 27
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0:Landroid/app/Dialog;

    .line 28
    .line 29
    if-eqz p1, :cond_2

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 33
    :cond_2
    :goto_0
    return-void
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

.method public toggleErrorCodeDialog(Z)V
    .locals 0

    return-void
.end method
