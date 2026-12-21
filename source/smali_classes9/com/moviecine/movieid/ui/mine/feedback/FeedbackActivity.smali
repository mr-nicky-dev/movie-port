.class public Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;
.super Lcom/moviecine/movieid/app/BaseActivity;
.source "FeedbackActivity.java"

# interfaces
.implements Lha/f0$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/moviecine/movieid/app/BaseActivity<",
        "Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;",
        "Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;",
        ">;",
        "Lha/f0$a;"
    }
.end annotation


# instance fields
.field public h:Ljava/lang/String;

.field public i:I

.field public j:Lwa/a;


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

.method public static synthetic n(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->x(Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic o(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;ILjava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->v(ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic p(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;Ln9/n;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->w(Ln9/n;)V

    return-void
.end method

.method public static synthetic q(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->y(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic r(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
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

.method public static synthetic s(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;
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

.method public static synthetic t(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)Landroidx/databinding/ViewDataBinding;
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

.method private synthetic v(ILjava/lang/Boolean;)V
    .locals 1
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
    const/4 v0, 0x2

    .line 10
    .line 11
    if-ne p1, v0, :cond_1

    .line 12
    .line 13
    const/16 p1, 0x65

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p2, p1}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->z(II)V

    .line 17
    goto :goto_0

    .line 18
    .line 19
    :cond_1
    if-ne p1, p2, :cond_2

    .line 20
    .line 21
    const/16 p1, 0x66

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, v0, p1}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->z(II)V

    .line 25
    :cond_2
    :goto_0
    return-void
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

.method private synthetic w(Ln9/n;)V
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
    check-cast v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->q:Landroidx/databinding/ObservableField;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Ln9/n;->a()Z

    .line 10
    move-result p1

    .line 11
    .line 12
    .line 13
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 14
    move-result-object p1

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 18
    return-void
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method private synthetic x(Ljava/lang/Void;)V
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
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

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
    iput-object p1, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

    .line 19
    .line 20
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 23
    .line 24
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 25
    .line 26
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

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
    iget-object p1, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

    .line 35
    .line 36
    new-instance v0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity$b;

    .line 37
    .line 38
    .line 39
    invoke-direct {v0, p0}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity$b;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)V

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

.method private synthetic y(Ljava/lang/String;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-static {p0, p1}, Lha/a;->a(Landroid/content/Context;Ljava/lang/String;)V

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
    .line 24
    .line 25
    .line 26
.end method


# virtual methods
.method public camera(I)V
    .locals 2

    .line 1
    .line 2
    new-instance v0, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0, p0}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    .line 6
    .line 7
    const-string v1, "android.permission.CAMERA"

    .line 8
    .line 9
    .line 10
    filled-new-array {v1}, [Ljava/lang/String;

    .line 11
    move-result-object v1

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->request([Ljava/lang/String;)Lsh/k;

    .line 15
    move-result-object v0

    .line 16
    .line 17
    new-instance v1, Lba/d;

    .line 18
    .line 19
    .line 20
    invoke-direct {v1, p0, p1}, Lba/d;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 24
    move-result-object p1

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 28
    return-void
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

    const p1, 0x7f0d002b

    return p1
.end method

.method public initData()V
    .locals 5

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initData()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    const-string v1, "content"

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    move-result-object v0

    .line 14
    .line 15
    iput-object v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 19
    move-result-object v0

    .line 20
    .line 21
    const-string v1, "flag"

    .line 22
    const/4 v2, 0x0

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 26
    move-result v0

    .line 27
    .line 28
    iput v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->i:I

    .line 29
    .line 30
    const-string v1, "  "

    .line 31
    const/4 v2, 0x1

    .line 32
    .line 33
    if-ne v0, v2, :cond_0

    .line 34
    .line 35
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 39
    move-result v0

    .line 40
    .line 41
    if-nez v0, :cond_0

    .line 42
    .line 43
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 44
    .line 45
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 46
    .line 47
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 48
    .line 49
    new-instance v2, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 53
    .line 54
    iget-object v3, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 64
    move-result-object v3

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 68
    move-result-object v3

    .line 69
    .line 70
    .line 71
    const v4, 0x7f1202ed

    .line 72
    .line 73
    .line 74
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 75
    move-result-object v3

    .line 76
    .line 77
    .line 78
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    move-result-object v2

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    .line 87
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 88
    move-object v2, v0

    .line 89
    .line 90
    check-cast v2, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 91
    .line 92
    iget-object v2, v2, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 93
    .line 94
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 95
    .line 96
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    .line 100
    move-result v0

    .line 101
    .line 102
    .line 103
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 104
    .line 105
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 106
    .line 107
    check-cast v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 108
    .line 109
    iget-object v0, v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 110
    .line 111
    new-instance v2, Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 115
    .line 116
    iget-object v3, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 126
    move-result-object v1

    .line 127
    .line 128
    .line 129
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 130
    move-result-object v1

    .line 131
    .line 132
    .line 133
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 134
    move-result-object v1

    .line 135
    .line 136
    .line 137
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 141
    move-result-object v1

    .line 142
    .line 143
    .line 144
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 145
    .line 146
    goto/16 :goto_0

    .line 147
    .line 148
    :cond_0
    iget v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->i:I

    .line 149
    const/4 v2, 0x3

    .line 150
    .line 151
    if-ne v0, v2, :cond_1

    .line 152
    .line 153
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 154
    .line 155
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 156
    .line 157
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 158
    .line 159
    .line 160
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 161
    move-result-object v1

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 165
    move-result-object v1

    .line 166
    .line 167
    .line 168
    const v2, 0x7f120266

    .line 169
    .line 170
    .line 171
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 172
    move-result-object v1

    .line 173
    .line 174
    .line 175
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 176
    goto :goto_0

    .line 177
    .line 178
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 182
    move-result v0

    .line 183
    .line 184
    if-nez v0, :cond_2

    .line 185
    .line 186
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 187
    .line 188
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 189
    .line 190
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 191
    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 196
    .line 197
    iget-object v3, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 207
    move-result-object v3

    .line 208
    .line 209
    .line 210
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 211
    move-result-object v3

    .line 212
    .line 213
    .line 214
    const v4, 0x7f1202ee

    .line 215
    .line 216
    .line 217
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 218
    move-result-object v3

    .line 219
    .line 220
    .line 221
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 225
    move-result-object v2

    .line 226
    .line 227
    .line 228
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 229
    .line 230
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 231
    move-object v2, v0

    .line 232
    .line 233
    check-cast v2, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 234
    .line 235
    iget-object v2, v2, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 236
    .line 237
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 238
    .line 239
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    .line 243
    move-result v0

    .line 244
    .line 245
    .line 246
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 247
    .line 248
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 249
    .line 250
    check-cast v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 251
    .line 252
    iget-object v0, v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 253
    .line 254
    new-instance v2, Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 258
    .line 259
    iget-object v3, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->h:Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 269
    move-result-object v1

    .line 270
    .line 271
    .line 272
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 273
    move-result-object v1

    .line 274
    .line 275
    .line 276
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 277
    move-result-object v1

    .line 278
    .line 279
    .line 280
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 284
    move-result-object v1

    .line 285
    .line 286
    .line 287
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 288
    .line 289
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 290
    .line 291
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 292
    .line 293
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 294
    .line 295
    .line 296
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 297
    .line 298
    new-instance v0, Lha/f0;

    .line 299
    .line 300
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 301
    .line 302
    check-cast v1, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 303
    .line 304
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->h:Landroid/widget/ScrollView;

    .line 305
    .line 306
    .line 307
    invoke-direct {v0, v1}, Lha/f0;-><init>(Landroid/view/View;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {v0, p0}, Lha/f0;->a(Lha/f0$a;)V

    .line 311
    .line 312
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 313
    .line 314
    check-cast v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 315
    .line 316
    iget v1, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->i:I

    .line 317
    .line 318
    .line 319
    invoke-virtual {v0, v1}, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->getType(I)V

    .line 320
    .line 321
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 322
    .line 323
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 324
    .line 325
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->c:Landroid/widget/EditText;

    .line 326
    .line 327
    new-instance v1, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity$a;

    .line 328
    .line 329
    .line 330
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity$a;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 334
    return-void
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
.end method

.method public initVariableId()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public initViewModel()Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;
    .locals 3

    .line 2
    new-instance v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    move-result-object v1

    invoke-static {}, Ly8/a;->a()Ld9/a;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;-><init>(Landroid/app/Application;Ld9/a;)V

    return-object v0
.end method

.method public bridge synthetic initViewModel()Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->initViewModel()Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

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
    .line 6
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    const-class v1, Ln9/n;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ldl/a;->e(Ljava/lang/Class;)Lsh/k;

    .line 13
    move-result-object v0

    .line 14
    .line 15
    new-instance v1, Lba/a;

    .line 16
    .line 17
    .line 18
    invoke-direct {v1, p0}, Lba/a;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lsh/k;->subscribe(Lyh/g;)Lwh/b;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->k(Lwh/b;)V

    .line 26
    .line 27
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 28
    .line 29
    check-cast v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 30
    .line 31
    iget-object v0, v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->r:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 32
    .line 33
    new-instance v1, Lba/b;

    .line 34
    .line 35
    .line 36
    invoke-direct {v1, p0}, Lba/b;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 40
    .line 41
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 42
    .line 43
    check-cast v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 44
    .line 45
    iget-object v0, v0, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->u:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 46
    .line 47
    new-instance v1, Lba/c;

    .line 48
    .line 49
    .line 50
    invoke-direct {v1, p0}, Lba/c;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 54
    return-void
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

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x1a
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 4
    const/4 v0, -0x1

    .line 5
    .line 6
    if-eq p2, v0, :cond_0

    .line 7
    return-void

    .line 8
    .line 9
    :cond_0
    const/16 p2, 0x65

    .line 10
    .line 11
    const-string v0, "result"

    .line 12
    .line 13
    if-ne p1, p2, :cond_1

    .line 14
    .line 15
    if-eqz p3, :cond_1

    .line 16
    .line 17
    .line 18
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 19
    move-result-object p1

    .line 20
    .line 21
    .line 22
    invoke-static {p1}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 23
    move-result p2

    .line 24
    .line 25
    if-nez p2, :cond_3

    .line 26
    .line 27
    new-instance p2, Ljava/io/File;

    .line 28
    .line 29
    .line 30
    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    iget-object p3, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 33
    .line 34
    check-cast p3, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 35
    .line 36
    iget-object p3, p3, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->e:Landroid/widget/ImageView;

    .line 37
    .line 38
    .line 39
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    .line 43
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 44
    .line 45
    iget-object p3, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 46
    .line 47
    check-cast p3, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 48
    .line 49
    iget-object p3, p3, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->s:Landroidx/databinding/ObservableField;

    .line 50
    .line 51
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p3, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 55
    .line 56
    iget-object p3, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 57
    .line 58
    check-cast p3, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p3, p2}, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->z(Ljava/io/File;)V

    .line 62
    .line 63
    .line 64
    const-string/jumbo p2, "wht\u83b7\u53d6\u8fd4\u56de\u7684\u56fe\u7247\u8def\u5f84--1"

    .line 65
    .line 66
    .line 67
    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    goto :goto_1

    .line 69
    .line 70
    :cond_1
    const/16 p2, 0x66

    .line 71
    .line 72
    if-ne p1, p2, :cond_3

    .line 73
    .line 74
    if-eqz p3, :cond_3

    .line 75
    .line 76
    .line 77
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 78
    move-result-object p1

    .line 79
    .line 80
    .line 81
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 82
    move-result-object p1

    .line 83
    .line 84
    .line 85
    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 86
    move-result p2

    .line 87
    .line 88
    if-eqz p2, :cond_3

    .line 89
    .line 90
    .line 91
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 92
    move-result-object p2

    .line 93
    .line 94
    check-cast p2, Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    const-string/jumbo p3, "wht\u83b7\u53d6\u8fd4\u56de\u7684\u56fe\u7247\u8def\u5f84--2"

    .line 98
    .line 99
    .line 100
    invoke-static {p3, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    invoke-static {p2}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 104
    move-result p3

    .line 105
    .line 106
    if-nez p3, :cond_2

    .line 107
    .line 108
    new-instance p3, Ljava/io/File;

    .line 109
    .line 110
    .line 111
    invoke-direct {p3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    iget-object p2, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 114
    .line 115
    check-cast p2, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;

    .line 116
    .line 117
    iget-object p2, p2, Lcom/moviecine/movieid/databinding/ActivityFeedbackBinding;->e:Landroid/widget/ImageView;

    .line 118
    .line 119
    .line 120
    invoke-static {p3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    .line 121
    move-result-object v0

    .line 122
    .line 123
    .line 124
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 125
    .line 126
    iget-object p2, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 127
    .line 128
    check-cast p2, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 129
    .line 130
    iget-object p2, p2, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->s:Landroidx/databinding/ObservableField;

    .line 131
    .line 132
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 133
    .line 134
    .line 135
    invoke-virtual {p2, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 136
    .line 137
    iget-object p2, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 138
    .line 139
    check-cast p2, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;

    .line 140
    .line 141
    .line 142
    invoke-virtual {p2, p3}, Lcom/moviecine/movieid/model/FEEDBACKVIEWMODEL;->z(Ljava/io/File;)V

    .line 143
    goto :goto_0

    .line 144
    :cond_3
    :goto_1
    return-void
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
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
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/moviecine/movieid/app/BaseActivity;->onDestroy()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 11
    move-result v0

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 19
    :cond_0
    const/4 v0, 0x0

    .line 20
    .line 21
    iput-object v0, p0, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->j:Lwa/a;

    .line 22
    :cond_1
    return-void
    .line 23
.end method

.method public onSoftKeyboardClosed()V
    .locals 0

    return-void
.end method

.method public onSoftKeyboardOpened(I)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;->u()V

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
    .line 24
    .line 25
    .line 26
.end method

.method public final u()V
    .locals 4

    .line 1
    .line 2
    new-instance v0, Landroid/os/Handler;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 6
    .line 7
    new-instance v1, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity$c;

    .line 8
    .line 9
    .line 10
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity$c;-><init>(Lcom/moviecine/movieid/ui/mine/feedback/FeedbackActivity;)V

    .line 11
    .line 12
    const-wide/16 v2, 0x64

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 16
    return-void
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
.end method

.method public final z(II)V
    .locals 0

    return-void
.end method
