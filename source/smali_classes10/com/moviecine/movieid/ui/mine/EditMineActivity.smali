.class public Lcom/moviecine/movieid/ui/mine/EditMineActivity;
.super Lcom/moviecine/movieid/app/BaseActivity;
.source "EditMineActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/moviecine/movieid/app/BaseActivity<",
        "Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;",
        "Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;",
        ">;"
    }
.end annotation


# instance fields
.field public h:Lwa/a;

.field public i:Lwa/b;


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

.method private synthetic B(ILjava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 4
    move-result p2

    .line 5
    .line 6
    if-nez p2, :cond_0

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 p2, 0x1

    .line 9
    .line 10
    if-ne p1, p2, :cond_1

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->z()V

    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const/4 p2, 0x2

    .line 16
    .line 17
    if-ne p1, p2, :cond_2

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->A()V

    .line 21
    :cond_2
    :goto_0
    return-void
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

.method private synthetic C(Ljava/lang/Void;)V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/s;->b()Lha/s;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1, p0}, Lha/s;->a(Landroid/app/Activity;)V

    .line 8
    .line 9
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->h:Lwa/a;

    .line 10
    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    new-instance p1, Lwa/a;

    .line 14
    .line 15
    .line 16
    invoke-direct {p1, p0}, Lwa/a;-><init>(Landroid/content/Context;)V

    .line 17
    .line 18
    iput-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->h:Lwa/a;

    .line 19
    .line 20
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->h:Lwa/a;

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 23
    .line 24
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;

    .line 25
    .line 26
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;->g:Landroid/widget/TextView;

    .line 27
    .line 28
    const/16 v1, 0x50

    .line 29
    const/4 v2, 0x0

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, v0, v1, v2, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 33
    .line 34
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->h:Lwa/a;

    .line 35
    .line 36
    new-instance v0, Lcom/moviecine/movieid/ui/mine/EditMineActivity$a;

    .line 37
    .line 38
    .line 39
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity$a;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, v0}, Lwa/a;->a(Lwa/a$d;)V

    .line 43
    return-void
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

.method private synthetic D(Ljava/lang/Void;)V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/s;->b()Lha/s;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1, p0}, Lha/s;->a(Landroid/app/Activity;)V

    .line 8
    .line 9
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->i:Lwa/b;

    .line 10
    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    new-instance p1, Lwa/b;

    .line 14
    .line 15
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 16
    .line 17
    check-cast v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 18
    .line 19
    iget-object v0, v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->s:Landroidx/databinding/ObservableField;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 23
    move-result-object v0

    .line 24
    .line 25
    check-cast v0, Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    invoke-direct {p1, p0, v0}, Lwa/b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 29
    .line 30
    iput-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->i:Lwa/b;

    .line 31
    .line 32
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->i:Lwa/b;

    .line 33
    .line 34
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 35
    .line 36
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;

    .line 37
    .line 38
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;->g:Landroid/widget/TextView;

    .line 39
    .line 40
    const/16 v1, 0x50

    .line 41
    const/4 v2, 0x0

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, v0, v1, v2, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 45
    .line 46
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->i:Lwa/b;

    .line 47
    .line 48
    new-instance v0, Lcom/moviecine/movieid/ui/mine/EditMineActivity$b;

    .line 49
    .line 50
    .line 51
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity$b;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1, v0}, Lwa/b;->d(Lwa/b$f;)V

    .line 55
    return-void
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

.method private synthetic E(Ljava/lang/Void;)V
    .locals 3

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    check-cast p1, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 5
    .line 6
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 7
    .line 8
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;->c:Lcom/moviecine/movieid/widgets/ClearableEditText;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatEditText;->getText()Landroid/text/Editable;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 21
    .line 22
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;

    .line 23
    .line 24
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;->e:Lcom/moviecine/movieid/widgets/ClearableEditText;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Landroidx/appcompat/widget/AppCompatEditText;->getText()Landroid/text/Editable;

    .line 28
    move-result-object v1

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 32
    move-result-object v1

    .line 33
    .line 34
    iget-object v2, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 35
    .line 36
    check-cast v2, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;

    .line 37
    .line 38
    iget-object v2, v2, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;->d:Lcom/moviecine/movieid/widgets/ClearableEditText;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatEditText;->getText()Landroid/text/Editable;

    .line 42
    move-result-object v2

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 46
    move-result-object v2

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v0, v1, v2}, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    return-void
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

.method private synthetic F(Ln9/p;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    check-cast v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->v:Landroidx/databinding/ObservableField;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Ln9/p;->a()Ljava/lang/String;

    .line 10
    move-result-object p1

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 14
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

.method public static fileToBase64(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x1a
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    .line 3
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    .line 4
    .line 5
    .line 6
    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    .line 10
    move-result p0

    .line 11
    .line 12
    new-array p0, p0, [B

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    .line 16
    .line 17
    .line 18
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    .line 19
    move-result-object v2

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    .line 23
    move-result-object v0
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 24
    .line 25
    .line 26
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 27
    goto :goto_1

    .line 28
    :catch_0
    move-exception p0

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 32
    goto :goto_1

    .line 33
    :catch_1
    move-exception p0

    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception p0

    .line 36
    goto :goto_2

    .line 37
    :catch_2
    move-object v1, v0

    .line 38
    .line 39
    :catch_3
    if-eqz v1, :cond_0

    .line 40
    .line 41
    .line 42
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 43
    goto :goto_1

    .line 44
    :catch_4
    move-exception p0

    .line 45
    move-object v1, v0

    .line 46
    .line 47
    .line 48
    :goto_0
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 49
    .line 50
    if-eqz v1, :cond_0

    .line 51
    .line 52
    .line 53
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 54
    :cond_0
    :goto_1
    return-object v0

    .line 55
    :catchall_1
    move-exception p0

    .line 56
    move-object v0, v1

    .line 57
    .line 58
    :goto_2
    if-eqz v0, :cond_1

    .line 59
    .line 60
    .line 61
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    .line 62
    goto :goto_3

    .line 63
    :catch_5
    move-exception v0

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 67
    :cond_1
    :goto_3
    throw p0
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

.method public static synthetic n(Lcom/moviecine/movieid/ui/mine/EditMineActivity;Ln9/p;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->F(Ln9/p;)V

    return-void
.end method

.method public static synthetic o(Lcom/moviecine/movieid/ui/mine/EditMineActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->D(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic p(Lcom/moviecine/movieid/ui/mine/EditMineActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->C(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic q(Lcom/moviecine/movieid/ui/mine/EditMineActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->E(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic r(Lcom/moviecine/movieid/ui/mine/EditMineActivity;ILjava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->B(ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic s(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic t(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic u(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Landroidx/databinding/ViewDataBinding;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic v(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic w(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic x(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method

.method public static synthetic y(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    return-object p0
    .line 4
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
    .line 24
    .line 25
    .line 26
.end method


# virtual methods
.method public final A()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lya/d;->c()Lya/d;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    new-instance v1, Lcom/moviecine/movieid/ui/mine/EditMineActivity$c;

    .line 7
    .line 8
    .line 9
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity$c;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p0, v1}, Lya/d;->i(Landroid/content/Context;Lya/b;)V

    .line 13
    return-void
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

.method public camera(I)V
    .locals 5

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lz7/e;->c()I

    .line 4
    move-result v0

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lk8/b;->a(I)[Ljava/lang/String;

    .line 8
    move-result-object v0

    .line 9
    array-length v1, v0

    .line 10
    .line 11
    add-int/lit8 v1, v1, 0x1

    .line 12
    .line 13
    new-array v2, v1, [Ljava/lang/String;

    .line 14
    array-length v3, v0

    .line 15
    const/4 v4, 0x0

    .line 16
    .line 17
    .line 18
    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 19
    .line 20
    add-int/lit8 v1, v1, -0x1

    .line 21
    .line 22
    const-string v0, "android.permission.CAMERA"

    .line 23
    .line 24
    aput-object v0, v2, v1

    .line 25
    .line 26
    new-instance v0, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    .line 27
    .line 28
    .line 29
    invoke-direct {v0, p0}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v2}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->request([Ljava/lang/String;)Lsh/k;

    .line 33
    move-result-object v0

    .line 34
    .line 35
    new-instance v1, Lz9/o;

    .line 36
    .line 37
    .line 38
    invoke-direct {v1, p0, p1}, Lz9/o;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 42
    move-result-object p1

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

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

.method public initContentView(Landroid/os/Bundle;)I
    .locals 0

    const p1, 0x7f0d0028

    return p1
.end method

.method public initData()V
    .locals 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initData()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 6
    .line 7
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;

    .line 8
    .line 9
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityEditMineBinding;->b:Lcom/moviecine/movieid/databinding/ActionbarBackBinding;

    .line 10
    .line 11
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActionbarBackBinding;->g:Landroid/widget/TextView;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 15
    move-result-object v1

    .line 16
    .line 17
    .line 18
    const v2, 0x7f060066

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 22
    move-result v1

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 26
    .line 27
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 28
    .line 29
    check-cast v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0}, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->x()V

    .line 33
    return-void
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

.method public initVariableId()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public initViewModel()Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;
    .locals 3

    .line 2
    new-instance v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    move-result-object v1

    invoke-static {}, Ly8/a;->a()Ld9/a;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;-><init>(Landroid/app/Application;Ld9/a;)V

    return-object v0
.end method

.method public bridge synthetic initViewModel()Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->initViewModel()Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    move-result-object v0

    return-object v0
.end method

.method public initViewObservable()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initViewObservable()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 6
    .line 7
    check-cast v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 8
    .line 9
    iget-object v0, v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->o:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 10
    .line 11
    new-instance v1, Lz9/k;

    .line 12
    .line 13
    .line 14
    invoke-direct {v1, p0}, Lz9/k;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 18
    .line 19
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 20
    .line 21
    check-cast v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 22
    .line 23
    iget-object v0, v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->p:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 24
    .line 25
    new-instance v1, Lz9/l;

    .line 26
    .line 27
    .line 28
    invoke-direct {v1, p0}, Lz9/l;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 32
    .line 33
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 34
    .line 35
    check-cast v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;

    .line 36
    .line 37
    iget-object v0, v0, Lcom/moviecine/movieid/model/EDITMINEVIEWMODEL;->q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 38
    .line 39
    new-instance v1, Lz9/m;

    .line 40
    .line 41
    .line 42
    invoke-direct {v1, p0}, Lz9/m;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 46
    .line 47
    .line 48
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 49
    move-result-object v0

    .line 50
    .line 51
    const-class v1, Ln9/p;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, v1}, Ldl/a;->d(Ljava/lang/Class;)Lsh/k;

    .line 55
    move-result-object v0

    .line 56
    .line 57
    new-instance v1, Lz9/n;

    .line 58
    .line 59
    .line 60
    invoke-direct {v1, p0}, Lz9/n;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 64
    move-result-object v0

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 68
    return-void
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

.method public onDestroy()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->onDestroy()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->h:Lwa/a;

    .line 6
    const/4 v1, 0x0

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iput-object v1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->h:Lwa/a;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->i:Lwa/b;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iput-object v1, p0, Lcom/moviecine/movieid/ui/mine/EditMineActivity;->i:Lwa/b;

    .line 17
    :cond_1
    return-void
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
.end method

.method public final z()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lya/d;->c()Lya/d;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    new-instance v1, Lcom/moviecine/movieid/ui/mine/EditMineActivity$d;

    .line 7
    .line 8
    .line 9
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/mine/EditMineActivity$d;-><init>(Lcom/moviecine/movieid/ui/mine/EditMineActivity;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p0, v1}, Lya/d;->h(Landroid/content/Context;Lya/b;)V

    .line 13
    return-void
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
