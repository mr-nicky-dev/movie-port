.class public Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment$a;
.super Ljava/lang/Object;
.source "HomeRecommendMultipleListFragment.java"

# interfaces
.implements Lrb/g;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;->initRefresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment$a;->b:Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;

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
.method public d(Lpb/f;)V
    .locals 2
    .param p1    # Lpb/f;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    const/4 p1, 0x0

    .line 2
    .line 3
    sput p1, Lcom/moviecine/movieid/app/AppApplication;->bannerIndex:I

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment$a;->b:Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;

    .line 6
    .line 7
    .line 8
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;->access$000(Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListFragment;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 9
    move-result-object v0

    .line 10
    .line 11
    check-cast v0, Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListViewModel;

    .line 12
    const/4 v1, 0x1

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1, p1}, Lcom/moviecine/movieid/ui/homecontent/recommend/HomeRecommendMultipleListViewModel;->w(ZZ)V

    .line 16
    return-void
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
