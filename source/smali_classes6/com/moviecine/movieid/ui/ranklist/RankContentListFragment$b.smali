.class public Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment$b;
.super Ljava/lang/Object;
.source "RankContentListFragment.java"

# interfaces
.implements Lrb/g;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;->initRefresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment$b;->b:Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;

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
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment$b;->b:Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;

    .line 3
    .line 4
    .line 5
    invoke-static {p1}, Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;->access$000(Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    check-cast p1, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;

    .line 9
    const/4 v0, 0x1

    .line 10
    const/4 v1, 0x0

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, v0, v1}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->u(ZZ)V

    .line 14
    .line 15
    iget-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment$b;->b:Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;

    .line 16
    .line 17
    .line 18
    invoke-static {p1}, Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;->access$100(Lcom/moviecine/movieid/ui/ranklist/RankContentListFragment;)Lcom/moviecine/movieid/ui/ranklist/RankMultipleListAdapter;

    .line 19
    move-result-object p1

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Lcom/moviecine/movieid/ui/ranklist/RankMultipleListAdapter;->n()V

    .line 23
    return-void
    .line 24
    .line 25
    .line 26
.end method
