.class public Lcom/moviecine/movieid/ui/mine/share/ExtensionRecordActivity;
.super Lcom/moviecine/movieid/app/BaseActivity;
.source "ExtensionRecordActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/moviecine/movieid/app/BaseActivity<",
        "Lcom/moviecine/movieid/databinding/ActivityExtensionRecordBinding;",
        "Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/moviecine/movieid/app/BaseActivity;-><init>()V

    .line 4
    return-void
    .line 5
    .line 6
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
.end method


# virtual methods
.method public initContentView(Landroid/os/Bundle;)I
    .locals 0

    const p1, 0x7f0d0029

    return p1
.end method

.method public initData()V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initData()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 6
    .line 7
    check-cast v0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->r()V

    .line 11
    return-void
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
.end method

.method public initVariableId()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public initViewModel()Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;
    .locals 3

    .line 2
    new-instance v0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    move-result-object v1

    invoke-static {}, Ly8/a;->a()Ld9/a;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;-><init>(Landroid/app/Application;Ld9/a;)V

    return-object v0
.end method

.method public bridge synthetic initViewModel()Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/mine/share/ExtensionRecordActivity;->initViewModel()Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    move-result-object v0

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    invoke-static {p0}, Lql/n;->a(Landroid/app/Activity;)V

    .line 7
    return-void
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
