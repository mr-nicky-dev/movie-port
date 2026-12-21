.class public Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment$a;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "HomeContentSearchListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;->initData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment$a;->a:Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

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
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    .line 2
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment$a;->a:Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    .line 12
    move-result p1

    .line 13
    .line 14
    iput p1, p2, Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;->visibleItemCount:I

    .line 15
    .line 16
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment$a;->a:Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;

    .line 17
    .line 18
    iget p2, p1, Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;->visibleItemCount:I

    .line 19
    const/4 p3, 0x6

    .line 20
    .line 21
    if-ne p2, p3, :cond_0

    .line 22
    .line 23
    .line 24
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;->access$000(Lcom/moviecine/movieid/ui/homecontent/videosearch/HomeContentSearchListFragment;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 25
    move-result-object p1

    .line 26
    .line 27
    check-cast p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 28
    .line 29
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->j:Landroidx/databinding/ObservableBoolean;

    .line 30
    const/4 p2, 0x1

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, p2}, Landroidx/databinding/ObservableBoolean;->set(Z)V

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
