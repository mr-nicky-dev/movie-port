.class public Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment$d;
.super Ljava/lang/Object;
.source "HomeContentListFragment.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/cardbanner/CardBanner$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;->lambda$initViewObservable$0(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment$d;->a:Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;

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
.method public a(I)V
    .locals 2

    .line 1
    .line 2
    new-instance v0, Landroid/os/Bundle;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6
    .line 7
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment$d;->a:Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;

    .line 8
    .line 9
    .line 10
    invoke-static {v1}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;->access$200(Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;)Ljava/util/List;

    .line 11
    move-result-object v1

    .line 12
    .line 13
    .line 14
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    check-cast p1, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 21
    move-result p1

    .line 22
    .line 23
    const-string v1, "id"

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 27
    .line 28
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment$d;->a:Lcom/moviecine/movieid/ui/homecontent/HomeContentListFragment;

    .line 29
    .line 30
    const-class v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, v1, v0}, Lme/goldze/mvvmhabit/base/BaseFragment;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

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
.end method
