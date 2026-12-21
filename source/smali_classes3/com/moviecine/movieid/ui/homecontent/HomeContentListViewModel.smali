.class public Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;
.super Lme/goldze/mvvmhabit/base/BaseViewModel;
.source "HomeContentListViewModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/goldze/mvvmhabit/base/BaseViewModel<",
        "Ld9/a;",
        ">;"
    }
.end annotation


# instance fields
.field public f:I

.field public g:I

.field public h:I

.field public i:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public j:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/RecommandVideosEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field public l:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public m:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public n:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public o:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Lcom/moviecine/movieid/netbean/RecommandVideosEntity;",
            ">;"
        }
    .end annotation
.end field

.field public p:Landroidx/databinding/ObservableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableList<",
            "Lr9/e0;",
            ">;"
        }
    .end annotation
.end field

.field public q:Lrl/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrl/c<",
            "Lr9/e0;",
            ">;"
        }
    .end annotation
.end field

.field public r:Lel/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lel/b<",
            "Lr9/e0;",
            ">;"
        }
    .end annotation
.end field

.field public s:Lel/b;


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
    const/4 p1, 0x0

    .line 5
    .line 6
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->f:I

    .line 7
    const/4 p1, 0x1

    .line 8
    .line 9
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->g:I

    .line 10
    .line 11
    const/16 p1, 0x14

    .line 12
    .line 13
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->h:I

    .line 14
    .line 15
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 16
    .line 17
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 21
    .line 22
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->i:Landroidx/databinding/ObservableField;

    .line 23
    .line 24
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 25
    .line 26
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 27
    .line 28
    .line 29
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 30
    .line 31
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->j:Landroidx/databinding/ObservableField;

    .line 32
    .line 33
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 34
    .line 35
    .line 36
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 37
    .line 38
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 39
    .line 40
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 41
    .line 42
    .line 43
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 44
    .line 45
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->l:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 46
    .line 47
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 48
    .line 49
    .line 50
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 51
    .line 52
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->m:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 53
    .line 54
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 55
    .line 56
    .line 57
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 58
    .line 59
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->n:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 60
    .line 61
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 62
    .line 63
    .line 64
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 65
    .line 66
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->o:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 67
    .line 68
    new-instance p1, Landroidx/databinding/ObservableArrayList;

    .line 69
    .line 70
    .line 71
    invoke-direct {p1}, Landroidx/databinding/ObservableArrayList;-><init>()V

    .line 72
    .line 73
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->p:Landroidx/databinding/ObservableList;

    .line 74
    .line 75
    new-instance p1, Lr9/h;

    .line 76
    .line 77
    .line 78
    invoke-direct {p1}, Lr9/h;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-static {p1}, Lrl/c;->d(Lrl/d;)Lrl/c;

    .line 82
    move-result-object p1

    .line 83
    .line 84
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->q:Lrl/c;

    .line 85
    .line 86
    new-instance p1, Lel/b;

    .line 87
    .line 88
    new-instance p2, Lr9/i;

    .line 89
    .line 90
    .line 91
    invoke-direct {p2, p0}, Lr9/i;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;)V

    .line 92
    .line 93
    .line 94
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/c;)V

    .line 95
    .line 96
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->r:Lel/b;

    .line 97
    .line 98
    new-instance p1, Lel/b;

    .line 99
    .line 100
    new-instance p2, Lr9/j;

    .line 101
    .line 102
    .line 103
    invoke-direct {p2, p0}, Lr9/j;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;)V

    .line 104
    .line 105
    .line 106
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 107
    .line 108
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->s:Lel/b;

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
.end method

.method public static synthetic l(Lrl/c;ILr9/e0;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->t(Lrl/c;ILr9/e0;)V

    return-void
.end method

.method public static synthetic m(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;Lr9/e0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->u(Lr9/e0;)V

    return-void
.end method

.method public static synthetic n(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->r(Lme/goldze/mvvmhabit/http/BaseResponse;)V

    return-void
.end method

.method public static synthetic o(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->v()V

    return-void
.end method

.method public static synthetic p(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->s(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic q(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;I)I
    .locals 0

    .line 1
    .line 2
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->g:I

    .line 3
    return p1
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

.method private synthetic r(Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 4
    move-result-object v0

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
    .line 15
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 16
    move-result v0

    .line 17
    .line 18
    if-lez v0, :cond_0

    .line 19
    .line 20
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->k:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 24
    move-result-object p1

    .line 25
    .line 26
    check-cast p1, Ljava/util/List;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 30
    :cond_0
    return-void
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

.method public static synthetic s(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method public static synthetic t(Lrl/c;ILr9/e0;)V
    .locals 0

    .line 1
    const/4 p1, 0x7

    .line 2
    .line 3
    .line 4
    const p2, 0x7f0d015c

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Lrl/c;->f(II)Lrl/c;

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
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
.end method

.method private synthetic u(Lr9/e0;)V
    .locals 1

    .line 1
    .line 2
    if-nez p1, :cond_0

    .line 3
    return-void

    .line 4
    .line 5
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->o:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 6
    .line 7
    iget-object p1, p1, Lr9/e0;->b:Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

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
    .line 24
    .line 25
    .line 26
.end method

.method private synthetic v()V
    .locals 1

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->x()V

    .line 4
    const/4 v0, 0x1

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->w(Z)V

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
.end method


# virtual methods
.method public w(Z)V
    .locals 3

    .line 1
    .line 2
    if-eqz p1, :cond_0

    .line 3
    const/4 v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->g:I

    .line 6
    .line 7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->p:Landroidx/databinding/ObservableList;

    .line 8
    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 11
    .line 12
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    .line 13
    .line 14
    .line 15
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 16
    .line 17
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->f:I

    .line 18
    .line 19
    .line 20
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    move-result-object v1

    .line 22
    .line 23
    .line 24
    const-string/jumbo v2, "videoType"

    .line 25
    .line 26
    .line 27
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->g:I

    .line 30
    .line 31
    .line 32
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    move-result-object v1

    .line 34
    .line 35
    const-string v2, "curPage"

    .line 36
    .line 37
    .line 38
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->h:I

    .line 41
    .line 42
    .line 43
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    move-result-object v1

    .line 45
    .line 46
    const-string v2, "pageSize"

    .line 47
    .line 48
    .line 49
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    iget-object v1, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 52
    .line 53
    check-cast v1, Ld9/a;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1, v0}, Ld9/a;->T(Ljava/util/Map;)Lsh/t;

    .line 57
    move-result-object v0

    .line 58
    .line 59
    new-instance v1, Lm9/b;

    .line 60
    .line 61
    .line 62
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 66
    move-result-object v0

    .line 67
    .line 68
    new-instance v1, Lm9/d;

    .line 69
    .line 70
    .line 71
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 75
    move-result-object v0

    .line 76
    .line 77
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel$a;

    .line 78
    .line 79
    .line 80
    invoke-direct {v1, p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;Z)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v1}, Lsh/t;->c(Lsh/u;)V

    .line 84
    return-void
    .line 85
    .line 86
    .line 87
.end method

.method public x()V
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
    iget v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->f:I

    .line 8
    .line 9
    .line 10
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    move-result-object v1

    .line 12
    .line 13
    .line 14
    const-string/jumbo v2, "videoType"

    .line 15
    .line 16
    .line 17
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    iget-object v1, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 20
    .line 21
    check-cast v1, Ld9/a;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, v0}, Ld9/a;->U(Ljava/util/Map;)Lsh/t;

    .line 25
    move-result-object v0

    .line 26
    .line 27
    new-instance v1, Lm9/b;

    .line 28
    .line 29
    .line 30
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 34
    move-result-object v0

    .line 35
    .line 36
    new-instance v1, Lm9/d;

    .line 37
    .line 38
    .line 39
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 43
    move-result-object v0

    .line 44
    .line 45
    new-instance v1, Lr9/f;

    .line 46
    .line 47
    .line 48
    invoke-direct {v1, p0}, Lr9/f;-><init>(Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;)V

    .line 49
    .line 50
    new-instance v2, Lr9/g;

    .line 51
    .line 52
    .line 53
    invoke-direct {v2}, Lr9/g;-><init>()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0, v1, v2}, Lsh/t;->l(Lyh/g;Lyh/g;)Lwh/b;

    .line 57
    move-result-object v0

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->b(Lwh/b;)V

    .line 61
    return-void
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

.method public y(I)V
    .locals 0

    .line 1
    .line 2
    iput p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentListViewModel;->f:I

    .line 3
    return-void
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
