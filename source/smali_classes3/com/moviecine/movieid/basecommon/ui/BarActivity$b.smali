.class public Lcom/moviecine/movieid/basecommon/ui/BarActivity$b;
.super Ljava/lang/Object;
.source "BarActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/basecommon/ui/BarActivity;->setActionBarTitle(Ljava/lang/String;ZLj9/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lj9/c;

.field public final synthetic c:Lcom/moviecine/movieid/basecommon/ui/BarActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/basecommon/ui/BarActivity;Lj9/c;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/basecommon/ui/BarActivity$b;->c:Lcom/moviecine/movieid/basecommon/ui/BarActivity;

    .line 3
    .line 4
    iput-object p2, p0, Lcom/moviecine/movieid/basecommon/ui/BarActivity$b;->b:Lj9/c;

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
    .locals 0

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/basecommon/ui/BarActivity$b;->b:Lj9/c;

    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-interface {p1}, Lj9/c;->apply()V

    .line 8
    goto :goto_0

    .line 9
    .line 10
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/basecommon/ui/BarActivity$b;->c:Lcom/moviecine/movieid/basecommon/ui/BarActivity;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    .line 14
    :goto_0
    return-void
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
