.class public Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;
.super Ljava/lang/Object;
.source "CommentListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;->f(Landroidx/databinding/ViewDataBinding;IIILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lm9/y0;

.field public final synthetic c:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;Lm9/y0;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 3
    .line 4
    iput-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->b:Lm9/y0;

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
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 3
    .line 4
    new-instance v1, Lwa/i;

    .line 5
    .line 6
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 7
    .line 8
    iget-object v2, v2, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;->s:Landroid/content/Context;

    .line 9
    .line 10
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->b:Lm9/y0;

    .line 11
    .line 12
    .line 13
    invoke-direct {v1, v2, v3}, Lwa/i;-><init>(Landroid/content/Context;Lm9/y0;)V

    .line 14
    .line 15
    iput-object v1, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;->t:Lwa/i;

    .line 16
    .line 17
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 18
    .line 19
    iget-object v0, v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;->t:Lwa/i;

    .line 20
    .line 21
    .line 22
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 23
    move-result-object v1

    .line 24
    .line 25
    const/high16 v2, -0x3df40000    # -35.0f

    .line 26
    .line 27
    .line 28
    invoke-static {v2, v1}, Lql/j;->a(FLandroid/content/Context;)I

    .line 29
    move-result v1

    .line 30
    const/4 v2, 0x0

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p1, v1, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    .line 34
    .line 35
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;

    .line 36
    .line 37
    iget-object p1, p1, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter;->t:Lwa/i;

    .line 38
    .line 39
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a$a;

    .line 40
    .line 41
    .line 42
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/CommentListAdapter$a;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v0}, Lwa/i;->a(Lwa/i$b;)V

    .line 46
    return-void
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
