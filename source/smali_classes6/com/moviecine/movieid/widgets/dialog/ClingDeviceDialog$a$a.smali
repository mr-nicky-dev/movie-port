.class public Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a$a;
.super Ljava/lang/Object;
.source "ClingDeviceDialog.java"

# interfaces
.implements Lx/o;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->b(Lgn/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;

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
.method public a(Lgn/a;)V
    .locals 1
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
    const-string p1, "DLNACastManager"

    .line 3
    .line 4
    const-string v0, "onDisconnected"

    .line 5
    .line 6
    .line 7
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;

    .line 10
    .line 11
    iget-object p1, p1, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->i()V

    .line 15
    return-void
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

.method public b(Ltn/b;)V
    .locals 1
    .param p1    # Ltn/b;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ltn/b<",
            "*>;)V"
        }
    .end annotation

    .line 1
    .line 2
    const-string p1, "DLNACastManager"

    .line 3
    .line 4
    const-string v0, "onEventChanged"

    .line 5
    .line 6
    .line 7
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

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
.end method

.method public c(Lgn/a;)V
    .locals 2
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
    const-string v0, "DLNACastManager"

    .line 3
    .line 4
    const-string v1, "onConnected"

    .line 5
    .line 6
    .line 7
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;

    .line 10
    .line 11
    iget-object v0, v0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$a;->a:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;

    .line 12
    .line 13
    iget-object v1, v0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->o:Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$b;

    .line 14
    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    iget-object v0, v0, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog;->m:Lx/l;

    .line 18
    .line 19
    .line 20
    invoke-interface {v1, v0, p1}, Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$b;->a(Lx/l;Lgn/a;)V

    .line 21
    :cond_0
    return-void
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method
