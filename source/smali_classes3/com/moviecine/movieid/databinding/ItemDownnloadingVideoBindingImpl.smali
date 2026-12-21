.class public Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;
.super Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;
.source "ItemDownnloadingVideoBindingImpl.java"


# static fields
.field public static final n:Landroidx/databinding/ViewDataBinding$IncludedLayouts;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field

.field public static final o:Landroid/util/SparseIntArray;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field


# instance fields
.field public final e:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final f:Landroid/widget/CheckBox;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final g:Lcom/moviecine/movieid/widgets/cardbanner/view/RoundedImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final h:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final i:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final j:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final k:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public l:Landroidx/databinding/InverseBindingListener;

.field public m:J


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 3
    .param p1    # Landroidx/databinding/DataBindingComponent;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    sget-object v0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->n:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    sget-object v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->o:Landroid/util/SparseIntArray;

    const/16 v2, 0x9

    invoke-static {p1, p2, v2, v0, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;-><init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;[Ljava/lang/Object;)V
    .locals 7

    const/4 v0, 0x5

    .line 2
    aget-object v0, p3, v0

    move-object v5, v0

    check-cast v5, Landroid/widget/ProgressBar;

    const/4 v0, 0x1

    aget-object v0, p3, v0

    move-object v6, v0

    check-cast v6, Landroid/widget/RelativeLayout;

    const/16 v4, 0x9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;-><init>(Ljava/lang/Object;Landroid/view/View;ILandroid/widget/ProgressBar;Landroid/widget/RelativeLayout;)V

    .line 3
    new-instance p1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl$a;

    invoke-direct {p1, p0}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl$a;-><init>(Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;)V

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->l:Landroidx/databinding/InverseBindingListener;

    const-wide/16 v0, -0x1

    .line 4
    iput-wide v0, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 5
    iget-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->b:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 6
    iget-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 7
    aget-object p1, p3, p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->e:Landroid/widget/LinearLayout;

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x2

    .line 9
    aget-object p1, p3, p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->f:Landroid/widget/CheckBox;

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x3

    .line 11
    aget-object p1, p3, p1

    check-cast p1, Lcom/moviecine/movieid/widgets/cardbanner/view/RoundedImageView;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->g:Lcom/moviecine/movieid/widgets/cardbanner/view/RoundedImageView;

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x4

    .line 13
    aget-object p1, p3, p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->h:Landroid/widget/TextView;

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x6

    .line 15
    aget-object p1, p3, p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->i:Landroid/widget/TextView;

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x7

    .line 17
    aget-object p1, p3, p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->j:Landroid/widget/TextView;

    .line 18
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/16 p1, 0x8

    .line 19
    aget-object p1, p3, p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->k:Landroid/widget/TextView;

    .line 20
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 21
    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    .line 22
    invoke-virtual {p0}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->invalidateAll()V

    return-void
.end method

.method public static synthetic a(Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;)Landroid/widget/CheckBox;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->f:Landroid/widget/CheckBox;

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


# virtual methods
.method public final b(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x80

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public final c(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x4

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public final d(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x8

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public final e(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x100

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public executeBindings()V
    .locals 44

    .line 1
    .line 2
    move-object/from16 v1, p0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide v2, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v4, 0x0

    .line 8
    .line 9
    iput-wide v4, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 10
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    iget-object v0, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->d:Lcom/moviecine/movieid/model/a;

    .line 13
    .line 14
    const-wide/16 v6, 0x7ff

    .line 15
    and-long/2addr v6, v2

    .line 16
    .line 17
    cmp-long v6, v6, v4

    .line 18
    .line 19
    const-wide/16 v13, 0x608

    .line 20
    .line 21
    const-wide/16 v15, 0x604

    .line 22
    .line 23
    const-wide/16 v17, 0x600

    .line 24
    .line 25
    const-wide/16 v19, 0x601

    .line 26
    .line 27
    const-wide/16 v21, 0x602

    .line 28
    .line 29
    const-wide/16 v23, 0x640

    .line 30
    .line 31
    const-wide/16 v25, 0x610

    .line 32
    const/4 v9, 0x0

    .line 33
    .line 34
    if-eqz v6, :cond_22

    .line 35
    .line 36
    and-long v29, v2, v23

    .line 37
    .line 38
    cmp-long v6, v29, v4

    .line 39
    .line 40
    if-eqz v6, :cond_6

    .line 41
    .line 42
    if-eqz v0, :cond_0

    .line 43
    .line 44
    iget-object v10, v0, Lcom/moviecine/movieid/model/a;->h:Lcom/moviecine/movieid/model/DOWNLOADVIDEOVIEWMODEL;

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    const/4 v10, 0x0

    .line 47
    .line 48
    :goto_0
    if-eqz v10, :cond_1

    .line 49
    .line 50
    iget-object v10, v10, Lcom/moviecine/movieid/model/DOWNLOADVIDEOVIEWMODEL;->f:Landroidx/databinding/ObservableBoolean;

    .line 51
    goto :goto_1

    .line 52
    :cond_1
    const/4 v10, 0x0

    .line 53
    :goto_1
    const/4 v11, 0x6

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 57
    .line 58
    if-eqz v10, :cond_2

    .line 59
    .line 60
    .line 61
    invoke-virtual {v10}, Landroidx/databinding/ObservableBoolean;->get()Z

    .line 62
    move-result v10

    .line 63
    goto :goto_2

    .line 64
    :cond_2
    move v10, v9

    .line 65
    .line 66
    :goto_2
    if-eqz v6, :cond_4

    .line 67
    .line 68
    if-eqz v10, :cond_3

    .line 69
    .line 70
    const-wide/16 v11, 0x4000

    .line 71
    goto :goto_3

    .line 72
    .line 73
    :cond_3
    const-wide/16 v11, 0x2000

    .line 74
    :goto_3
    or-long/2addr v2, v11

    .line 75
    .line 76
    :cond_4
    if-eqz v10, :cond_5

    .line 77
    goto :goto_4

    .line 78
    .line 79
    :cond_5
    const/16 v6, 0x8

    .line 80
    goto :goto_5

    .line 81
    :cond_6
    :goto_4
    move v6, v9

    .line 82
    .line 83
    :goto_5
    and-long v10, v2, v19

    .line 84
    .line 85
    cmp-long v10, v10, v4

    .line 86
    .line 87
    if-eqz v10, :cond_8

    .line 88
    .line 89
    if-eqz v0, :cond_7

    .line 90
    .line 91
    iget-object v10, v0, Lcom/moviecine/movieid/model/a;->p:Landroidx/databinding/ObservableField;

    .line 92
    goto :goto_6

    .line 93
    :cond_7
    const/4 v10, 0x0

    .line 94
    .line 95
    .line 96
    :goto_6
    invoke-virtual {v1, v9, v10}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 97
    .line 98
    if-eqz v10, :cond_8

    .line 99
    .line 100
    .line 101
    invoke-virtual {v10}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 102
    move-result-object v10

    .line 103
    .line 104
    check-cast v10, Ljava/lang/String;

    .line 105
    goto :goto_7

    .line 106
    :cond_8
    const/4 v10, 0x0

    .line 107
    .line 108
    :goto_7
    and-long v11, v2, v21

    .line 109
    .line 110
    cmp-long v11, v11, v4

    .line 111
    const/4 v12, 0x2

    .line 112
    .line 113
    if-eqz v11, :cond_10

    .line 114
    .line 115
    if-eqz v0, :cond_9

    .line 116
    .line 117
    iget-object v9, v0, Lcom/moviecine/movieid/model/a;->r:Landroidx/databinding/ObservableField;

    .line 118
    goto :goto_8

    .line 119
    :cond_9
    const/4 v9, 0x0

    .line 120
    :goto_8
    const/4 v7, 0x1

    .line 121
    .line 122
    .line 123
    invoke-virtual {v1, v7, v9}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 124
    .line 125
    if-eqz v9, :cond_a

    .line 126
    .line 127
    .line 128
    invoke-virtual {v9}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 129
    move-result-object v8

    .line 130
    .line 131
    check-cast v8, Ljava/lang/Integer;

    .line 132
    goto :goto_9

    .line 133
    :cond_a
    const/4 v8, 0x0

    .line 134
    .line 135
    .line 136
    :goto_9
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    .line 137
    move-result v8

    .line 138
    .line 139
    if-eq v8, v12, :cond_b

    .line 140
    move v9, v7

    .line 141
    goto :goto_a

    .line 142
    :cond_b
    const/4 v9, 0x0

    .line 143
    .line 144
    :goto_a
    if-ne v8, v12, :cond_c

    .line 145
    goto :goto_b

    .line 146
    :cond_c
    const/4 v7, 0x0

    .line 147
    .line 148
    :goto_b
    if-eqz v11, :cond_e

    .line 149
    .line 150
    if-eqz v7, :cond_d

    .line 151
    .line 152
    const-wide/16 v35, 0x1000

    .line 153
    goto :goto_c

    .line 154
    .line 155
    :cond_d
    const-wide/16 v35, 0x800

    .line 156
    .line 157
    :goto_c
    or-long v2, v2, v35

    .line 158
    .line 159
    :cond_e
    iget-object v8, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->b:Landroid/widget/ProgressBar;

    .line 160
    .line 161
    .line 162
    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 163
    move-result-object v8

    .line 164
    .line 165
    if-eqz v7, :cond_f

    .line 166
    .line 167
    .line 168
    const v11, 0x7f0804e8

    .line 169
    goto :goto_d

    .line 170
    .line 171
    .line 172
    :cond_f
    const v11, 0x7f0804e9

    .line 173
    .line 174
    .line 175
    :goto_d
    invoke-static {v8, v11}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 176
    move-result-object v8

    .line 177
    goto :goto_e

    .line 178
    :cond_10
    const/4 v7, 0x0

    .line 179
    const/4 v8, 0x0

    .line 180
    const/4 v9, 0x0

    .line 181
    .line 182
    :goto_e
    and-long v35, v2, v15

    .line 183
    .line 184
    cmp-long v11, v35, v4

    .line 185
    .line 186
    if-eqz v11, :cond_12

    .line 187
    .line 188
    if-eqz v0, :cond_11

    .line 189
    .line 190
    iget-object v11, v0, Lcom/moviecine/movieid/model/a;->n:Landroidx/databinding/ObservableField;

    .line 191
    goto :goto_f

    .line 192
    :cond_11
    const/4 v11, 0x0

    .line 193
    .line 194
    .line 195
    :goto_f
    invoke-virtual {v1, v12, v11}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 196
    .line 197
    if-eqz v11, :cond_12

    .line 198
    .line 199
    .line 200
    invoke-virtual {v11}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 201
    move-result-object v11

    .line 202
    .line 203
    check-cast v11, Ljava/lang/String;

    .line 204
    goto :goto_10

    .line 205
    :cond_12
    const/4 v11, 0x0

    .line 206
    .line 207
    :goto_10
    and-long v35, v2, v17

    .line 208
    .line 209
    cmp-long v12, v35, v4

    .line 210
    .line 211
    if-eqz v12, :cond_13

    .line 212
    .line 213
    if-eqz v0, :cond_13

    .line 214
    .line 215
    iget-object v12, v0, Lcom/moviecine/movieid/model/a;->t:Lel/b;

    .line 216
    .line 217
    iget-object v15, v0, Lcom/moviecine/movieid/model/a;->w:Lel/b;

    .line 218
    .line 219
    iget-object v4, v0, Lcom/moviecine/movieid/model/a;->u:Lel/b;

    .line 220
    goto :goto_11

    .line 221
    :cond_13
    const/4 v4, 0x0

    .line 222
    const/4 v12, 0x0

    .line 223
    const/4 v15, 0x0

    .line 224
    .line 225
    :goto_11
    and-long v39, v2, v13

    .line 226
    .line 227
    const-wide/16 v37, 0x0

    .line 228
    .line 229
    cmp-long v5, v39, v37

    .line 230
    .line 231
    if-eqz v5, :cond_16

    .line 232
    .line 233
    if-eqz v0, :cond_14

    .line 234
    .line 235
    iget-object v5, v0, Lcom/moviecine/movieid/model/a;->b:Landroidx/databinding/ObservableField;

    .line 236
    goto :goto_12

    .line 237
    :cond_14
    const/4 v5, 0x0

    .line 238
    :goto_12
    const/4 v13, 0x3

    .line 239
    .line 240
    .line 241
    invoke-virtual {v1, v13, v5}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 242
    .line 243
    if-eqz v5, :cond_15

    .line 244
    .line 245
    .line 246
    invoke-virtual {v5}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 247
    move-result-object v5

    .line 248
    .line 249
    check-cast v5, Ljava/lang/Boolean;

    .line 250
    goto :goto_13

    .line 251
    :cond_15
    const/4 v5, 0x0

    .line 252
    .line 253
    .line 254
    :goto_13
    invoke-static {v5}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    .line 255
    move-result v5

    .line 256
    goto :goto_14

    .line 257
    :cond_16
    const/4 v5, 0x0

    .line 258
    .line 259
    :goto_14
    and-long v13, v2, v25

    .line 260
    .line 261
    const-wide/16 v37, 0x0

    .line 262
    .line 263
    cmp-long v13, v13, v37

    .line 264
    .line 265
    if-eqz v13, :cond_19

    .line 266
    .line 267
    if-eqz v0, :cond_17

    .line 268
    .line 269
    iget-object v13, v0, Lcom/moviecine/movieid/model/a;->o:Landroidx/databinding/ObservableField;

    .line 270
    goto :goto_15

    .line 271
    :cond_17
    const/4 v13, 0x0

    .line 272
    :goto_15
    const/4 v14, 0x4

    .line 273
    .line 274
    .line 275
    invoke-virtual {v1, v14, v13}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 276
    .line 277
    if-eqz v13, :cond_18

    .line 278
    .line 279
    .line 280
    invoke-virtual {v13}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 281
    move-result-object v13

    .line 282
    .line 283
    check-cast v13, Ljava/lang/Integer;

    .line 284
    goto :goto_16

    .line 285
    :cond_18
    const/4 v13, 0x0

    .line 286
    .line 287
    .line 288
    :goto_16
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    .line 289
    move-result v13

    .line 290
    goto :goto_17

    .line 291
    :cond_19
    const/4 v13, 0x0

    .line 292
    .line 293
    :goto_17
    const-wide/16 v33, 0x620

    .line 294
    .line 295
    and-long v41, v2, v33

    .line 296
    .line 297
    const-wide/16 v37, 0x0

    .line 298
    .line 299
    cmp-long v14, v41, v37

    .line 300
    .line 301
    if-eqz v14, :cond_1b

    .line 302
    .line 303
    if-eqz v0, :cond_1a

    .line 304
    .line 305
    iget-object v14, v0, Lcom/moviecine/movieid/model/a;->q:Landroidx/databinding/ObservableField;

    .line 306
    .line 307
    move-object/from16 v16, v4

    .line 308
    goto :goto_18

    .line 309
    .line 310
    :cond_1a
    move-object/from16 v16, v4

    .line 311
    const/4 v14, 0x0

    .line 312
    :goto_18
    const/4 v4, 0x5

    .line 313
    .line 314
    .line 315
    invoke-virtual {v1, v4, v14}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 316
    .line 317
    if-eqz v14, :cond_1c

    .line 318
    .line 319
    .line 320
    invoke-virtual {v14}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 321
    move-result-object v4

    .line 322
    .line 323
    check-cast v4, Ljava/lang/String;

    .line 324
    goto :goto_19

    .line 325
    .line 326
    :cond_1b
    move-object/from16 v16, v4

    .line 327
    :cond_1c
    const/4 v4, 0x0

    .line 328
    .line 329
    :goto_19
    const-wide/16 v31, 0x680

    .line 330
    .line 331
    and-long v41, v2, v31

    .line 332
    .line 333
    const-wide/16 v37, 0x0

    .line 334
    .line 335
    cmp-long v14, v41, v37

    .line 336
    .line 337
    if-eqz v14, :cond_1e

    .line 338
    .line 339
    if-eqz v0, :cond_1d

    .line 340
    .line 341
    iget-object v14, v0, Lcom/moviecine/movieid/model/a;->k:Landroidx/databinding/ObservableField;

    .line 342
    .line 343
    move-object/from16 v41, v4

    .line 344
    goto :goto_1a

    .line 345
    .line 346
    :cond_1d
    move-object/from16 v41, v4

    .line 347
    const/4 v14, 0x0

    .line 348
    :goto_1a
    const/4 v4, 0x7

    .line 349
    .line 350
    .line 351
    invoke-virtual {v1, v4, v14}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 352
    .line 353
    if-eqz v14, :cond_1f

    .line 354
    .line 355
    .line 356
    invoke-virtual {v14}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 357
    move-result-object v4

    .line 358
    .line 359
    check-cast v4, Ljava/lang/String;

    .line 360
    goto :goto_1b

    .line 361
    .line 362
    :cond_1e
    move-object/from16 v41, v4

    .line 363
    :cond_1f
    const/4 v4, 0x0

    .line 364
    .line 365
    :goto_1b
    const-wide/16 v27, 0x700

    .line 366
    .line 367
    and-long v42, v2, v27

    .line 368
    .line 369
    const-wide/16 v37, 0x0

    .line 370
    .line 371
    cmp-long v14, v42, v37

    .line 372
    .line 373
    if-eqz v14, :cond_21

    .line 374
    .line 375
    if-eqz v0, :cond_20

    .line 376
    .line 377
    iget-object v0, v0, Lcom/moviecine/movieid/model/a;->l:Landroidx/databinding/ObservableField;

    .line 378
    goto :goto_1c

    .line 379
    :cond_20
    const/4 v0, 0x0

    .line 380
    .line 381
    :goto_1c
    const/16 v14, 0x8

    .line 382
    .line 383
    .line 384
    invoke-virtual {v1, v14, v0}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    .line 385
    .line 386
    if-eqz v0, :cond_21

    .line 387
    .line 388
    .line 389
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 390
    move-result-object v0

    .line 391
    .line 392
    check-cast v0, Ljava/lang/String;

    .line 393
    move-object v14, v12

    .line 394
    goto :goto_1d

    .line 395
    :cond_21
    move-object v14, v12

    .line 396
    const/4 v0, 0x0

    .line 397
    :goto_1d
    move-object v12, v10

    .line 398
    move-object v10, v8

    .line 399
    move v8, v6

    .line 400
    move-object v6, v15

    .line 401
    move v15, v13

    .line 402
    move-object v13, v11

    .line 403
    move v11, v9

    .line 404
    move v9, v7

    .line 405
    move v7, v5

    .line 406
    move-object v5, v4

    .line 407
    .line 408
    move-object/from16 v4, v16

    .line 409
    .line 410
    move-object/from16 v16, v41

    .line 411
    goto :goto_1e

    .line 412
    :cond_22
    const/4 v0, 0x0

    .line 413
    const/4 v4, 0x0

    .line 414
    const/4 v5, 0x0

    .line 415
    const/4 v6, 0x0

    .line 416
    const/4 v7, 0x0

    .line 417
    const/4 v8, 0x0

    .line 418
    const/4 v9, 0x0

    .line 419
    const/4 v10, 0x0

    .line 420
    const/4 v11, 0x0

    .line 421
    const/4 v12, 0x0

    .line 422
    const/4 v13, 0x0

    .line 423
    const/4 v14, 0x0

    .line 424
    const/4 v15, 0x0

    .line 425
    .line 426
    const/16 v16, 0x0

    .line 427
    .line 428
    :goto_1e
    and-long v25, v2, v25

    .line 429
    .line 430
    const-wide/16 v37, 0x0

    .line 431
    .line 432
    cmp-long v25, v25, v37

    .line 433
    .line 434
    if-eqz v25, :cond_23

    .line 435
    .line 436
    move-object/from16 v25, v12

    .line 437
    .line 438
    iget-object v12, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->b:Landroid/widget/ProgressBar;

    .line 439
    .line 440
    .line 441
    invoke-virtual {v12, v15}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 442
    goto :goto_1f

    .line 443
    .line 444
    :cond_23
    move-object/from16 v25, v12

    .line 445
    .line 446
    :goto_1f
    and-long v21, v2, v21

    .line 447
    .line 448
    cmp-long v12, v21, v37

    .line 449
    .line 450
    if-eqz v12, :cond_24

    .line 451
    .line 452
    iget-object v12, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->b:Landroid/widget/ProgressBar;

    .line 453
    .line 454
    .line 455
    invoke-virtual {v12, v10}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 456
    .line 457
    iget-object v10, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->i:Landroid/widget/TextView;

    .line 458
    .line 459
    .line 460
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 461
    move-result-object v11

    .line 462
    .line 463
    .line 464
    invoke-static {v10, v11}, Lhl/a;->a(Landroid/view/View;Ljava/lang/Boolean;)V

    .line 465
    .line 466
    iget-object v10, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->j:Landroid/widget/TextView;

    .line 467
    .line 468
    .line 469
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 470
    move-result-object v9

    .line 471
    .line 472
    .line 473
    invoke-static {v10, v9}, Lhl/a;->a(Landroid/view/View;Ljava/lang/Boolean;)V

    .line 474
    .line 475
    :cond_24
    and-long v9, v2, v23

    .line 476
    .line 477
    const-wide/16 v11, 0x0

    .line 478
    .line 479
    cmp-long v9, v9, v11

    .line 480
    .line 481
    if-eqz v9, :cond_25

    .line 482
    .line 483
    iget-object v9, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->c:Landroid/widget/RelativeLayout;

    .line 484
    .line 485
    .line 486
    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    .line 487
    .line 488
    :cond_25
    and-long v8, v2, v17

    .line 489
    .line 490
    cmp-long v8, v8, v11

    .line 491
    .line 492
    if-eqz v8, :cond_26

    .line 493
    .line 494
    iget-object v8, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->c:Landroid/widget/RelativeLayout;

    .line 495
    const/4 v9, 0x0

    .line 496
    .line 497
    .line 498
    invoke-static {v8, v14, v9}, Lhl/a;->b(Landroid/view/View;Lel/b;Z)V

    .line 499
    .line 500
    iget-object v8, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->e:Landroid/widget/LinearLayout;

    .line 501
    .line 502
    .line 503
    invoke-static {v8, v4}, Lhl/a;->c(Landroid/view/View;Lel/b;)V

    .line 504
    .line 505
    iget-object v4, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->e:Landroid/widget/LinearLayout;

    .line 506
    .line 507
    .line 508
    invoke-static {v4, v6, v9}, Lhl/a;->b(Landroid/view/View;Lel/b;Z)V

    .line 509
    .line 510
    :cond_26
    const-wide/16 v8, 0x608

    .line 511
    and-long/2addr v8, v2

    .line 512
    .line 513
    cmp-long v4, v8, v11

    .line 514
    .line 515
    if-eqz v4, :cond_27

    .line 516
    .line 517
    iget-object v4, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->f:Landroid/widget/CheckBox;

    .line 518
    .line 519
    .line 520
    invoke-static {v4, v7}, Landroidx/databinding/adapters/CompoundButtonBindingAdapter;->setChecked(Landroid/widget/CompoundButton;Z)V

    .line 521
    .line 522
    :cond_27
    const-wide/16 v6, 0x400

    .line 523
    and-long/2addr v6, v2

    .line 524
    .line 525
    cmp-long v4, v6, v11

    .line 526
    .line 527
    if-eqz v4, :cond_28

    .line 528
    .line 529
    iget-object v4, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->f:Landroid/widget/CheckBox;

    .line 530
    .line 531
    iget-object v6, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->l:Landroidx/databinding/InverseBindingListener;

    .line 532
    const/4 v7, 0x0

    .line 533
    .line 534
    .line 535
    invoke-static {v4, v7, v6}, Landroidx/databinding/adapters/CompoundButtonBindingAdapter;->setListeners(Landroid/widget/CompoundButton;Landroid/widget/CompoundButton$OnCheckedChangeListener;Landroidx/databinding/InverseBindingListener;)V

    .line 536
    .line 537
    :cond_28
    const-wide/16 v6, 0x680

    .line 538
    and-long/2addr v6, v2

    .line 539
    .line 540
    cmp-long v4, v6, v11

    .line 541
    .line 542
    if-eqz v4, :cond_29

    .line 543
    .line 544
    iget-object v4, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->g:Lcom/moviecine/movieid/widgets/cardbanner/view/RoundedImageView;

    .line 545
    .line 546
    .line 547
    const v6, 0x7f0802e1

    .line 548
    .line 549
    .line 550
    invoke-static {v4, v5, v6}, Lgl/a;->a(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 551
    .line 552
    :cond_29
    const-wide/16 v4, 0x700

    .line 553
    and-long/2addr v4, v2

    .line 554
    .line 555
    cmp-long v4, v4, v11

    .line 556
    .line 557
    if-eqz v4, :cond_2a

    .line 558
    .line 559
    iget-object v4, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->h:Landroid/widget/TextView;

    .line 560
    .line 561
    .line 562
    invoke-static {v4, v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 563
    .line 564
    :cond_2a
    const-wide/16 v4, 0x604

    .line 565
    and-long/2addr v4, v2

    .line 566
    .line 567
    cmp-long v0, v4, v11

    .line 568
    .line 569
    if-eqz v0, :cond_2b

    .line 570
    .line 571
    iget-object v0, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->i:Landroid/widget/TextView;

    .line 572
    .line 573
    .line 574
    invoke-static {v0, v13}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 575
    .line 576
    :cond_2b
    and-long v4, v2, v19

    .line 577
    .line 578
    cmp-long v0, v4, v11

    .line 579
    .line 580
    if-eqz v0, :cond_2c

    .line 581
    .line 582
    iget-object v0, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->j:Landroid/widget/TextView;

    .line 583
    .line 584
    move-object/from16 v10, v25

    .line 585
    .line 586
    .line 587
    invoke-static {v0, v10}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 588
    .line 589
    :cond_2c
    const-wide/16 v4, 0x620

    .line 590
    and-long/2addr v2, v4

    .line 591
    .line 592
    cmp-long v0, v2, v11

    .line 593
    .line 594
    if-eqz v0, :cond_2d

    .line 595
    .line 596
    iget-object v0, v1, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->k:Landroid/widget/TextView;

    .line 597
    .line 598
    move-object/from16 v2, v16

    .line 599
    .line 600
    .line 601
    invoke-static {v0, v2}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 602
    :cond_2d
    return-void

    .line 603
    :catchall_0
    move-exception v0

    .line 604
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 605
    throw v0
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

.method public final f(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Integer;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x10

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public final g(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x1

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public final h(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Integer;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x2

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public hasPendingBindings()Z
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    .line 3
    :try_start_0
    iget-wide v0, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 4
    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long v0, v0, v2

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    const/4 v0, 0x1

    .line 11
    monitor-exit p0

    .line 12
    return v0

    .line 13
    :cond_0
    monitor-exit p0

    .line 14
    const/4 v0, 0x0

    .line 15
    return v0

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    throw v0
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
.end method

.method public final i(Landroidx/databinding/ObservableField;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x20

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public invalidateAll()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    .line 3
    const-wide/16 v0, 0x400

    .line 4
    .line 5
    :try_start_0
    iput-wide v0, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    .line 10
    return-void

    .line 11
    :catchall_0
    move-exception v0

    .line 12
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 13
    throw v0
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

.method public final j(Landroidx/databinding/ObservableBoolean;I)Z
    .locals 2

    .line 1
    .line 2
    if-nez p2, :cond_0

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v0, 0x40

    .line 8
    or-long/2addr p1, v0

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0

    .line 12
    const/4 p1, 0x1

    .line 13
    return p1

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p1

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    return p1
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

.method public k(Lcom/moviecine/movieid/model/a;)V
    .locals 4
    .param p1    # Lcom/moviecine/movieid/model/a;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBinding;->d:Lcom/moviecine/movieid/model/a;

    .line 3
    monitor-enter p0

    .line 4
    .line 5
    :try_start_0
    iget-wide v0, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 6
    .line 7
    const-wide/16 v2, 0x200

    .line 8
    or-long/2addr v0, v2

    .line 9
    .line 10
    iput-wide v0, p0, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->m:J

    .line 11
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    const/4 p1, 0x7

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    .line 16
    .line 17
    .line 18
    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    .line 19
    return-void

    .line 20
    :catchall_0
    move-exception p1

    .line 21
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    throw p1
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public onFieldChange(ILjava/lang/Object;I)Z
    .locals 0

    .line 1
    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    const/4 p1, 0x0

    .line 5
    return p1

    .line 6
    .line 7
    :pswitch_0
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->e(Landroidx/databinding/ObservableField;I)Z

    .line 11
    move-result p1

    .line 12
    return p1

    .line 13
    .line 14
    :pswitch_1
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->b(Landroidx/databinding/ObservableField;I)Z

    .line 18
    move-result p1

    .line 19
    return p1

    .line 20
    .line 21
    :pswitch_2
    check-cast p2, Landroidx/databinding/ObservableBoolean;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->j(Landroidx/databinding/ObservableBoolean;I)Z

    .line 25
    move-result p1

    .line 26
    return p1

    .line 27
    .line 28
    :pswitch_3
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->i(Landroidx/databinding/ObservableField;I)Z

    .line 32
    move-result p1

    .line 33
    return p1

    .line 34
    .line 35
    :pswitch_4
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->f(Landroidx/databinding/ObservableField;I)Z

    .line 39
    move-result p1

    .line 40
    return p1

    .line 41
    .line 42
    :pswitch_5
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->d(Landroidx/databinding/ObservableField;I)Z

    .line 46
    move-result p1

    .line 47
    return p1

    .line 48
    .line 49
    :pswitch_6
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->c(Landroidx/databinding/ObservableField;I)Z

    .line 53
    move-result p1

    .line 54
    return p1

    .line 55
    .line 56
    :pswitch_7
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->h(Landroidx/databinding/ObservableField;I)Z

    .line 60
    move-result p1

    .line 61
    return p1

    .line 62
    .line 63
    :pswitch_8
    check-cast p2, Landroidx/databinding/ObservableField;

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0, p2, p3}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->g(Landroidx/databinding/ObservableField;I)Z

    .line 67
    move-result p1

    .line 68
    return p1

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
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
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

.method public setVariable(ILjava/lang/Object;)Z
    .locals 1
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 1
    const/4 v0, 0x7

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    check-cast p2, Lcom/moviecine/movieid/model/a;

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Lcom/moviecine/movieid/databinding/ItemDownnloadingVideoBindingImpl;->k(Lcom/moviecine/movieid/model/a;)V

    .line 9
    const/4 p1, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 p1, 0x0

    .line 12
    :goto_0
    return p1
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
