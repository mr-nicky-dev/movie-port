.class public Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;
.super Lcom/moviecine/movieid/basecommon/ui/BarActivity;
.source "VideoMoreListActivity.java"

# interfaces
.implements Ls9/b;


# instance fields
.field public j:Ls9/c;

.field public k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

.field public l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field public m:Landroid/widget/TextView;

.field public n:Landroid/widget/RelativeLayout;

.field public o:Landroid/widget/RelativeLayout;

.field public p:Ljava/lang/String;

.field public q:I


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

.method public static synthetic l(Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->q:I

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

.method public static synthetic m(Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;)Ls9/c;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->j:Ls9/c;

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

.method public static safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p0, "p0"    # Landroid/content/Context;
    .param p1, "p1"    # Landroid/content/Intent;

    const-string v0, "SafeDK-Special|SafeDK: Call> Landroid/content/Context;->startActivity(Landroid/content/Intent;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public isLoading(Z)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->s()Lpb/f;

    .line 6
    .line 7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->n()Lpb/f;

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->o:Landroid/widget/RelativeLayout;

    .line 13
    .line 14
    if-eqz p1, :cond_0

    .line 15
    const/4 p1, 0x0

    .line 16
    goto :goto_0

    .line 17
    .line 18
    :cond_0
    const/16 p1, 0x8

    .line 19
    .line 20
    .line 21
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 22
    return-void
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public loadEmpty(Z)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->m:Landroid/widget/TextView;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    const/4 p1, 0x0

    .line 6
    goto :goto_0

    .line 7
    .line 8
    :cond_0
    const/16 p1, 0x8

    .line 9
    .line 10
    .line 11
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 12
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

.method public loadNoNet(Z)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->n:Landroid/widget/RelativeLayout;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    const/4 p1, 0x0

    .line 6
    goto :goto_0

    .line 7
    .line 8
    :cond_0
    const/16 p1, 0x8

    .line 9
    .line 10
    .line 11
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 12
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

.method public final n()V
    .locals 0

    return-void
.end method

.method public final o()V
    .locals 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 3
    const/4 v1, 0x1

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->H(Z)Lpb/f;

    .line 7
    .line 8
    new-instance v0, Lcom/scwang/smart/refresh/header/ClassicsHeader;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0, p0}, Lcom/scwang/smart/refresh/header/ClassicsHeader;-><init>(Landroid/content/Context;)V

    .line 12
    .line 13
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v2, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->I(Z)Lpb/f;

    .line 17
    .line 18
    const/high16 v1, 0x41400000    # 12.0f

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->u(F)Lcom/scwang/smart/refresh/classics/ClassicsAbstract;

    .line 22
    .line 23
    new-instance v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;

    .line 24
    .line 25
    .line 26
    invoke-direct {v0, p0}, Lcom/scwang/smart/refresh/footer/ClassicsFooter;-><init>(Landroid/content/Context;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->u(F)Lcom/scwang/smart/refresh/classics/ClassicsAbstract;

    .line 30
    .line 31
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 32
    .line 33
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity$b;

    .line 34
    .line 35
    .line 36
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity$b;-><init>(Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->L(Lrb/g;)Lpb/f;

    .line 40
    .line 41
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 42
    .line 43
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity$c;

    .line 44
    .line 45
    .line 46
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity$c;-><init>(Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->K(Lrb/e;)Lpb/f;

    .line 50
    return-void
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

.method public onClick(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V
    .locals 3

    .line 1
    .line 2
    if-eqz p1, :cond_0

    .line 3
    .line 4
    new-instance v0, Landroid/content/Intent;

    .line 5
    .line 6
    const-class v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 7
    .line 8
    .line 9
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 10
    .line 11
    new-instance v1, Landroid/os/Bundle;

    .line 12
    .line 13
    .line 14
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 18
    move-result p1

    .line 19
    .line 20
    const-string v2, "id"

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1, v2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 27
    .line 28
    .line 29
    invoke-static {p0, v0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    .line 30
    :cond_0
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

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/moviecine/movieid/basecommon/ui/BarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    const p1, 0x7f0d0038

    .line 7
    const/4 v0, 0x0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/basecommon/ui/BarActivity;->setContentView(IZ)V

    .line 11
    .line 12
    .line 13
    invoke-static {p0}, Lql/n;->a(Landroid/app/Activity;)V

    .line 14
    .line 15
    new-instance p1, Ls9/c;

    .line 16
    .line 17
    .line 18
    invoke-direct {p1, p0}, Ls9/c;-><init>(Ls9/b;)V

    .line 19
    .line 20
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->j:Ls9/c;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->p()V

    .line 24
    .line 25
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->j:Ls9/c;

    .line 26
    .line 27
    iget v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->q:I

    .line 28
    const/4 v1, 0x1

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1, v1, v0}, Ls9/c;->g(ZI)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->n()V

    .line 35
    return-void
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

.method public final p()V
    .locals 3

    .line 1
    .line 2
    .line 3
    const v0, 0x7f0a03d3

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    check-cast v0, Landroid/widget/LinearLayout;

    .line 10
    .line 11
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity$a;

    .line 12
    .line 13
    .line 14
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 18
    .line 19
    .line 20
    const v0, 0x7f0a0623

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 24
    move-result-object v0

    .line 25
    .line 26
    check-cast v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 27
    .line 28
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 29
    .line 30
    .line 31
    const v0, 0x7f0a0765

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 35
    move-result-object v0

    .line 36
    .line 37
    check-cast v0, Landroid/widget/TextView;

    .line 38
    .line 39
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->m:Landroid/widget/TextView;

    .line 40
    .line 41
    .line 42
    const v0, 0x7f0a0641

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 46
    move-result-object v0

    .line 47
    .line 48
    check-cast v0, Landroid/widget/RelativeLayout;

    .line 49
    .line 50
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->n:Landroid/widget/RelativeLayout;

    .line 51
    .line 52
    .line 53
    const v0, 0x7f0a063f

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 57
    move-result-object v0

    .line 58
    .line 59
    check-cast v0, Landroid/widget/RelativeLayout;

    .line 60
    .line 61
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->o:Landroid/widget/RelativeLayout;

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->o()V

    .line 65
    .line 66
    .line 67
    const v0, 0x7f0a065a

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 71
    move-result-object v0

    .line 72
    .line 73
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 74
    .line 75
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 76
    .line 77
    .line 78
    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 82
    .line 83
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 84
    .line 85
    if-nez v1, :cond_0

    .line 86
    .line 87
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 88
    .line 89
    .line 90
    invoke-direct {v1}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;-><init>()V

    .line 91
    .line 92
    iput-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 93
    .line 94
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->j:Ls9/c;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1, v2}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;->d(Ls9/a;)V

    .line 98
    .line 99
    :cond_0
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 106
    move-result-object v0

    .line 107
    .line 108
    .line 109
    const-string/jumbo v1, "videoTitle"

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 113
    move-result-object v0

    .line 114
    .line 115
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->p:Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 119
    move-result-object v0

    .line 120
    const/4 v1, 0x0

    .line 121
    .line 122
    .line 123
    const-string/jumbo v2, "videoModuleId"

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 127
    move-result v0

    .line 128
    .line 129
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->q:I

    .line 130
    .line 131
    .line 132
    const v0, 0x7f0a0738

    .line 133
    .line 134
    .line 135
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 136
    move-result-object v0

    .line 137
    .line 138
    check-cast v0, Landroid/widget/TextView;

    .line 139
    .line 140
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->p:Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    .line 145
    .line 146
    const v0, 0x7f0a0292

    .line 147
    .line 148
    .line 149
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 150
    move-result-object v0

    .line 151
    .line 152
    check-cast v0, Landroid/widget/ImageView;

    .line 153
    .line 154
    .line 155
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    .line 156
    move-result-object v1

    .line 157
    .line 158
    .line 159
    const v2, 0x7f080285

    .line 160
    .line 161
    .line 162
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    move-result-object v2

    .line 164
    .line 165
    .line 166
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    .line 167
    move-result-object v1

    .line 168
    .line 169
    .line 170
    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 171
    return-void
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

.method public resetNoMoreData()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->s()Lpb/f;

    .line 6
    .line 7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->n()Lpb/f;

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->l:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->F()Lpb/f;

    .line 16
    return-void
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
.end method

.method public showData(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/RecommandVideosEntity;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {p1}, Lj9/e;->a(Ljava/util/List;)Z

    .line 4
    move-result v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->loadEmpty(Z)V

    .line 8
    .line 9
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->j:Ls9/c;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;->d(Ls9/a;)V

    .line 17
    .line 18
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p1}, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;->c(Ljava/util/List;)V

    .line 22
    .line 23
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListActivity;->k:Lcom/moviecine/movieid/ui/homecontent/more/VideoMoreListAdapter;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 27
    :cond_0
    return-void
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
.end method
