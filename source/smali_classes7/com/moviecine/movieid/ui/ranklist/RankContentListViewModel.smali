.class public Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;
.super Lme/goldze/mvvmhabit/base/BaseViewModel;
.source "RankContentListViewModel.java"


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

.field public i:I

.field public j:I

.field public k:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public l:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public m:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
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
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public p:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public r:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Lcom/moviecine/movieid/netbean/RecommandVideosEntity;",
            ">;"
        }
    .end annotation
.end field

.field public s:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/RecommandVideosEntity;",
            ">;"
        }
    .end annotation
.end field

.field public t:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

.field public u:Landroidx/databinding/ObservableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableList<",
            "Lcl/e;",
            ">;"
        }
    .end annotation
.end field

.field public v:Lrl/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrl/c<",
            "Lcl/e;",
            ">;"
        }
    .end annotation
.end field

.field public w:Lel/b;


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
    const/4 p1, 0x1

    .line 5
    .line 6
    iput p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->f:I

    .line 7
    .line 8
    iput p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 9
    .line 10
    const/16 p1, 0x14

    .line 11
    .line 12
    iput p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->h:I

    .line 13
    const/4 p1, 0x0

    .line 14
    .line 15
    iput p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->i:I

    .line 16
    .line 17
    iput p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->j:I

    .line 18
    .line 19
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 20
    .line 21
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 22
    .line 23
    .line 24
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 25
    .line 26
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->k:Landroidx/databinding/ObservableField;

    .line 27
    .line 28
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 29
    .line 30
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 31
    .line 32
    .line 33
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 34
    .line 35
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->l:Landroidx/databinding/ObservableField;

    .line 36
    .line 37
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 38
    .line 39
    .line 40
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 41
    .line 42
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->m:Landroidx/databinding/ObservableField;

    .line 43
    .line 44
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 45
    .line 46
    .line 47
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 48
    .line 49
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->n:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 50
    .line 51
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 52
    .line 53
    .line 54
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 55
    .line 56
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->o:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 57
    .line 58
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 59
    .line 60
    .line 61
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 62
    .line 63
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->p:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 64
    .line 65
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 66
    .line 67
    .line 68
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 69
    .line 70
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 71
    .line 72
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 73
    .line 74
    .line 75
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 76
    .line 77
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->r:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 78
    .line 79
    new-instance p1, Ljava/util/ArrayList;

    .line 80
    .line 81
    .line 82
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 83
    .line 84
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->s:Ljava/util/List;

    .line 85
    .line 86
    new-instance p1, Landroidx/databinding/ObservableArrayList;

    .line 87
    .line 88
    .line 89
    invoke-direct {p1}, Landroidx/databinding/ObservableArrayList;-><init>()V

    .line 90
    .line 91
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->u:Landroidx/databinding/ObservableList;

    .line 92
    .line 93
    new-instance p1, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel$a;

    .line 94
    .line 95
    .line 96
    invoke-direct {p1, p0}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel$a;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)V

    .line 97
    .line 98
    .line 99
    invoke-static {p1}, Lrl/c;->d(Lrl/d;)Lrl/c;

    .line 100
    move-result-object p1

    .line 101
    .line 102
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->v:Lrl/c;

    .line 103
    .line 104
    new-instance p1, Lel/b;

    .line 105
    .line 106
    new-instance p2, Lea/l;

    .line 107
    .line 108
    .line 109
    invoke-direct {p2, p0}, Lea/l;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)V

    .line 110
    .line 111
    .line 112
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 113
    .line 114
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->w:Lel/b;

    .line 115
    return-void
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

.method public static synthetic l(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->s()V

    return-void
.end method

.method public static synthetic m(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;Lwh/b;)V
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

.method public static synthetic n(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 3
    return p0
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

.method public static synthetic o(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)I
    .locals 2

    .line 1
    .line 2
    iget v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 3
    .line 4
    add-int/lit8 v1, v0, 0x1

    .line 5
    .line 6
    iput v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 7
    return v0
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

.method public static synthetic p(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)I
    .locals 0

    .line 1
    .line 2
    iget p0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->f:I

    .line 3
    return p0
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

.method public static synthetic q(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;)Ljava/util/List;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->s:Ljava/util/List;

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

.method private synthetic s()V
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
    if-nez v0, :cond_1

    .line 36
    .line 37
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->m:Landroidx/databinding/ObservableField;

    .line 38
    .line 39
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 43
    .line 44
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->k:Landroidx/databinding/ObservableField;

    .line 45
    .line 46
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 50
    const/4 v0, 0x1

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v0, v0}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->u(ZZ)V

    .line 54
    :cond_1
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


# virtual methods
.method public r(Ljava/util/List;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/RecommandVideosEntity;",
            ">;Z)V"
        }
    .end annotation

    .line 1
    .line 2
    new-instance v0, Ljava/util/ArrayList;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    const/4 v1, 0x0

    .line 7
    .line 8
    if-eqz p2, :cond_0

    .line 9
    .line 10
    iput v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->i:I

    .line 11
    :cond_0
    move p2, v1

    .line 12
    .line 13
    .line 14
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 15
    move-result v2

    .line 16
    .line 17
    if-ge p2, v2, :cond_3

    .line 18
    .line 19
    iget v2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->i:I

    .line 20
    .line 21
    add-int/lit8 v2, v2, 0x1

    .line 22
    .line 23
    iput v2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->i:I

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->getInstance()Lcom/moviecine/movieid/db/VideoLookHistoryDao;

    .line 27
    move-result-object v2

    .line 28
    .line 29
    .line 30
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 31
    move-result-object v3

    .line 32
    .line 33
    check-cast v3, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v3}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getId()I

    .line 37
    move-result v3

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2, v3}, Lcom/moviecine/movieid/db/VideoLookHistoryDao;->queryItemHistory(I)Ljava/util/ArrayList;

    .line 41
    move-result-object v2

    .line 42
    .line 43
    if-eqz v2, :cond_1

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 47
    move-result v3

    .line 48
    .line 49
    if-lez v3, :cond_1

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 53
    move-result-object v2

    .line 54
    .line 55
    check-cast v2, Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 56
    .line 57
    iput-object v2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->t:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 58
    goto :goto_1

    .line 59
    :cond_1
    const/4 v2, 0x0

    .line 60
    .line 61
    iput-object v2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->t:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 62
    .line 63
    :goto_1
    new-instance v10, Lea/f;

    .line 64
    .line 65
    .line 66
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 67
    move-result-object v2

    .line 68
    move-object v4, v2

    .line 69
    .line 70
    check-cast v4, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 71
    .line 72
    iget v2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 73
    .line 74
    add-int/lit8 v6, v2, -0x1

    .line 75
    .line 76
    .line 77
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 78
    move-result v8

    .line 79
    .line 80
    iget-object v9, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->t:Lcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;

    .line 81
    .line 82
    const-string v5, "TYPE_RANK_VIDEO_NEXT"

    .line 83
    move-object v2, v10

    .line 84
    move-object v3, p0

    .line 85
    move v7, p2

    .line 86
    .line 87
    .line 88
    invoke-direct/range {v2 .. v9}, Lea/f;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Ljava/lang/String;IIILcom/moviecine/movieid/dbtable/VideoLookHistoryEntry;)V

    .line 89
    .line 90
    .line 91
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    .line 93
    iget v2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->i:I

    .line 94
    .line 95
    const/16 v3, 0x8

    .line 96
    .line 97
    if-ne v2, v3, :cond_2

    .line 98
    .line 99
    sget-object v2, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v2}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_24()Ljava/util/List;

    .line 103
    move-result-object v2

    .line 104
    .line 105
    if-eqz v2, :cond_2

    .line 106
    .line 107
    sget-object v2, Lcom/moviecine/movieid/app/AppApplication;->adInfoEntry:Lcom/moviecine/movieid/netbean/AdInfoEntry;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v2}, Lcom/moviecine/movieid/netbean/AdInfoEntry;->getAd_position_24()Ljava/util/List;

    .line 111
    move-result-object v2

    .line 112
    .line 113
    .line 114
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 115
    move-result v2

    .line 116
    .line 117
    if-lez v2, :cond_2

    .line 118
    .line 119
    new-instance v2, Lea/d;

    .line 120
    .line 121
    const-string v3, "TYPE_HOME_VIDEO_ADS"

    .line 122
    .line 123
    .line 124
    invoke-direct {v2, p0, p1, v3}, Lea/d;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;Ljava/util/List;Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    .line 129
    :cond_2
    add-int/lit8 p2, p2, 0x1

    .line 130
    goto :goto_0

    .line 131
    .line 132
    :cond_3
    iget-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->u:Landroidx/databinding/ObservableList;

    .line 133
    .line 134
    .line 135
    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 136
    return-void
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

.method public t()V
    .locals 3

    .line 1
    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    const-string v1, "CACHE_RANK_MODEL_LIST_"

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    iget v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->f:I

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    move-result-object v0

    .line 20
    .line 21
    const-class v1, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 22
    .line 23
    .line 24
    invoke-static {v0, v1}, Lha/g;->d(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    .line 25
    move-result-object v0

    .line 26
    .line 27
    iput-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->s:Ljava/util/List;

    .line 28
    const/4 v1, 0x1

    .line 29
    .line 30
    if-eqz v0, :cond_2

    .line 31
    .line 32
    .line 33
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 34
    move-result v0

    .line 35
    .line 36
    if-lez v0, :cond_2

    .line 37
    .line 38
    .line 39
    invoke-static {}, Lha/g;->c()Z

    .line 40
    move-result v0

    .line 41
    .line 42
    if-eqz v0, :cond_1

    .line 43
    .line 44
    .line 45
    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    .line 46
    move-result-object v0

    .line 47
    .line 48
    .line 49
    invoke-static {v0}, Lil/b;->a(Landroid/content/Context;)Z

    .line 50
    move-result v0

    .line 51
    .line 52
    if-nez v0, :cond_0

    .line 53
    goto :goto_0

    .line 54
    .line 55
    .line 56
    :cond_0
    invoke-virtual {p0, v1, v1}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->u(ZZ)V

    .line 57
    goto :goto_1

    .line 58
    :cond_1
    :goto_0
    const/4 v0, 0x2

    .line 59
    .line 60
    iput v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 61
    .line 62
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->k:Landroidx/databinding/ObservableField;

    .line 63
    .line 64
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v2}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 68
    .line 69
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->s:Ljava/util/List;

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v0, v1}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->r(Ljava/util/List;Z)V

    .line 73
    goto :goto_1

    .line 74
    .line 75
    .line 76
    :cond_2
    invoke-virtual {p0, v1, v1}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->u(ZZ)V

    .line 77
    :goto_1
    return-void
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

.method public u(ZZ)V
    .locals 3

    .line 1
    .line 2
    if-eqz p1, :cond_0

    .line 3
    const/4 v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 6
    .line 7
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    iget v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->g:I

    .line 13
    .line 14
    .line 15
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    move-result-object v1

    .line 17
    .line 18
    const-string v2, "pn"

    .line 19
    .line 20
    .line 21
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    iget v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->f:I

    .line 24
    .line 25
    .line 26
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    move-result-object v1

    .line 28
    .line 29
    .line 30
    const-string/jumbo v2, "topic_id"

    .line 31
    .line 32
    .line 33
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    iget v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->j:I

    .line 36
    .line 37
    .line 38
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    move-result-object v1

    .line 40
    .line 41
    const-string v2, "pid"

    .line 42
    .line 43
    .line 44
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    iget-object v1, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 47
    .line 48
    check-cast v1, Ld9/a;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, v0}, Ld9/a;->J(Ljava/util/Map;)Lsh/t;

    .line 52
    move-result-object v0

    .line 53
    .line 54
    new-instance v1, Lm9/b;

    .line 55
    .line 56
    .line 57
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 61
    move-result-object v0

    .line 62
    .line 63
    new-instance v1, Lm9/d;

    .line 64
    .line 65
    .line 66
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 70
    move-result-object v0

    .line 71
    .line 72
    new-instance v1, Lha/c0;

    .line 73
    .line 74
    .line 75
    invoke-direct {v1}, Lha/c0;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v1}, Lsh/t;->k(Lyh/o;)Lsh/t;

    .line 79
    move-result-object v0

    .line 80
    .line 81
    new-instance v1, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel$b;

    .line 82
    .line 83
    .line 84
    invoke-direct {v1, p0, p1, p2}, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel$b;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;ZZ)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, v1}, Lsh/t;->c(Lsh/u;)V

    .line 88
    return-void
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

.method public v(II)V
    .locals 0

    .line 1
    .line 2
    iput p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->j:I

    .line 3
    .line 4
    iput p2, p0, Lcom/moviecine/movieid/ui/ranklist/RankContentListViewModel;->f:I

    .line 5
    return-void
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
