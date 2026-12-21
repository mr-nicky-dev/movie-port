.class public final Lcom/moviecine/movieid/ui/web/GameActivity$b;
.super Landroid/webkit/WebChromeClient;
.source "GameActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/web/GameActivity;->initWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/web/GameActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/web/GameActivity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/web/GameActivity$b;->a:Lcom/moviecine/movieid/ui/web/GameActivity;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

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
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 2

    .line 1
    .line 2
    .line 3
    const-string/jumbo v0, "view"

    .line 4
    .line 5
    .line 6
    invoke-static {p1, v0}, Lmj/p;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    .line 8
    const/16 v0, 0x64

    .line 9
    .line 10
    if-ne p2, v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/ui/web/GameActivity$b;->a:Lcom/moviecine/movieid/ui/web/GameActivity;

    .line 13
    .line 14
    .line 15
    invoke-static {v0}, Lcom/moviecine/movieid/ui/web/GameActivity;->access$getProgressBar1$p(Lcom/moviecine/movieid/ui/web/GameActivity;)Landroid/widget/ProgressBar;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lmj/p;->g(Ljava/lang/Object;)V

    .line 20
    .line 21
    const/16 v1, 0x8

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 25
    goto :goto_0

    .line 26
    .line 27
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/web/GameActivity$b;->a:Lcom/moviecine/movieid/ui/web/GameActivity;

    .line 28
    .line 29
    .line 30
    invoke-static {v0}, Lcom/moviecine/movieid/ui/web/GameActivity;->access$getProgressBar1$p(Lcom/moviecine/movieid/ui/web/GameActivity;)Landroid/widget/ProgressBar;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    .line 34
    invoke-static {v0}, Lmj/p;->g(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 38
    .line 39
    .line 40
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    .line 41
    return-void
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
