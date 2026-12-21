.class public Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel$a;
.super Ljava/lang/Object;
.source "HomePageViewModel.java"

# interfaces
.implements Lsh/u;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->H()V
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
        "Lcom/moviecine/movieid/netbean/MineUserInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel$a;->b:Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;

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
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/goldze/mvvmhabit/http/BaseResponse<",
            "Lcom/moviecine/movieid/netbean/MineUserInfo;",
            ">;)V"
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
    if-eqz v0, :cond_5

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    if-eqz v0, :cond_5

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getHas_feedback()I

    .line 22
    move-result v0

    .line 23
    const/4 v1, 0x0

    .line 24
    const/4 v2, 0x1

    .line 25
    .line 26
    if-ne v0, v2, :cond_0

    .line 27
    .line 28
    .line 29
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    new-instance v3, Ln9/n;

    .line 33
    .line 34
    .line 35
    invoke-direct {v3, v2}, Ln9/n;-><init>(Z)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v3}, Ldl/a;->c(Ljava/lang/Object;)V

    .line 39
    goto :goto_0

    .line 40
    .line 41
    .line 42
    :cond_0
    invoke-static {}, Ldl/a;->a()Ldl/a;

    .line 43
    move-result-object v0

    .line 44
    .line 45
    new-instance v3, Ln9/n;

    .line 46
    .line 47
    .line 48
    invoke-direct {v3, v1}, Ln9/n;-><init>(Z)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v3}, Ldl/a;->c(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    :goto_0
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 55
    move-result-object v0

    .line 56
    .line 57
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->is_vip()I

    .line 61
    move-result v0

    .line 62
    .line 63
    if-ne v0, v2, :cond_1

    .line 64
    .line 65
    .line 66
    invoke-static {v2}, Lha/l0;->A0(Z)V

    .line 67
    goto :goto_1

    .line 68
    .line 69
    .line 70
    :cond_1
    invoke-static {v1}, Lha/l0;->A0(Z)V

    .line 71
    .line 72
    .line 73
    :goto_1
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 74
    move-result-object v0

    .line 75
    .line 76
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getAge_list()Ljava/util/List;

    .line 80
    move-result-object v0

    .line 81
    .line 82
    if-eqz v0, :cond_2

    .line 83
    .line 84
    .line 85
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 86
    move-result-object v0

    .line 87
    .line 88
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getAge_list()Ljava/util/List;

    .line 92
    move-result-object v0

    .line 93
    .line 94
    .line 95
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 96
    move-result v0

    .line 97
    .line 98
    if-lez v0, :cond_2

    .line 99
    .line 100
    .line 101
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 102
    move-result-object v0

    .line 103
    .line 104
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getAge_list()Ljava/util/List;

    .line 108
    move-result-object v0

    .line 109
    .line 110
    const-string v1, "CACHE_AGE_LIST"

    .line 111
    .line 112
    .line 113
    invoke-static {v1, v0}, Lha/g;->f(Ljava/lang/String;Ljava/util/List;)V

    .line 114
    .line 115
    .line 116
    :cond_2
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 117
    move-result-object v0

    .line 118
    .line 119
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->is_update()I

    .line 123
    move-result v0

    .line 124
    .line 125
    .line 126
    invoke-static {v0}, Lha/l0;->E0(I)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 130
    move-result-object v0

    .line 131
    .line 132
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->is_update()I

    .line 136
    move-result v0

    .line 137
    .line 138
    if-ne v0, v2, :cond_5

    .line 139
    .line 140
    .line 141
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 142
    move-result-object v0

    .line 143
    .line 144
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 145
    .line 146
    .line 147
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getSex()I

    .line 148
    move-result v0

    .line 149
    .line 150
    if-nez v0, :cond_3

    .line 151
    .line 152
    const-string v0, "2"

    .line 153
    goto :goto_2

    .line 154
    .line 155
    .line 156
    :cond_3
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 157
    move-result-object v0

    .line 158
    .line 159
    check-cast v0, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 160
    .line 161
    .line 162
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getSex()I

    .line 163
    move-result v0

    .line 164
    .line 165
    if-ne v0, v2, :cond_4

    .line 166
    .line 167
    const-string v0, "1"

    .line 168
    goto :goto_2

    .line 169
    .line 170
    :cond_4
    const-string v0, ""

    .line 171
    .line 172
    .line 173
    :goto_2
    invoke-static {v0}, Lha/l0;->O0(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 177
    move-result-object p1

    .line 178
    .line 179
    check-cast p1, Lcom/moviecine/movieid/netbean/MineUserInfo;

    .line 180
    .line 181
    .line 182
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/MineUserInfo;->getBirthday()Ljava/lang/String;

    .line 183
    move-result-object p1

    .line 184
    .line 185
    .line 186
    invoke-static {p1}, Lha/l0;->l0(Ljava/lang/String;)V

    .line 187
    :cond_5
    return-void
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
    .locals 0

    return-void
.end method

.method public onSubscribe(Lwh/b;)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel$a;->b:Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;

    .line 3
    .line 4
    .line 5
    invoke-static {v0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;->u(Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel;Lwh/b;)V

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
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/HomePageViewModel$a;->a(Lme/goldze/mvvmhabit/http/BaseResponse;)V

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
