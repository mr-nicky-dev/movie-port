.class public Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;
.super Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel;
.source "EXTENSIONRECORDVIEWMODEL.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel<",
        "Ld9/a;",
        ">;"
    }
.end annotation


# instance fields
.field public o:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public p:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public q:Landroidx/databinding/ObservableArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableArrayList<",
            "Lm9/l1;",
            ">;"
        }
    .end annotation
.end field

.field public r:Lrl/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrl/c<",
            "Lm9/l1;",
            ">;"
        }
    .end annotation
.end field

.field public s:Lel/b;


# direct methods
.method public constructor <init>(Landroid/app/Application;Ld9/a;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel;-><init>(Landroid/app/Application;Lil/a;)V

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
    iput-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 13
    .line 14
    new-instance p1, Landroidx/databinding/ObservableField;

    .line 15
    .line 16
    .line 17
    invoke-direct {p1, p2}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 18
    .line 19
    iput-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 20
    .line 21
    new-instance p1, Landroidx/databinding/ObservableArrayList;

    .line 22
    .line 23
    .line 24
    invoke-direct {p1}, Landroidx/databinding/ObservableArrayList;-><init>()V

    .line 25
    .line 26
    iput-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->q:Landroidx/databinding/ObservableArrayList;

    .line 27
    const/4 p1, 0x7

    .line 28
    .line 29
    .line 30
    const p2, 0x7f0d0156

    .line 31
    .line 32
    .line 33
    invoke-static {p1, p2}, Lrl/c;->c(II)Lrl/c;

    .line 34
    move-result-object p1

    .line 35
    .line 36
    iput-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->r:Lrl/c;

    .line 37
    .line 38
    new-instance p1, Lel/b;

    .line 39
    .line 40
    new-instance p2, Lm9/y;

    .line 41
    .line 42
    .line 43
    invoke-direct {p2, p0}, Lm9/y;-><init>(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;)V

    .line 44
    .line 45
    .line 46
    invoke-direct {p1, p2}, Lel/b;-><init>(Lel/a;)V

    .line 47
    .line 48
    iput-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->s:Lel/b;

    .line 49
    .line 50
    iget-object p1, p0, Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel;->g:Landroidx/databinding/ObservableField;

    .line 51
    .line 52
    .line 53
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 54
    move-result-object p2

    .line 55
    .line 56
    .line 57
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 58
    move-result-object p2

    .line 59
    .line 60
    .line 61
    const v0, 0x7f12028f

    .line 62
    .line 63
    .line 64
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 65
    move-result-object p2

    .line 66
    .line 67
    .line 68
    invoke-virtual {p1, p2}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 69
    return-void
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

.method public static synthetic n(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->q()V

    return-void
.end method

.method public static synthetic o(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;Lwh/b;)V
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

.method private synthetic q()V
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->r()V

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
.method public p(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/ExtensionRecordEntry$InvitedList;",
            ">;)V"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    .line 3
    .line 4
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 5
    move-result v1

    .line 6
    .line 7
    if-ge v0, v1, :cond_0

    .line 8
    .line 9
    iget-object v1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->q:Landroidx/databinding/ObservableArrayList;

    .line 10
    .line 11
    new-instance v2, Lm9/l1;

    .line 12
    .line 13
    .line 14
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    move-result-object v3

    .line 16
    .line 17
    check-cast v3, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry$InvitedList;

    .line 18
    .line 19
    .line 20
    invoke-direct {v2, p0, v3}, Lm9/l1;-><init>(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;Lcom/moviecine/movieid/netbean/ExtensionRecordEntry$InvitedList;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1, v2}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    .line 25
    add-int/lit8 v0, v0, 0x1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    return-void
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
.end method

.method public r()V
    .locals 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->j()V

    .line 4
    .line 5
    iget-object v0, p0, Lme/goldze/mvvmhabit/base/BaseViewModel;->b:Lil/a;

    .line 6
    .line 7
    check-cast v0, Ld9/a;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Ld9/a;->p()Lsh/t;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    new-instance v1, Lha/c0;

    .line 14
    .line 15
    .line 16
    invoke-direct {v1}, Lha/c0;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lsh/t;->k(Lyh/o;)Lsh/t;

    .line 20
    move-result-object v0

    .line 21
    .line 22
    new-instance v1, Lm9/b;

    .line 23
    .line 24
    .line 25
    invoke-direct {v1}, Lm9/b;-><init>()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 29
    move-result-object v0

    .line 30
    .line 31
    new-instance v1, Lm9/d;

    .line 32
    .line 33
    .line 34
    invoke-direct {v1}, Lm9/d;-><init>()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Lsh/t;->e(Lsh/w;)Lsh/t;

    .line 38
    move-result-object v0

    .line 39
    .line 40
    new-instance v1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;

    .line 41
    .line 42
    .line 43
    invoke-direct {v1, p0}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;-><init>(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, v1}, Lsh/t;->c(Lsh/u;)V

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
