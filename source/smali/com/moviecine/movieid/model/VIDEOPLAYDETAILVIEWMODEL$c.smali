.class public Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL$c;
.super Ljava/lang/Object;
.source "VIDEOPLAYDETAILVIEWMODEL.java"

# interfaces
.implements Lsh/u;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->b1(Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lsh/u<",
        "Lme/goldze/mvvmhabit/http/BaseResponse<",
        "Lcom/moviecine/movieid/netbean/CollectionVideoEntry;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;

.field public final synthetic c:Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL$c;->c:Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 3
    .line 4
    iput-object p2, p0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL$c;->b:Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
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


# virtual methods
.method public a(Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/goldze/mvvmhabit/http/BaseResponse<",
            "Lcom/moviecine/movieid/netbean/CollectionVideoEntry;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->isOk()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lcom/moviecine/movieid/db/VideoCollectionDao;->getInstance()Lcom/moviecine/movieid/db/VideoCollectionDao;

    .line 16
    move-result-object p1

    .line 17
    .line 18
    iget-object v0, p0, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL$c;->b:Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/db/VideoCollectionDao;->insert(Lcom/moviecine/movieid/dbtable/VideoCollectionEntry;)J

    .line 22
    :cond_0
    return-void
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onSubscribe(Lwh/b;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1
    .line 2
    check-cast p1, Lme/goldze/mvvmhabit/http/BaseResponse;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL$c;->a(Lme/goldze/mvvmhabit/http/BaseResponse;)V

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
