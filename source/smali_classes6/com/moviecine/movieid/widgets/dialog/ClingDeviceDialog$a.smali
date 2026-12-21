.class public Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;
.super Ljava/lang/Object;
.source "ClingDeviceDialog.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/dialog/cling/DeviceAdapter$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->f(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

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
.method public a()V
    .locals 2

    .line 1
    .line 2
    const-string v0, "onDeviceAdded"

    .line 3
    .line 4
    const-string v1, "onItemAdd "

    .line 5
    .line 6
    .line 7
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 10
    .line 11
    .line 12
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->b(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;)Landroidx/recyclerview/widget/RecyclerView;

    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 18
    .line 19
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 20
    .line 21
    .line 22
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->c(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;)Landroid/widget/TextView;

    .line 23
    move-result-object v0

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 27
    .line 28
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 29
    .line 30
    .line 31
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->d(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;)Landroid/widget/LinearLayout;

    .line 32
    move-result-object v0

    .line 33
    .line 34
    const/16 v1, 0x8

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 38
    .line 39
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 40
    .line 41
    .line 42
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->e(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;)Landroid/widget/LinearLayout;

    .line 43
    move-result-object v0

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 47
    return-void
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
.end method

.method public b(Lgn/a;)V
    .locals 3
    .param p1    # Lgn/a;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgn/a<",
            "***>;)V"
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 3
    .line 4
    iput-object p1, v0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->n:Lgn/a;

    .line 5
    .line 6
    sget-object v0, Lw/a;->b:Lw/a;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p1}, Lw/a;->o(Lgn/a;)Z

    .line 10
    move-result v1

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, p1}, Lw/a;->j(Lgn/a;)V

    .line 16
    .line 17
    :cond_0
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 18
    .line 19
    new-instance v2, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a$a;

    .line 20
    .line 21
    .line 22
    invoke-direct {v2, p0}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a$a;-><init>(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, p1, v2}, Lw/a;->i(Lgn/a;Lx/o;)Lx/l;

    .line 26
    move-result-object p1

    .line 27
    .line 28
    iput-object p1, v1, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->m:Lx/l;

    .line 29
    .line 30
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V

    .line 34
    return-void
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
