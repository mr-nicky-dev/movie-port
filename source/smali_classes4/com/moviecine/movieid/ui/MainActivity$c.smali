.class public Lcom/moviecine/movieid/ui/MainActivity$c;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lwa/f$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/MainActivity;->K(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwa/f;

.field public final synthetic b:Lcom/moviecine/movieid/ui/MainActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/MainActivity;Lwa/f;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/MainActivity$c;->b:Lcom/moviecine/movieid/ui/MainActivity;

    .line 3
    .line 4
    iput-object p2, p0, Lcom/moviecine/movieid/ui/MainActivity$c;->a:Lwa/f;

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
    iget-object v0, p0, Lcom/moviecine/movieid/ui/MainActivity$c;->a:Lwa/f;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 6
    .line 7
    new-instance v0, Landroid/os/Bundle;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 11
    .line 12
    const-string v1, "id"

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 16
    .line 17
    iget-object p1, p0, Lcom/moviecine/movieid/ui/MainActivity$c;->b:Lcom/moviecine/movieid/ui/MainActivity;

    .line 18
    .line 19
    const-class v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, v1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 23
    return-void
    .line 24
    .line 25
    .line 26
.end method
