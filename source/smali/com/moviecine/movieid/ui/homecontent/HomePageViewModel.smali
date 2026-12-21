.class public Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;
.super Lme/goldze/mvvmhabit/base/BaseViewModel;
.source "HomePageViewModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/goldze/mvvmhabit/base/BaseViewModel<",
        "Ld9/a;",
        ">;"
    }
.end annotation


# instance fields
.field public f:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public g:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public h:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public i:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/HomeTitleEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field public j:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/HotNewSearchEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field public k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/HomeTitleEntry;",
            ">;"
        }
    .end annotation
.end field

.field public m:Lel/b;

.field public n:Lel/b;

.field public o:Lel/b;

.field public p:Lel/b;

.field public q:Lel/b;


# direct methods
.method public constructor <init>(Landroid/app/Application;Ld9/a;)V
    .locals 0
    .param p1    # Landroid/app/Application;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lme/goldze/mvvmhabit/base/BaseViewModel;-><init>(Landroid/app/Application;Lil/a;)V

    .line 4
    .line 5
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 6
    .line 7
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 8
    .line 9
    .line 10
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 11
    .line 12
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 13
    .line 14
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 15
    .line 16
    .line 17
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 18
    .line 19
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 20
    .line 21
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 22
    .line 23
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 24
    .line 25
    .line 26
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 27
    .line 28
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->h:Landroidx/databinding/ObservableField;

    .line 29
    .line 30
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 31
    .line 32
    .line 33
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 34
    .line 35
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->i:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 36
    .line 37
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 38
    .line 39
    .line 40
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 41
    .line 42
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->j:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 43
    .line 44
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 45
    .line 46
    .line 47
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 48
    .line 49
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 50
    .line 51
    new-instance p1, Ljava/util/ArrayList;

    .line 52
    .line 53
    .line 54
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->l:Ljava/util/List;

    .line 57
    .line 58
    new-instance p1, Lel/b;

    .line 59
    .line 60
    new-instance p2, Lr9/u;

    .line 61
    .line 62
    .line 63
    invoke-direct {p2, p0}, Lr9/u;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 64
    .line 65
    .line 66
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 67
    .line 68
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->m:Lel/b;

    .line 69
    .line 70
    new-instance p1, Lel/b;

    .line 71
    .line 72
    new-instance p2, Lr9/v;

    .line 73
    .line 74
    .line 75
    invoke-direct {p2, p0}, Lr9/v;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 76
    .line 77
    .line 78
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 79
    .line 80
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->n:Lel/b;

    .line 81
    .line 82
    new-instance p1, Lel/b;

    .line 83
    .line 84
    new-instance p2, Lr9/w;

    .line 85
    .line 86
    .line 87
    invoke-direct {p2, p0}, Lr9/w;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 88
    .line 89
    .line 90
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 91
    .line 92
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->o:Lel/b;

    .line 93
    .line 94
    new-instance p1, Lel/b;

    .line 95
    .line 96
    new-instance p2, Lr9/x;

    .line 97
    .line 98
    .line 99
    invoke-direct {p2, p0}, Lr9/x;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 100
    .line 101
    .line 102
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 103
    .line 104
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->p:Lel/b;

    .line 105
    .line 106
    new-instance p1, Lel/b;

    .line 107
    .line 108
    new-instance p2, Lr9/y;

    .line 109
    .line 110
    .line 111
    invoke-direct {p2, p0}, Lr9/y;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 112
    .line 113
    .line 114
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 115
    .line 116
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->q:Lel/b;

    .line 117
    return-void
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
.end method

.method private synthetic A()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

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
.end method

.method private synthetic B()V
    .locals 1

    .line 1
    .line 2
    const-class v0, Lcom/moviecine/movieid/ui/mine/DownloadActivity;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->startActivity(Ljava/lang/Class;)V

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
.end method

.method private synthetic C()V
    .locals 1

    .line 1
    .line 2
    const-class v0, Lcom/moviecine/movieid/ui/mine/HistoryActivity;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->startActivity(Ljava/lang/Class;)V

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
.end method

.method private synthetic D()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/lifecycle/AndroidViewModel;->getApplication()Landroid/app/Application;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lil/b;->a(Landroid/content/Context;)Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    .line 21
    const v1, 0x7f12034a

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 25
    move-result-object v0

    .line 26
    .line 27
    .line 28
    invoke-static {v0}, Lql/p;->b(Ljava/lang/CharSequence;)V

    .line 29
    return-void

    .line 30
    .line 31
    .line 32
    :cond_0
    invoke-static {}, Lha/e;->q()Z

    .line 33
    move-result v0

    .line 34
    .line 35
    if-nez v0, :cond_3

    .line 36
    .line 37
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 38
    .line 39
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 43
    .line 44
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 45
    .line 46
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {}, Lha/l0;->O()Ljava/lang/String;

    .line 53
    move-result-object v0

    .line 54
    .line 55
    .line 56
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 57
    move-result v0

    .line 58
    .line 59
    if-eqz v0, :cond_1

    .line 60
    .line 61
    const-string v0, ""

    .line 62
    .line 63
    .line 64
    invoke-static {v0}, Lha/c;->f(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    :cond_1
    invoke-static {}, Lha/l0;->G()Ljava/lang/String;

    .line 68
    move-result-object v0

    .line 69
    .line 70
    .line 71
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 72
    move-result v0

    .line 73
    .line 74
    if-eqz v0, :cond_2

    .line 75
    const/4 v0, 0x1

    .line 76
    .line 77
    .line 78
    invoke-static {v0}, Lha/c;->h(Z)V

    .line 79
    .line 80
    .line 81
    :cond_2
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->F()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->G()V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->H()V

    .line 88
    :cond_3
    return-void
    .line 89
.end method

.method public static synthetic l(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->C()V

    return-void
.end method

.method public static synthetic m(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->w(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic n(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->B()V

    return-void
.end method

.method public static synthetic o(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->y(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic p(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->x(Lme/goldze/mvvmhabit/http/BaseResponse;)V

    return-void
.end method

.method public static synthetic q(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->v(Lme/goldze/mvvmhabit/http/BaseResponse;)V

    return-void
.end method

.method public static synthetic r(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->D()V

    return-void
.end method

.method public static synthetic s(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->A()V

    return-void
.end method

.method public static synthetic t(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->z()V

    return-void
.end method

.method public static synthetic u(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;Lwh/b;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lme/goldze/mvvmhabit/base/BaseViewModel;->b(Lwh/b;)V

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

.method private synthetic v(Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->isOk()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    check-cast v0, Ljava/util/List;

    .line 19
    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 22
    move-result v0

    .line 23
    .line 24
    if-lez v0, :cond_0

    .line 25
    .line 26
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 27
    .line 28
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 32
    .line 33
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->h:Landroidx/databinding/ObservableField;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 37
    .line 38
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 42
    .line 43
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->i:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 47
    move-result-object v1

    .line 48
    .line 49
    check-cast v1, Ljava/util/List;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 56
    move-result-object p1

    .line 57
    .line 58
    check-cast p1, Ljava/util/List;

    .line 59
    .line 60
    const-string v0, "CACHE_HOME_TITLE_LIST"

    .line 61
    .line 62
    .line 63
    invoke-static {v0, p1}, Lha/g;->f(Ljava/lang/String;Ljava/util/List;)V

    .line 64
    goto :goto_0

    .line 65
    .line 66
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 67
    .line 68
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 72
    .line 73
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->h:Landroidx/databinding/ObservableField;

    .line 74
    .line 75
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 76
    .line 77
    .line 78
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 79
    .line 80
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 84
    :goto_0
    return-void
    .line 85
    .line 86
    .line 87
.end method

.method private synthetic w(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->l:Ljava/util/List;

    .line 3
    .line 4
    .line 5
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 6
    move-result p1

    .line 7
    .line 8
    if-nez p1, :cond_0

    .line 9
    .line 10
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 11
    .line 12
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 16
    .line 17
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->h:Landroidx/databinding/ObservableField;

    .line 18
    .line 19
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 23
    .line 24
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 28
    goto :goto_0

    .line 29
    .line 30
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 31
    .line 32
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 36
    .line 37
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->h:Landroidx/databinding/ObservableField;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 41
    .line 42
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 46
    .line 47
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->i:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 48
    .line 49
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->l:Ljava/util/List;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 53
    :goto_0
    return-void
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

.method private synthetic x(Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->isOk()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    check-cast v0, Ljava/util/List;

    .line 13
    .line 14
    const-string v1, "CACHE_HOT_SEARCH"

    .line 15
    .line 16
    .line 17
    invoke-static {v1, v0}, Lha/g;->f(Ljava/lang/String;Ljava/util/List;)V

    .line 18
    .line 19
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->j:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 23
    move-result-object p1

    .line 24
    .line 25
    check-cast p1, Ljava/util/List;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 29
    :cond_0
    return-void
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

.method public static synthetic y(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method private synthetic z()V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/e;->q()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    const-class v0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->startActivity(Ljava/lang/Class;)V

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


# virtual methods
.method public E()V
    .locals 2

    .line 1
    .line 2
    const-class v0, Lcom/moviecine/movieid/netbean/HomeTitleEntry;

    .line 3
    .line 4
    const-string v1, "CACHE_HOME_TITLE_LIST"

    .line 5
    .line 6
    .line 7
    invoke-static {v1, v0}, Lha/g;->d(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    iput-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->l:Ljava/util/List;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 16
    move-result v0

    .line 17
    .line 18
    if-lez v0, :cond_0

    .line 19
    .line 20
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->h:Landroidx/databinding/ObservableField;

    .line 21
    .line 22
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 26
    .line 27
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->g:Landroidx/databinding/ObservableField;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 31
    .line 32
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->i:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 33
    .line 34
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->l:Ljava/util/List;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 38
    goto :goto_0

    .line 39
    .line 40
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->f:Landroidx/databinding/ObservableField;

    .line 41
    .line 42
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->F()V

    .line 49
    :goto_0
    return-void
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

.method public F()V
    .locals 3

    .line 1
    .line 2
    new-instance v0, Ljava/util/HashMap;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lha/e;->j()I

    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x5

    .line 11
    .line 12
    if-ne v1, v2, :cond_0

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lha/e;->l()Ljava/lang/String;

    .line 16
    move-result-object v1

    .line 17
    .line 18
    const-string v2, "cgl"

    .line 19
    .line 20
    .line 21
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    :cond_0
    iget-object v1, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 24
    .line 25
    check-cast v1, Ld9/a;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, v0}, Ld9/a;->c(Ljava/util/Map;)Lsh/t;

    .line 29
    move-result-object v0

    .line 30
    .line 31
    new-instance v1, Lha/c0;

    .line 32
    .line 33
    .line 34
    invoke-direct {v1}, Lha/c0;-><init>()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Lsh/t;->k(Lyh/o;)Lsh/t;

    .line 38
    move-result-object v0

    .line 39
    .line 40
    new-instance v1, Lm9/b;

    .line 41
    .line 42
    .line 43
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 47
    move-result-object v0

    .line 48
    .line 49
    new-instance v1, Lm9/d;

    .line 50
    .line 51
    .line 52
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 56
    move-result-object v0

    .line 57
    .line 58
    new-instance v1, Lr9/b0;

    .line 59
    .line 60
    .line 61
    invoke-direct {v1, p0}, Lr9/b0;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 62
    .line 63
    new-instance v2, Lr9/c0;

    .line 64
    .line 65
    .line 66
    invoke-direct {v2, p0}, Lr9/c0;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0, v1, v2}, Lsh/t;->l(Lyh/g;Lyh/g;)Lwh/b;

    .line 70
    return-void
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

.method public G()V
    .locals 3

    .line 1
    .line 2
    iget-object v0, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 3
    .line 4
    check-cast v0, Ld9/a;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Ld9/a;->E()Lsh/t;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    new-instance v1, Lm9/b;

    .line 11
    .line 12
    .line 13
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    new-instance v1, Lm9/d;

    .line 20
    .line 21
    .line 22
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    new-instance v1, Lr9/z;

    .line 29
    .line 30
    .line 31
    invoke-direct {v1, p0}, Lr9/z;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 32
    .line 33
    new-instance v2, Lr9/a0;

    .line 34
    .line 35
    .line 36
    invoke-direct {v2}, Lr9/a0;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1, v2}, Lsh/t;->l(Lyh/g;Lyh/g;)Lwh/b;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->b(Lwh/b;)V

    .line 44
    return-void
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

.method public H()V
    .locals 2

    .line 1
    .line 2
    new-instance v0, Ljava/util/HashMap;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 6
    .line 7
    iget-object v1, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 8
    .line 9
    check-cast v1, Ld9/a;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v1, v0}, Ld9/a;->b(Ljava/util/Map;)Lsh/t;

    .line 13
    move-result-object v0

    .line 14
    .line 15
    new-instance v1, Lm9/b;

    .line 16
    .line 17
    .line 18
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    new-instance v1, Lm9/d;

    .line 25
    .line 26
    .line 27
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel$a;

    .line 34
    .line 35
    .line 36
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lsh/t;->c(Lsh/u;)V

    .line 40
    return-void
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
