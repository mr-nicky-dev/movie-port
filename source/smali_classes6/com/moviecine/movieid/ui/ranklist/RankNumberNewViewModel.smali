.class public Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;
.super Lme/goldze/mvvmhabit/base/BaseViewModel;
.source "RankNumberNewViewModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/goldze/mvvmhabit/base/BaseViewModel<",
        "Ld9/a;",
        ">;"
    }
.end annotation


# instance fields
.field public f:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/SpecialList;",
            ">;>;"
        }
    .end annotation
.end field

.field public g:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/TopicPidList;",
            ">;>;"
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

.field public i:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/SpecialList;",
            ">;"
        }
    .end annotation
.end field

.field public k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/TopicPidList;",
            ">;"
        }
    .end annotation
.end field

.field public l:Lel/b;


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
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 6
    .line 7
    .line 8
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 9
    .line 10
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->f:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 11
    .line 12
    new-instance p1, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 13
    .line 14
    .line 15
    invoke-direct {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 16
    .line 17
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->g:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 18
    .line 19
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 20
    .line 21
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 22
    .line 23
    .line 24
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 25
    .line 26
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->h:Landroidx/databinding/ObservableField;

    .line 27
    .line 28
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 29
    .line 30
    .line 31
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 32
    .line 33
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->i:Landroidx/databinding/ObservableField;

    .line 34
    .line 35
    new-instance p1, Ljava/util/ArrayList;

    .line 36
    .line 37
    .line 38
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 39
    .line 40
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->j:Ljava/util/List;

    .line 41
    .line 42
    new-instance p1, Ljava/util/ArrayList;

    .line 43
    .line 44
    .line 45
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 46
    .line 47
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->k:Ljava/util/List;

    .line 48
    .line 49
    new-instance p1, Lel/b;

    .line 50
    .line 51
    new-instance p2, Lea/p;

    .line 52
    .line 53
    .line 54
    invoke-direct {p2, p0}, Lea/p;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;)V

    .line 55
    .line 56
    .line 57
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 58
    .line 59
    iput-object p1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->l:Lel/b;

    .line 60
    return-void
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

.method public static synthetic l(Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->n()V

    return-void
.end method

.method public static synthetic m(Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;Lwh/b;)V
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

.method private synthetic n()V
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
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->i:Landroidx/databinding/ObservableField;

    .line 38
    .line 39
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 43
    .line 44
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->h:Landroidx/databinding/ObservableField;

    .line 45
    .line 46
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->p()V

    .line 53
    :cond_1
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
    .line 88
    .line 89
.end method


# virtual methods
.method public o()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lha/l0;->p()Ljava/lang/String;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-nez v0, :cond_4

    .line 11
    .line 12
    const-class v0, Lcom/moviecine/movieid/netbean/SpecialList;

    .line 13
    .line 14
    const-string v1, "CACHE_RANK_TITLE_LIST"

    .line 15
    .line 16
    .line 17
    invoke-static {v1, v0}, Lha/g;->d(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    iput-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->j:Ljava/util/List;

    .line 21
    .line 22
    const-class v0, Lcom/moviecine/movieid/netbean/TopicPidList;

    .line 23
    .line 24
    const-string v1, "CACHE_RANK_TV_AND_MOV_TITLE_LIST"

    .line 25
    .line 26
    .line 27
    invoke-static {v1, v0}, Lha/g;->d(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    iput-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->k:Ljava/util/List;

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lme/goldze/mvvmhabit/base/BaseApplication;->getInstance()Landroid/app/Application;

    .line 34
    move-result-object v0

    .line 35
    .line 36
    .line 37
    invoke-static {v0}, Lil/b;->a(Landroid/content/Context;)Z

    .line 38
    move-result v0

    .line 39
    const/4 v1, 0x0

    .line 40
    .line 41
    if-nez v0, :cond_1

    .line 42
    .line 43
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->j:Ljava/util/List;

    .line 44
    .line 45
    if-eqz v0, :cond_0

    .line 46
    .line 47
    .line 48
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 49
    move-result v0

    .line 50
    .line 51
    if-lez v0, :cond_0

    .line 52
    .line 53
    .line 54
    invoke-static {v1}, Lha/g;->h(Z)V

    .line 55
    .line 56
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->f:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 57
    .line 58
    iget-object v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->j:Ljava/util/List;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 62
    .line 63
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->k:Ljava/util/List;

    .line 64
    .line 65
    if-eqz v0, :cond_5

    .line 66
    .line 67
    .line 68
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 69
    move-result v0

    .line 70
    .line 71
    if-lez v0, :cond_5

    .line 72
    .line 73
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->g:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 74
    .line 75
    iget-object v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->k:Ljava/util/List;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 79
    goto :goto_0

    .line 80
    .line 81
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->h:Landroidx/databinding/ObservableField;

    .line 82
    .line 83
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->p()V

    .line 90
    goto :goto_0

    .line 91
    .line 92
    .line 93
    :cond_1
    invoke-static {}, Lha/l0;->p()Ljava/lang/String;

    .line 94
    move-result-object v0

    .line 95
    .line 96
    .line 97
    invoke-static {v0}, Lha/g;->b(Ljava/lang/String;)Z

    .line 98
    move-result v0

    .line 99
    .line 100
    if-nez v0, :cond_3

    .line 101
    .line 102
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->j:Ljava/util/List;

    .line 103
    .line 104
    if-eqz v0, :cond_2

    .line 105
    .line 106
    .line 107
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 108
    move-result v0

    .line 109
    .line 110
    if-lez v0, :cond_2

    .line 111
    .line 112
    .line 113
    invoke-static {v1}, Lha/g;->h(Z)V

    .line 114
    .line 115
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->f:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 116
    .line 117
    iget-object v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->j:Ljava/util/List;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 121
    .line 122
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->k:Ljava/util/List;

    .line 123
    .line 124
    if-eqz v0, :cond_5

    .line 125
    .line 126
    .line 127
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 128
    move-result v0

    .line 129
    .line 130
    if-lez v0, :cond_5

    .line 131
    .line 132
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->g:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 133
    .line 134
    iget-object v1, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->k:Ljava/util/List;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v0, v1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 138
    goto :goto_0

    .line 139
    .line 140
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->h:Landroidx/databinding/ObservableField;

    .line 141
    .line 142
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 143
    .line 144
    .line 145
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->p()V

    .line 149
    goto :goto_0

    .line 150
    .line 151
    :cond_3
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->h:Landroidx/databinding/ObservableField;

    .line 152
    .line 153
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->p()V

    .line 160
    goto :goto_0

    .line 161
    .line 162
    :cond_4
    iget-object v0, p0, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->h:Landroidx/databinding/ObservableField;

    .line 163
    .line 164
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;->p()V

    .line 171
    :cond_5
    :goto_0
    return-void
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

.method public p()V
    .locals 3

    .line 1
    .line 2
    new-instance v0, Ljava/util/HashMap;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 6
    const/4 v1, 0x1

    .line 7
    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    move-result-object v1

    .line 11
    .line 12
    .line 13
    const-string/jumbo v2, "type_id"

    .line 14
    .line 15
    .line 16
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    iget-object v1, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 19
    .line 20
    check-cast v1, Ld9/a;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1, v0}, Ld9/a;->f(Ljava/util/Map;)Lsh/t;

    .line 24
    move-result-object v0

    .line 25
    .line 26
    new-instance v1, Lm9/b;

    .line 27
    .line 28
    .line 29
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 33
    move-result-object v0

    .line 34
    .line 35
    new-instance v1, Lm9/d;

    .line 36
    .line 37
    .line 38
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 42
    move-result-object v0

    .line 43
    .line 44
    new-instance v1, Lha/c0;

    .line 45
    .line 46
    .line 47
    invoke-direct {v1}, Lha/c0;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0, v1}, Lsh/t;->k(Lyh/o;)Lsh/t;

    .line 51
    move-result-object v0

    .line 52
    .line 53
    new-instance v1, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel$a;

    .line 54
    .line 55
    .line 56
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel$a;-><init>(Lcom/moviecine/movieid/ui/ranklist/RankNumberNewViewModel;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, v1}, Lsh/t;->c(Lsh/u;)V

    .line 60
    return-void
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
