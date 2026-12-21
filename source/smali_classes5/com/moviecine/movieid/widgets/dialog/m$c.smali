.class public Lcom/moviecine/movieid/widgets/dialog/m$c;
.super Ljava/lang/Object;
.source "VideoFeedbackPop.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/dialog/FeedbackTagVertalAdapter$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/m;-><init>(Landroid/content/Context;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Lcom/moviecine/movieid/widgets/dialog/m;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/m;Landroid/content/Context;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->b:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 3
    .line 4
    iput-object p2, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->a:Landroid/content/Context;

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
.method public a(I)V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->b:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/m;->c(Lcom/moviecine/movieid/widgets/dialog/m;)Lcom/moviecine/movieid/widgets/dialog/FeedbackTagVertalAdapter;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->b:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 9
    .line 10
    .line 11
    invoke-static {v1}, Lcom/moviecine/movieid/widgets/dialog/m;->b(Lcom/moviecine/movieid/widgets/dialog/m;)Ljava/util/List;

    .line 12
    move-result-object v1

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1, p1}, Lcom/moviecine/movieid/widgets/dialog/FeedbackTagVertalAdapter;->g(Ljava/util/List;I)V

    .line 16
    .line 17
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->b:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 18
    .line 19
    .line 20
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/m;->d(Lcom/moviecine/movieid/widgets/dialog/m;)Landroid/widget/TextView;

    .line 21
    move-result-object p1

    .line 22
    .line 23
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->a:Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 27
    move-result-object v0

    .line 28
    .line 29
    .line 30
    const v1, 0x7f06027e

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    .line 34
    move-result v0

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    .line 39
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->b:Lcom/moviecine/movieid/widgets/dialog/m;

    .line 40
    .line 41
    .line 42
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/m;->d(Lcom/moviecine/movieid/widgets/dialog/m;)Landroid/widget/TextView;

    .line 43
    move-result-object p1

    .line 44
    .line 45
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/m$c;->a:Landroid/content/Context;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 49
    move-result-object v0

    .line 50
    .line 51
    .line 52
    const v1, 0x7f0800d0

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 56
    move-result-object v0

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 60
    return-void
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
