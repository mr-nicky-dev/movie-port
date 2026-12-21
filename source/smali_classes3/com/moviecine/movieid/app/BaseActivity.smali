.class public abstract Lcom/moviecine/movieid/app/BaseActivity;
.super Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Landroidx/databinding/ViewDataBinding;",
        "VM:",
        "Lme/goldze/mvvmhabit/base/BaseViewModel;",
        ">",
        "Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;"
    }
.end annotation


# instance fields
.field public c:Landroidx/databinding/ViewDataBinding;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field public d:Lme/goldze/mvvmhabit/base/BaseViewModel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TVM;"
        }
    .end annotation
.end field

.field public e:I

.field public f:Lme/goldze/mvvmhabit/widget/CustomProgressDialog;

.field public g:Lwh/a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;-><init>()V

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

.method public static safedk_ComponentActivity_startActivityForResult_400537aeb948a6492f65a13e4d0b0824(Landroidx/activity/ComponentActivity;Landroid/content/Intent;I)V
    .locals 1
    .param p0, "p0"    # Landroidx/activity/ComponentActivity;
    .param p1, "p1"    # Landroid/content/Intent;
    .param p2, "p2"    # I

    const-string v0, "SafeDK-Special|SafeDK: Call> Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p0, "p0"    # Landroid/content/Context;
    .param p1, "p1"    # Landroid/content/Intent;

    const-string v0, "SafeDK-Special|SafeDK: Call> Landroid/content/Context;->startActivity(Landroid/content/Intent;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public createViewModel(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/lifecycle/ViewModel;",
            ">(",
            "Landroidx/fragment/app/FragmentActivity;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {p1}, Landroidx/lifecycle/ViewModelProviders;->of(Landroidx/fragment/app/FragmentActivity;)Landroidx/lifecycle/ViewModelProvider;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1, p2}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    .line 8
    move-result-object p1

    .line 9
    return-object p1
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

.method public dismissDialog()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->f:Lme/goldze/mvvmhabit/widget/CustomProgressDialog;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->f:Lme/goldze/mvvmhabit/widget/CustomProgressDialog;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 16
    :cond_0
    return-void
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
.end method

.method public abstract initContentView(Landroid/os/Bundle;)I
.end method

.method public initData()V
    .locals 0

    return-void
.end method

.method public initParam()V
    .locals 0

    return-void
.end method

.method public abstract initVariableId()I
.end method

.method public initViewModel()Lme/goldze/mvvmhabit/base/BaseViewModel;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVM;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public initViewObservable()V
    .locals 0

    return-void
.end method

.method public k(Lwh/b;)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->g:Lwh/a;

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Lwh/a;

    .line 7
    .line 8
    .line 9
    invoke-direct {v0}, Lwh/a;-><init>()V

    .line 10
    .line 11
    iput-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->g:Lwh/a;

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->g:Lwh/a;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p1}, Lwh/a;->a(Lwh/b;)Z

    .line 17
    return-void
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

.method public final l(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->initContentView(Landroid/os/Bundle;)I

    .line 4
    move-result p1

    .line 5
    .line 6
    .line 7
    invoke-static {p0, p1}, Landroidx/databinding/DataBindingUtil;->setContentView(Landroid/app/Activity;I)Landroidx/databinding/ViewDataBinding;

    .line 8
    move-result-object p1

    .line 9
    .line 10
    iput-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initVariableId()I

    .line 14
    move-result p1

    .line 15
    .line 16
    iput p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->e:I

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initViewModel()Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 20
    move-result-object p1

    .line 21
    .line 22
    iput-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 23
    .line 24
    if-nez p1, :cond_1

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    move-result-object p1

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    .line 32
    move-result-object p1

    .line 33
    .line 34
    instance-of v0, p1, Ljava/lang/reflect/ParameterizedType;

    .line 35
    .line 36
    if-eqz v0, :cond_0

    .line 37
    .line 38
    check-cast p1, Ljava/lang/reflect/ParameterizedType;

    .line 39
    .line 40
    .line 41
    invoke-interface {p1}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    .line 42
    move-result-object p1

    .line 43
    const/4 v0, 0x1

    .line 44
    .line 45
    aget-object p1, p1, v0

    .line 46
    .line 47
    check-cast p1, Ljava/lang/Class;

    .line 48
    goto :goto_0

    .line 49
    .line 50
    :cond_0
    const-class p1, Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 51
    .line 52
    .line 53
    :goto_0
    invoke-virtual {p0, p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->createViewModel(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    .line 54
    move-result-object p1

    .line 55
    .line 56
    check-cast p1, Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 57
    .line 58
    iput-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 59
    .line 60
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 61
    .line 62
    iget v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->e:I

    .line 63
    .line 64
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1, v0, v1}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    .line 71
    move-result-object p1

    .line 72
    .line 73
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 77
    .line 78
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, p0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->f(Lcom/trello/rxlifecycle2/LifecycleProvider;)V

    .line 82
    return-void
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
.end method

.method public m()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->e()Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;->k()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    new-instance v1, Lcom/moviecine/movieid/app/BaseActivity$a;

    .line 13
    .line 14
    .line 15
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/app/BaseActivity$a;-><init>(Lcom/moviecine/movieid/app/BaseActivity;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 19
    .line 20
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->e()Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;

    .line 24
    move-result-object v0

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;->h()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    new-instance v1, Lcom/moviecine/movieid/app/BaseActivity$b;

    .line 31
    .line 32
    .line 33
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/app/BaseActivity$b;-><init>(Lcom/moviecine/movieid/app/BaseActivity;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 37
    .line 38
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->e()Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;

    .line 42
    move-result-object v0

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;->l()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 46
    move-result-object v0

    .line 47
    .line 48
    new-instance v1, Lcom/moviecine/movieid/app/BaseActivity$c;

    .line 49
    .line 50
    .line 51
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/app/BaseActivity$c;-><init>(Lcom/moviecine/movieid/app/BaseActivity;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 55
    .line 56
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->e()Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;

    .line 60
    move-result-object v0

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;->m()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 64
    move-result-object v0

    .line 65
    .line 66
    new-instance v1, Lcom/moviecine/movieid/app/BaseActivity$d;

    .line 67
    .line 68
    .line 69
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/app/BaseActivity$d;-><init>(Lcom/moviecine/movieid/app/BaseActivity;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 73
    .line 74
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->e()Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;

    .line 78
    move-result-object v0

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;->i()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 82
    move-result-object v0

    .line 83
    .line 84
    new-instance v1, Lcom/moviecine/movieid/app/BaseActivity$e;

    .line 85
    .line 86
    .line 87
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/app/BaseActivity$e;-><init>(Lcom/moviecine/movieid/app/BaseActivity;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 91
    .line 92
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->e()Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;

    .line 96
    move-result-object v0

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel$UIChangeLiveData;->j()Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 100
    move-result-object v0

    .line 101
    .line 102
    new-instance v1, Lcom/moviecine/movieid/app/BaseActivity$f;

    .line 103
    .line 104
    .line 105
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/app/BaseActivity$f;-><init>(Lcom/moviecine/movieid/app/BaseActivity;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0, p0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 109
    return-void
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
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
.end method

.method public moveTaskToBack(Z)Z
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    .line 3
    .line 4
    invoke-super {p0, p1}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    .line 5
    move-result p1

    .line 6
    return p1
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

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    .line 2
    if-eqz p1, :cond_0

    .line 3
    const/4 p1, 0x0

    .line 4
    .line 5
    .line 6
    :cond_0
    invoke-super {p0, p1}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 7
    .line 8
    new-instance v0, Lwh/a;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0}, Lwh/a;-><init>()V

    .line 12
    .line 13
    iput-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->g:Lwh/a;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lcl/b;->b()Lcl/b;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Lcl/b;->a()I

    .line 21
    move-result v0

    .line 22
    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    new-instance p1, Landroid/content/Intent;

    .line 26
    .line 27
    const-class v0, Lcom/moviecine/movieid/ui/login/splash/SplashActivity;

    .line 28
    .line 29
    .line 30
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 31
    .line 32
    .line 33
    const v0, 0x8000

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 37
    .line 38
    .line 39
    invoke-static {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    .line 40
    .line 41
    const/high16 p1, 0x10a0000

    .line 42
    .line 43
    .line 44
    const v0, 0x10a0001

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 51
    return-void

    .line 52
    .line 53
    .line 54
    :cond_1
    invoke-virtual {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initParam()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->l(Landroid/os/Bundle;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0}, Lcom/moviecine/movieid/app/BaseActivity;->m()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initData()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0}, Lcom/moviecine/movieid/app/BaseActivity;->initViewObservable()V

    .line 67
    .line 68
    iget-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/base/BaseViewModel;->h()V

    .line 72
    return-void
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

.method public onDestroy()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onDestroy()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcl/d;->c()Lcl/d;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Lcl/d;->d(Ljava/lang/Object;)V

    .line 13
    .line 14
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->i()V

    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 22
    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->unbind()V

    .line 27
    .line 28
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->g:Lwh/a;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Lwh/a;->dispose()V

    .line 32
    return-void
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
    .line 88
    .line 89
.end method

.method public refreshLayout()V
    .locals 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->d:Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iget-object v1, p0, Lcom/moviecine/movieid/app/BaseActivity;->c:Landroidx/databinding/ViewDataBinding;

    .line 7
    .line 8
    iget v2, p0, Lcom/moviecine/movieid/app/BaseActivity;->e:I

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    .line 12
    :cond_0
    return-void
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

.method public setstatusBarMargin(Landroid/view/View;)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-static {p0}, Lql/e;->a(Landroid/content/Context;)I

    .line 12
    move-result v1

    .line 13
    .line 14
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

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

.method public showDialog(Ljava/lang/String;)V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/app/BaseActivity;->f:Lme/goldze/mvvmhabit/widget/CustomProgressDialog;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x1

    .line 10
    const/4 v1, 0x0

    .line 11
    .line 12
    .line 13
    invoke-static {p0, p1, v0, v1}, Lme/goldze/mvvmhabit/widget/CustomProgressDialog;->getInstance(Landroid/content/Context;Ljava/lang/CharSequence;ZLandroid/content/DialogInterface$OnCancelListener;)Lme/goldze/mvvmhabit/widget/CustomProgressDialog;

    .line 14
    move-result-object p1

    .line 15
    .line 16
    iput-object p1, p0, Lcom/moviecine/movieid/app/BaseActivity;->f:Lme/goldze/mvvmhabit/widget/CustomProgressDialog;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 20
    :goto_0
    return-void
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
.end method

.method public startActivity(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    const/high16 p1, 0x10a0000

    const v0, 0x10a0001

    .line 2
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p2, :cond_0

    .line 4
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 5
    :cond_0
    invoke-static {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    const/high16 p1, 0x10a0000

    const p2, 0x10a0001

    .line 6
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public startActivityForResult(Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p2, :cond_0

    .line 2
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    :cond_0
    const/4 p1, 0x1

    .line 3
    invoke-static {p0, v0, p1}, Lcom/moviecine/movieid/app/BaseActivity;->safedk_ComponentActivity_startActivityForResult_400537aeb948a6492f65a13e4d0b0824(Landroidx/activity/ComponentActivity;Landroid/content/Intent;I)V

    const/high16 p1, 0x10a0000

    const p2, 0x10a0001

    .line 4
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public startActivityForResult(Ljava/lang/Class;Landroid/os/Bundle;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/os/Bundle;",
            "I)V"
        }
    .end annotation

    .line 5
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p2, :cond_0

    .line 6
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 7
    :cond_0
    invoke-static {p0, v0, p3}, Lcom/moviecine/movieid/app/BaseActivity;->safedk_ComponentActivity_startActivityForResult_400537aeb948a6492f65a13e4d0b0824(Landroidx/activity/ComponentActivity;Landroid/content/Intent;I)V

    const/high16 p1, 0x10a0000

    const p2, 0x10a0001

    .line 8
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public startContainerActivity(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0}, Lcom/moviecine/movieid/app/BaseActivity;->startContainerActivity(Ljava/lang/String;Landroid/os/Bundle;)V

    const/high16 p1, 0x10a0000

    const v0, 0x10a0001

    .line 2
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public startContainerActivity(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    .line 3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lme/goldze/mvvmhabit/base/ContainerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "fragment"

    .line 4
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_0

    const-string p1, "bundle"

    .line 5
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 6
    :cond_0
    invoke-static {p0, v0}, Lcom/moviecine/movieid/app/BaseActivity;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    const/high16 p1, 0x10a0000

    const p2, 0x10a0001

    .line 7
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method
