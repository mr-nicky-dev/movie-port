.class public Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;
.super Ljava/lang/Object;
.source "SetLanguageDialog.java"

# interfaces
.implements Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageAdapter$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;->b(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/List;

.field public final synthetic b:Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;Ljava/util/List;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;->b:Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;

    .line 3
    .line 4
    iput-object p2, p0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;->a:Ljava/util/List;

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
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;->b:Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;

    .line 3
    .line 4
    iget-object v0, v0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;->g:Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageAdapter;

    .line 5
    .line 6
    iget-object v1, p0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;->a:Ljava/util/List;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageAdapter;->g(Ljava/util/List;I)V

    .line 10
    .line 11
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;->b:Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog$a;->a:Ljava/util/List;

    .line 14
    .line 15
    .line 16
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 17
    move-result-object p1

    .line 18
    .line 19
    check-cast p1, Lcom/moviecine/movieid/netbean/SetLanguageEntry;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/SetLanguageEntry;->getName()Ljava/lang/String;

    .line 23
    move-result-object p1

    .line 24
    .line 25
    iput-object p1, v0, Lcom/moviecine/movieid/ui/mine/languageswitching/SetLanguageDialog;->f:Ljava/lang/String;

    .line 26
    return-void
.end method
