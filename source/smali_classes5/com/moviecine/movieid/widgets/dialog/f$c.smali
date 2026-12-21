.class public Lcom/moviecine/movieid/widgets/dialog/f$c;
.super Ljava/lang/Object;
.source "VideoDetailSetMorePop.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/dialog/c$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/f;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/widgets/dialog/f;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/f;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/f$c;->a:Lcom/moviecine/movieid/widgets/dialog/f;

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
.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/f$c;->a:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/f;->c(Lcom/moviecine/movieid/widgets/dialog/f;)Lcom/moviecine/movieid/widgets/dialog/c;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 10
    .line 11
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/f$c;->a:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 12
    .line 13
    .line 14
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/f;->f(Lcom/moviecine/movieid/widgets/dialog/f;)Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 15
    move-result-object v1

    .line 16
    .line 17
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/f$c;->a:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 18
    .line 19
    .line 20
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/f;->d(Lcom/moviecine/movieid/widgets/dialog/f;)Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 25
    move-result v5

    .line 26
    .line 27
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/f$c;->a:Lcom/moviecine/movieid/widgets/dialog/f;

    .line 28
    .line 29
    .line 30
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/f;->e(Lcom/moviecine/movieid/widgets/dialog/f;)I

    .line 31
    move-result v6

    .line 32
    const/4 v2, 0x1

    .line 33
    .line 34
    const-string v7, ""

    .line 35
    move-object v3, p1

    .line 36
    move-object v4, p2

    .line 37
    .line 38
    .line 39
    invoke-virtual/range {v1 .. v7}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->P(ILjava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    .line 40
    return-void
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
