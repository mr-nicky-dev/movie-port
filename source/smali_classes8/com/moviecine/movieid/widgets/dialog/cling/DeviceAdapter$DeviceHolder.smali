.class public final Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$DeviceHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DeviceAdapter.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "DeviceHolder"
.end annotation


# instance fields
.field public final l:Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;

.field public final m:Landroid/widget/TextView;

.field public final synthetic n:Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter;Landroid/view/View;Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;",
            ")V"
        }
    .end annotation

    .line 1
    .line 2
    const-string v0, "itemView"

    .line 3
    .line 4
    .line 5
    invoke-static {p2, v0}, Lmj/p;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    const-string v0, "itemSelectedListener"

    .line 8
    .line 9
    .line 10
    invoke-static {p3, v0}, Lmj/p;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    .line 12
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$DeviceHolder;->n:Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter;

    .line 13
    .line 14
    .line 15
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 16
    .line 17
    iput-object p3, p0, Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$DeviceHolder;->l:Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;

    .line 18
    .line 19
    .line 20
    const p1, 0x7f0a0175

    .line 21
    .line 22
    .line 23
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 24
    move-result-object p1

    .line 25
    .line 26
    const-string p3, "findViewById(...)"

    .line 27
    .line 28
    .line 29
    invoke-static {p1, p3}, Lmj/p;->i(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    .line 31
    check-cast p1, Landroid/widget/TextView;

    .line 32
    .line 33
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$DeviceHolder;->m:Landroid/widget/TextView;

    .line 34
    .line 35
    .line 36
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 37
    return-void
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


# virtual methods
.method public final b(Lgn/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgn/a<",
            "***>;)V"
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$DeviceHolder;->m:Landroid/widget/TextView;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Lgn/a;->m()Lgn/b;

    .line 13
    move-result-object p1

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Lgn/b;->d()Ljava/lang/String;

    .line 17
    move-result-object p1

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    :cond_0
    return-void
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    .line 2
    .line 3
    const-string/jumbo v0, "v"

    .line 4
    .line 5
    .line 6
    invoke-static {p1, v0}, Lmj/p;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    instance-of v0, p1, Lgn/a;

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    check-cast p1, Lgn/a;

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 p1, 0x0

    .line 19
    .line 20
    :goto_0
    if-eqz p1, :cond_1

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$DeviceHolder;->l:Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;

    .line 23
    .line 24
    .line 25
    invoke-interface {v0, p1}, Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;->b(Lgn/a;)V

    .line 26
    :cond_1
    return-void
.end method
