.class public Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;
.super Ljava/lang/Object;
.source "VideoPlayDetailActivity.java"

# interfaces
.implements Lq/k;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->l1(Lcom/moviecine/movieid/netbean/RecommandVideosEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
    .line 24
    .line 25
    .line 26
.end method


# virtual methods
.method public a(Lcom/google/android/exoplayer2/ExoPlaybackException;)V
    .locals 11
    .param p1    # Lcom/google/android/exoplayer2/ExoPlaybackException;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 1
    .line 2
    .line 3
    const-string/jumbo v0, "wangyi"

    .line 4
    .line 5
    const-string v1, "onPlayerError"

    .line 6
    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Lil/b;->a(Landroid/content/Context;)Z

    .line 14
    move-result v0

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget v0, p1, Lcom/google/android/exoplayer2/ExoPlaybackException;->type:I

    .line 19
    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 23
    .line 24
    .line 25
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->u0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 26
    move-result-object v0

    .line 27
    move-object v1, v0

    .line 28
    .line 29
    check-cast v1, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;

    .line 30
    const/4 v2, 0x3

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 34
    move-result-object v4

    .line 35
    .line 36
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 37
    .line 38
    .line 39
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->k0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 40
    move-result v5

    .line 41
    .line 42
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 43
    .line 44
    .line 45
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->t0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 46
    move-result v6

    .line 47
    .line 48
    new-instance p1, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    .line 53
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 54
    .line 55
    .line 56
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 57
    move-result-object v0

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Lt/a;->z()J

    .line 61
    move-result-wide v7

    .line 62
    .line 63
    const-wide/16 v9, 0x3e8

    .line 64
    div-long/2addr v7, v9

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    const-string v0, ""

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    move-result-object v7

    .line 77
    .line 78
    const-string v3, ""

    .line 79
    .line 80
    .line 81
    invoke-virtual/range {v1 .. v7}, Lcom/moviecine/movieid/model/VIDEOPLAYDETAILVIEWMODEL;->P(ILjava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    .line 82
    .line 83
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 84
    .line 85
    .line 86
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 87
    move-result-object p1

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1}, Lt/a;->z()J

    .line 91
    move-result-wide v0

    .line 92
    .line 93
    const-wide/16 v2, 0x0

    .line 94
    .line 95
    cmp-long p1, v0, v2

    .line 96
    .line 97
    if-ltz p1, :cond_0

    .line 98
    .line 99
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 100
    .line 101
    .line 102
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 103
    move-result-object p1

    .line 104
    .line 105
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 106
    .line 107
    .line 108
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 109
    move-result-object v0

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Lt/a;->z()J

    .line 113
    move-result-wide v0

    .line 114
    .line 115
    const-wide/16 v2, 0x2710

    .line 116
    add-long/2addr v0, v2

    .line 117
    .line 118
    .line 119
    invoke-virtual {p1, v0, v1}, Lt/a;->c0(J)V

    .line 120
    goto :goto_0

    .line 121
    .line 122
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 123
    .line 124
    .line 125
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 126
    move-result-object p1

    .line 127
    .line 128
    .line 129
    invoke-virtual {p1, v2, v3}, Lt/a;->c0(J)V

    .line 130
    :cond_1
    :goto_0
    return-void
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
.end method

.method public b(J)V
    .locals 10

    .line 1
    .line 2
    .line 3
    const-string/jumbo v0, "wangyi"

    .line 4
    .line 5
    .line 6
    const-string/jumbo v1, "\u5f00\u59cb\u64ad\u653e"

    .line 7
    .line 8
    .line 9
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    const/4 v0, 0x0

    .line 11
    .line 12
    :try_start_0
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 13
    .line 14
    .line 15
    invoke-static {v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 16
    move-result-object v1

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1}, Lt/a;->D()Ll3/t0;

    .line 20
    move-result-object v1

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Ll3/t0;->M()Lc5/d;

    .line 24
    move-result-object v1

    .line 25
    .line 26
    check-cast v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1}, Lcom/google/android/exoplayer2/trackselection/b;->g()Lcom/google/android/exoplayer2/trackselection/b$a;

    .line 30
    move-result-object v2

    .line 31
    .line 32
    if-eqz v2, :cond_4

    .line 33
    move v3, v0

    .line 34
    .line 35
    .line 36
    :goto_0
    invoke-virtual {v2}, Lcom/google/android/exoplayer2/trackselection/b$a;->c()I

    .line 37
    move-result v4

    .line 38
    .line 39
    if-ge v3, v4, :cond_4

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/trackselection/b$a;->e(I)Lcom/google/android/exoplayer2/source/TrackGroupArray;

    .line 43
    move-result-object v4

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/trackselection/b$a;->d(I)I

    .line 47
    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    .line 49
    const-string v6, ""

    .line 50
    const/4 v7, 0x1

    .line 51
    .line 52
    if-ne v7, v5, :cond_1

    .line 53
    move v5, v0

    .line 54
    .line 55
    :goto_1
    :try_start_1
    iget v7, v4, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:I

    .line 56
    .line 57
    if-ge v5, v7, :cond_3

    .line 58
    .line 59
    .line 60
    invoke-virtual {v4, v5}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(I)Lcom/google/android/exoplayer2/source/TrackGroup;

    .line 61
    move-result-object v7

    .line 62
    .line 63
    const-string v8, "checkAudio"

    .line 64
    .line 65
    .line 66
    invoke-virtual {v7, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(I)Lcom/google/android/exoplayer2/Format;

    .line 67
    move-result-object v9

    .line 68
    .line 69
    .line 70
    invoke-virtual {v9}, Lcom/google/android/exoplayer2/Format;->toString()Ljava/lang/String;

    .line 71
    move-result-object v9

    .line 72
    .line 73
    .line 74
    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    if-nez v5, :cond_0

    .line 77
    .line 78
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 79
    .line 80
    .line 81
    invoke-static {v8}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/lang/String;

    .line 82
    move-result-object v8

    .line 83
    .line 84
    .line 85
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 86
    move-result v8

    .line 87
    .line 88
    if-eqz v8, :cond_0

    .line 89
    .line 90
    .line 91
    invoke-virtual {v7, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(I)Lcom/google/android/exoplayer2/Format;

    .line 92
    move-result-object v8

    .line 93
    .line 94
    iget-object v8, v8, Lcom/google/android/exoplayer2/Format;->B:Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    invoke-static {v8}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 98
    move-result v8

    .line 99
    .line 100
    if-nez v8, :cond_0

    .line 101
    .line 102
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v7, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(I)Lcom/google/android/exoplayer2/Format;

    .line 106
    move-result-object v7

    .line 107
    .line 108
    iget-object v7, v7, Lcom/google/android/exoplayer2/Format;->B:Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    invoke-static {v8, v7}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->p0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 114
    goto :goto_1

    .line 115
    :cond_1
    const/4 v5, 0x3

    .line 116
    .line 117
    .line 118
    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/trackselection/b$a;->d(I)I

    .line 119
    move-result v7

    .line 120
    .line 121
    if-ne v5, v7, :cond_3

    .line 122
    move v5, v0

    .line 123
    .line 124
    :goto_2
    iget v7, v4, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:I

    .line 125
    .line 126
    if-ge v5, v7, :cond_3

    .line 127
    .line 128
    .line 129
    invoke-virtual {v4, v5}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(I)Lcom/google/android/exoplayer2/source/TrackGroup;

    .line 130
    move-result-object v7

    .line 131
    .line 132
    const-string v8, "checkSubTitle"

    .line 133
    .line 134
    .line 135
    invoke-virtual {v7, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(I)Lcom/google/android/exoplayer2/Format;

    .line 136
    move-result-object v9

    .line 137
    .line 138
    .line 139
    invoke-virtual {v9}, Lcom/google/android/exoplayer2/Format;->toString()Ljava/lang/String;

    .line 140
    move-result-object v9

    .line 141
    .line 142
    .line 143
    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    .line 145
    if-nez v5, :cond_2

    .line 146
    .line 147
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 148
    .line 149
    .line 150
    invoke-static {v8}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/lang/String;

    .line 151
    move-result-object v8

    .line 152
    .line 153
    .line 154
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 155
    move-result v8

    .line 156
    .line 157
    if-eqz v8, :cond_2

    .line 158
    .line 159
    .line 160
    invoke-virtual {v7, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(I)Lcom/google/android/exoplayer2/Format;

    .line 161
    move-result-object v8

    .line 162
    .line 163
    iget-object v8, v8, Lcom/google/android/exoplayer2/Format;->B:Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    invoke-static {v8}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 167
    move-result v8

    .line 168
    .line 169
    if-nez v8, :cond_2

    .line 170
    .line 171
    iget-object v8, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 172
    .line 173
    .line 174
    invoke-virtual {v7, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(I)Lcom/google/android/exoplayer2/Format;

    .line 175
    move-result-object v7

    .line 176
    .line 177
    iget-object v7, v7, Lcom/google/android/exoplayer2/Format;->B:Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    invoke-static {v8, v7}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->r0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 181
    .line 182
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 183
    goto :goto_2

    .line 184
    .line 185
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 186
    .line 187
    goto/16 :goto_0

    .line 188
    .line 189
    .line 190
    :cond_4
    invoke-virtual {v1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->v()Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 191
    move-result-object v2

    .line 192
    .line 193
    .line 194
    invoke-virtual {v2}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->f()Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;

    .line 195
    move-result-object v2

    .line 196
    .line 197
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 198
    .line 199
    .line 200
    invoke-static {v3}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->q0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/lang/String;

    .line 201
    move-result-object v3

    .line 202
    .line 203
    .line 204
    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;->h(Ljava/lang/String;)Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;

    .line 205
    move-result-object v2

    .line 206
    .line 207
    iget-object v3, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 208
    .line 209
    .line 210
    invoke-static {v3}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->o0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/lang/String;

    .line 211
    move-result-object v3

    .line 212
    .line 213
    .line 214
    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;->g(Ljava/lang/String;)Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;

    .line 215
    move-result-object v2

    .line 216
    .line 217
    .line 218
    invoke-virtual {v1, v2}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->L(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 219
    .line 220
    :catch_0
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 221
    .line 222
    .line 223
    invoke-static {v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;

    .line 224
    move-result-object v1

    .line 225
    .line 226
    if-eqz v1, :cond_5

    .line 227
    .line 228
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 229
    .line 230
    iget-boolean v2, v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->sendDanmaku:Z

    .line 231
    .line 232
    if-eqz v2, :cond_5

    .line 233
    .line 234
    iput-boolean v0, v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->sendDanmaku:Z

    .line 235
    goto :goto_3

    .line 236
    .line 237
    :cond_5
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 238
    .line 239
    .line 240
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;

    .line 241
    move-result-object v0

    .line 242
    .line 243
    if-eqz v0, :cond_6

    .line 244
    .line 245
    const-wide/16 v0, 0x0

    .line 246
    .line 247
    cmp-long v0, p1, v0

    .line 248
    .line 249
    if-ltz v0, :cond_6

    .line 250
    .line 251
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 252
    .line 253
    .line 254
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;

    .line 255
    move-result-object v0

    .line 256
    .line 257
    .line 258
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 259
    move-result-object p1

    .line 260
    .line 261
    .line 262
    invoke-interface {v0, p1}, Ltk/f;->f(Ljava/lang/Long;)V

    .line 263
    :cond_6
    :goto_3
    return-void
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
.end method

.method public c()V
    .locals 2

    .line 1
    .line 2
    .line 3
    const-string/jumbo v0, "wangyi"

    .line 4
    .line 5
    const-string v1, "onLoadingChanged"

    .line 6
    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    return-void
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

.method public d()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    .line 9
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 10
    move-result v0

    .line 11
    .line 12
    if-lez v0, :cond_0

    .line 13
    .line 14
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 15
    .line 16
    .line 17
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 18
    move-result v0

    .line 19
    .line 20
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 21
    .line 22
    .line 23
    invoke-static {v1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 24
    move-result-object v1

    .line 25
    .line 26
    .line 27
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 28
    move-result v1

    .line 29
    .line 30
    add-int/lit8 v1, v1, -0x1

    .line 31
    .line 32
    if-ne v0, v1, :cond_0

    .line 33
    return-void

    .line 34
    .line 35
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->loadVideoNext()V

    .line 39
    return-void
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

.method public e(Z)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 13
    .line 14
    .line 15
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;

    .line 16
    move-result-object p1

    .line 17
    .line 18
    .line 19
    invoke-interface {p1}, Ltk/f;->toggle()V

    .line 20
    goto :goto_0

    .line 21
    .line 22
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$b;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 23
    const/4 v0, 0x1

    .line 24
    .line 25
    iput-boolean v0, p1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->sendDanmaku:Z

    .line 26
    .line 27
    .line 28
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->s0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ltk/f;

    .line 29
    move-result-object p1

    .line 30
    .line 31
    .line 32
    invoke-interface {p1}, Ltk/f;->pause()V

    .line 33
    :cond_1
    :goto_0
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
.end method
