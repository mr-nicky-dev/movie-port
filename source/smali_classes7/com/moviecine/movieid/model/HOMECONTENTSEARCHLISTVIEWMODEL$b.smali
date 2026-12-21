.class public Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;
.super Ljava/lang/Object;
.source "HOMECONTENTSEARCHLISTVIEWMODEL.java"

# interfaces
.implements Lsh/u;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->x(ZILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lsh/u<",
        "Lme/goldze/mvvmhabit/http/BaseResponse<",
        "Ljava/util/List<",
        "Lcl/e;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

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
.method public a(Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/goldze/mvvmhabit/http/BaseResponse<",
            "Ljava/util/List<",
            "Lcl/e;",
            ">;>;)V"
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 3
    .line 4
    iget-object v0, v0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->h:Landroidx/databinding/ObservableBoolean;

    .line 5
    const/4 v1, 0x0

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 11
    .line 12
    iget-object v0, v0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->i:Landroidx/databinding/ObservableBoolean;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 19
    move-result-object v0

    .line 20
    const/4 v2, 0x1

    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    check-cast v0, Ljava/util/List;

    .line 29
    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 32
    move-result v0

    .line 33
    .line 34
    if-lez v0, :cond_0

    .line 35
    .line 36
    iget-object v0, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 37
    .line 38
    iget-object v0, v0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->g:Landroidx/databinding/ObservableBoolean;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 42
    .line 43
    iget-object v0, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 44
    .line 45
    iget-object v0, v0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->t:Landroidx/databinding/ObservableList;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 49
    move-result-object v1

    .line 50
    .line 51
    check-cast v1, Ljava/util/Collection;

    .line 52
    .line 53
    .line 54
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 55
    .line 56
    iget-object v0, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 57
    .line 58
    iget-object v0, v0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->t:Landroidx/databinding/ObservableList;

    .line 59
    .line 60
    .line 61
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 62
    move-result v0

    .line 63
    const/4 v1, 0x4

    .line 64
    .line 65
    if-gt v0, v1, :cond_2

    .line 66
    .line 67
    .line 68
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 69
    move-result-object p1

    .line 70
    .line 71
    check-cast p1, Ljava/util/List;

    .line 72
    .line 73
    .line 74
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 75
    move-result p1

    .line 76
    .line 77
    const/16 v0, 0x14

    .line 78
    .line 79
    if-ge p1, v0, :cond_2

    .line 80
    .line 81
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 82
    .line 83
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->j:Landroidx/databinding/ObservableBoolean;

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1, v2}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 87
    goto :goto_0

    .line 88
    .line 89
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 90
    .line 91
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->m:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

    .line 95
    .line 96
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 97
    .line 98
    .line 99
    invoke-static {p1}, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->r(Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;)I

    .line 100
    move-result p1

    .line 101
    const/4 v0, 0x2

    .line 102
    .line 103
    if-ne p1, v0, :cond_1

    .line 104
    .line 105
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 106
    .line 107
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->g:Landroidx/databinding/ObservableBoolean;

    .line 108
    .line 109
    .line 110
    invoke-virtual {p1, v2}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 111
    goto :goto_0

    .line 112
    .line 113
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 114
    .line 115
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->g:Landroidx/databinding/ObservableBoolean;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p1, v1}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 119
    .line 120
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 121
    .line 122
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->n:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 123
    .line 124
    .line 125
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

    .line 126
    return-void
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
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string/jumbo v1, "\u5931\u8d25\u6570\u636e\u4e3a\uff1a"

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    move-result-object p1

    .line 23
    .line 24
    .line 25
    const-string/jumbo v0, "wangyi"

    .line 26
    .line 27
    .line 28
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 31
    .line 32
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->t:Landroidx/databinding/ObservableList;

    .line 33
    .line 34
    .line 35
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 36
    .line 37
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 38
    .line 39
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->g:Landroidx/databinding/ObservableBoolean;

    .line 40
    const/4 v0, 0x0

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 44
    .line 45
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 46
    .line 47
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->h:Landroidx/databinding/ObservableBoolean;

    .line 48
    const/4 v1, 0x1

    .line 49
    .line 50
    .line 51
    invoke-virtual {p1, v1}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 52
    .line 53
    iget-object p1, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 54
    .line 55
    iget-object p1, p1, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->i:Landroidx/databinding/ObservableBoolean;

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 59
    return-void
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

.method public onSubscribe(Lwh/b;)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->b:Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;

    .line 3
    .line 4
    .line 5
    invoke-static {v0, p1}, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;->q(Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL;Lwh/b;)V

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

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1
    .line 2
    check-cast p1, Lme/goldze/mvvmhabit/http/BaseResponse;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/model/HOMECONTENTSEARCHLISTVIEWMODEL$b;->a(Lme/goldze/mvvmhabit/http/BaseResponse;)V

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
