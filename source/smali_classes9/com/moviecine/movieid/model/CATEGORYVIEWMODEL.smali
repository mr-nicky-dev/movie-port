.class public Lcom/moviecine/movieid/model/CATEGORYVIEWMODEL;
.super Lme/goldze/mvvmhabit/base/BaseViewModel;
.source "CATEGORYVIEWMODEL.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/goldze/mvvmhabit/base/BaseViewModel<",
        "Ld9/a;",
        ">;"
    }
.end annotation


# instance fields
.field public f:Lel/b;


# direct methods
.method public constructor <init>(Landroid/app/Application;Ld9/a;)V
    .locals 0
    .param p1    # Landroid/app/Application;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lme/goldze/mvvmhabit/base/BaseViewModel;-><init>(Landroid/app/Application;Lil/a;)V

    .line 4
    .line 5
    new-instance p1, Lel/b;

    .line 6
    .line 7
    new-instance p2, Lm9/a;

    .line 8
    .line 9
    .line 10
    invoke-direct {p2, p0}, Lm9/a;-><init>(Lcom/moviecine/movieid/model/CATEGORYVIEWMODEL;)V

    .line 11
    .line 12
    .line 13
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 14
    .line 15
    iput-object p1, p0, Lcom/moviecine/movieid/model/CATEGORYVIEWMODEL;->f:Lel/b;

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

.method public static synthetic l(Lcom/moviecine/movieid/model/CATEGORYVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/CATEGORYVIEWMODEL;->m()V

    return-void
.end method

.method private synthetic m()V
    .locals 1

    .line 1
    .line 2
    const-class v0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->startActivity(Ljava/lang/Class;)V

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
