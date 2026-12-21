.class public Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;
.super Ljava/lang/Object;
.source "HomeContentMultipleListAdapter.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/BannerView$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;->n(Landroidx/databinding/ViewDataBinding;IIILcl/e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lr9/c1;

.field public final synthetic c:Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;ZLr9/c1;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;

    .line 3
    .line 4
    iput-boolean p2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->a:Z

    .line 5
    .line 6
    iput-object p3, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 7
    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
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


# virtual methods
.method public a(ILcom/moviecine/movieid/widgets/BannerView$Banner;)V
    .locals 3

    .line 1
    .line 2
    if-lez p1, :cond_0

    .line 3
    .line 4
    iget-boolean p2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->a:Z

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    add-int/lit8 p1, p1, -0x1

    .line 9
    .line 10
    :cond_0
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 11
    .line 12
    iget-object p2, p2, Lr9/c1;->c:Ljava/util/List;

    .line 13
    .line 14
    .line 15
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 16
    move-result-object p2

    .line 17
    .line 18
    check-cast p2, Lcom/moviecine/movieid/netbean/BlockListEntry;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p2}, Lcom/moviecine/movieid/netbean/BlockListEntry;->getJump_type()I

    .line 22
    move-result p2

    .line 23
    const/4 v0, 0x1

    .line 24
    .line 25
    if-ne p2, v0, :cond_1

    .line 26
    .line 27
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 28
    .line 29
    iget-object p2, p2, Lr9/c1;->c:Ljava/util/List;

    .line 30
    .line 31
    .line 32
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 33
    move-result-object p2

    .line 34
    .line 35
    check-cast p2, Lcom/moviecine/movieid/netbean/BlockListEntry;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p2}, Lcom/moviecine/movieid/netbean/BlockListEntry;->getVod_info()Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 39
    move-result-object p2

    .line 40
    .line 41
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 42
    .line 43
    iget v0, v0, Lr9/c1;->e:I

    .line 44
    .line 45
    .line 46
    invoke-virtual {p2, v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->setModule_id(I)V

    .line 47
    .line 48
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 49
    .line 50
    iget-object v0, p2, Lr9/c1;->d:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 51
    .line 52
    iget-object p2, p2, Lr9/c1;->c:Ljava/util/List;

    .line 53
    .line 54
    .line 55
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 56
    move-result-object p1

    .line 57
    .line 58
    check-cast p1, Lcom/moviecine/movieid/netbean/BlockListEntry;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/BlockListEntry;->getVod_info()Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 62
    move-result-object p1

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0, p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->setValue(Ljava/lang/Object;)V

    .line 66
    .line 67
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 68
    .line 69
    iget-object p1, p1, Lr9/c1;->g:Lel/b;

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1}, Lel/b;->b()V

    .line 73
    goto :goto_0

    .line 74
    .line 75
    :cond_1
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->c:Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;

    .line 76
    .line 77
    .line 78
    invoke-static {p2}, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;->m(Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter;)Landroid/content/Context;

    .line 79
    move-result-object p2

    .line 80
    .line 81
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 82
    .line 83
    iget-object v0, v0, Lr9/c1;->c:Ljava/util/List;

    .line 84
    .line 85
    .line 86
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    move-result-object v0

    .line 88
    .line 89
    check-cast v0, Lcom/moviecine/movieid/netbean/BlockListEntry;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/BlockListEntry;->getJump_type()I

    .line 93
    move-result v0

    .line 94
    .line 95
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 96
    .line 97
    iget-object v1, v1, Lr9/c1;->c:Ljava/util/List;

    .line 98
    .line 99
    .line 100
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 101
    move-result-object v1

    .line 102
    .line 103
    check-cast v1, Lcom/moviecine/movieid/netbean/BlockListEntry;

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/BlockListEntry;->getJump_url()Ljava/lang/String;

    .line 107
    move-result-object v1

    .line 108
    .line 109
    iget-object v2, p0, Lcom/moviecine/movieid/ui/homecontent/HomeContentMultipleListAdapter$a;->b:Lr9/c1;

    .line 110
    .line 111
    iget-object v2, v2, Lr9/c1;->c:Ljava/util/List;

    .line 112
    .line 113
    .line 114
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 115
    move-result-object p1

    .line 116
    .line 117
    check-cast p1, Lcom/moviecine/movieid/netbean/BlockListEntry;

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/BlockListEntry;->getContent()Ljava/lang/String;

    .line 121
    move-result-object p1

    .line 122
    .line 123
    .line 124
    invoke-static {p2, v0, v1, p1}, Lha/q;->a(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 125
    :goto_0
    return-void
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
