.class public Lcom/moviecine/movieid/widgets/cardbanner/view/CardView$a;
.super Landroid/os/Handler;
.source "CardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/cardbanner/view/CardView$a;->a:Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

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
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/cardbanner/view/CardView$a;->a:Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;

    .line 3
    .line 4
    .line 5
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;->a(Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;)I

    .line 6
    move-result p1

    .line 7
    .line 8
    if-lez p1, :cond_0

    .line 9
    .line 10
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/cardbanner/view/CardView$a;->a:Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;

    .line 11
    .line 12
    .line 13
    const v0, 0xfffffff

    .line 14
    const/4 v1, 0x2

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;->a(Lcom/moviecine/movieid/widgets/cardbanner/view/CardView;)I

    .line 18
    move-result v2

    .line 19
    rem-int/2addr v1, v2

    .line 20
    shr-int/2addr v0, v1

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 24
    :cond_0
    return-void
    .line 25
    .line 26
.end method
