.class public Lcom/moviecine/movieid/util/ScrollTextView$a;
.super Ljava/lang/Object;
.source "ScrollTextView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/util/ScrollTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/util/ScrollTextView;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/util/ScrollTextView;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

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
.method public run()V
    .locals 8

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->a(Lcom/moviecine/movieid/util/ScrollTextView;)Z

    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x1

    .line 8
    xor-int/2addr v1, v2

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Lcom/moviecine/movieid/util/ScrollTextView;->b(Lcom/moviecine/movieid/util/ScrollTextView;Z)Z

    .line 12
    .line 13
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 14
    .line 15
    .line 16
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->c(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 17
    move-result v0

    .line 18
    .line 19
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 20
    .line 21
    .line 22
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->h(Lcom/moviecine/movieid/util/ScrollTextView;)Ljava/util/List;

    .line 23
    move-result-object v1

    .line 24
    .line 25
    .line 26
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 27
    move-result v1

    .line 28
    sub-int/2addr v1, v2

    .line 29
    const/4 v3, 0x0

    .line 30
    .line 31
    if-ne v0, v1, :cond_0

    .line 32
    .line 33
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 34
    .line 35
    .line 36
    invoke-static {v0, v3}, Lcom/moviecine/movieid/util/ScrollTextView;->e(Lcom/moviecine/movieid/util/ScrollTextView;I)I

    .line 37
    .line 38
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 39
    .line 40
    .line 41
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->a(Lcom/moviecine/movieid/util/ScrollTextView;)Z

    .line 42
    move-result v0

    .line 43
    .line 44
    if-eqz v0, :cond_1

    .line 45
    .line 46
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 47
    .line 48
    .line 49
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->i(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/widget/TextView;

    .line 50
    move-result-object v0

    .line 51
    .line 52
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 53
    .line 54
    .line 55
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->h(Lcom/moviecine/movieid/util/ScrollTextView;)Ljava/util/List;

    .line 56
    move-result-object v1

    .line 57
    .line 58
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 59
    .line 60
    .line 61
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->f(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 62
    move-result v4

    .line 63
    .line 64
    .line 65
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    move-result-object v1

    .line 67
    .line 68
    check-cast v1, Ljava/lang/CharSequence;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    .line 73
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 74
    .line 75
    .line 76
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->j(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/widget/TextView;

    .line 77
    move-result-object v0

    .line 78
    .line 79
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 80
    .line 81
    .line 82
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->h(Lcom/moviecine/movieid/util/ScrollTextView;)Ljava/util/List;

    .line 83
    move-result-object v1

    .line 84
    .line 85
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 86
    .line 87
    .line 88
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->c(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 89
    move-result v4

    .line 90
    .line 91
    .line 92
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 93
    move-result-object v1

    .line 94
    .line 95
    check-cast v1, Ljava/lang/CharSequence;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    goto :goto_0

    .line 100
    .line 101
    :cond_1
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 102
    .line 103
    .line 104
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->j(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/widget/TextView;

    .line 105
    move-result-object v0

    .line 106
    .line 107
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 108
    .line 109
    .line 110
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->h(Lcom/moviecine/movieid/util/ScrollTextView;)Ljava/util/List;

    .line 111
    move-result-object v1

    .line 112
    .line 113
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 114
    .line 115
    .line 116
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->f(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 117
    move-result v4

    .line 118
    .line 119
    .line 120
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 121
    move-result-object v1

    .line 122
    .line 123
    check-cast v1, Ljava/lang/CharSequence;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    .line 128
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 129
    .line 130
    .line 131
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->i(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/widget/TextView;

    .line 132
    move-result-object v0

    .line 133
    .line 134
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 135
    .line 136
    .line 137
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->h(Lcom/moviecine/movieid/util/ScrollTextView;)Ljava/util/List;

    .line 138
    move-result-object v1

    .line 139
    .line 140
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 141
    .line 142
    .line 143
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->c(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 144
    move-result v4

    .line 145
    .line 146
    .line 147
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 148
    move-result-object v1

    .line 149
    .line 150
    check-cast v1, Ljava/lang/CharSequence;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    .line 155
    :goto_0
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 156
    .line 157
    .line 158
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->a(Lcom/moviecine/movieid/util/ScrollTextView;)Z

    .line 159
    move-result v1

    .line 160
    .line 161
    if-eqz v1, :cond_2

    .line 162
    move v1, v3

    .line 163
    goto :goto_1

    .line 164
    .line 165
    :cond_2
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 166
    .line 167
    .line 168
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->m(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 169
    move-result v1

    .line 170
    .line 171
    .line 172
    :goto_1
    invoke-static {v0, v1}, Lcom/moviecine/movieid/util/ScrollTextView;->l(Lcom/moviecine/movieid/util/ScrollTextView;I)I

    .line 173
    .line 174
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 175
    .line 176
    .line 177
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->a(Lcom/moviecine/movieid/util/ScrollTextView;)Z

    .line 178
    move-result v1

    .line 179
    .line 180
    if-eqz v1, :cond_3

    .line 181
    .line 182
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 183
    .line 184
    .line 185
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->m(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 186
    move-result v1

    .line 187
    neg-int v1, v1

    .line 188
    goto :goto_2

    .line 189
    :cond_3
    move v1, v3

    .line 190
    .line 191
    .line 192
    :goto_2
    invoke-static {v0, v1}, Lcom/moviecine/movieid/util/ScrollTextView;->o(Lcom/moviecine/movieid/util/ScrollTextView;I)I

    .line 193
    .line 194
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 195
    .line 196
    .line 197
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->i(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/widget/TextView;

    .line 198
    move-result-object v0

    .line 199
    const/4 v1, 0x2

    .line 200
    .line 201
    new-array v4, v1, [F

    .line 202
    .line 203
    iget-object v5, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 204
    .line 205
    .line 206
    invoke-static {v5}, Lcom/moviecine/movieid/util/ScrollTextView;->k(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 207
    move-result v5

    .line 208
    int-to-float v5, v5

    .line 209
    .line 210
    aput v5, v4, v3

    .line 211
    .line 212
    iget-object v5, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 213
    .line 214
    .line 215
    invoke-static {v5}, Lcom/moviecine/movieid/util/ScrollTextView;->n(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 216
    move-result v5

    .line 217
    int-to-float v5, v5

    .line 218
    .line 219
    aput v5, v4, v2

    .line 220
    .line 221
    .line 222
    const-string/jumbo v5, "translationY"

    .line 223
    .line 224
    .line 225
    invoke-static {v0, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    .line 226
    move-result-object v0

    .line 227
    .line 228
    const-wide/16 v6, 0x12c

    .line 229
    .line 230
    .line 231
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 232
    move-result-object v0

    .line 233
    .line 234
    .line 235
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 236
    .line 237
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 238
    .line 239
    .line 240
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->a(Lcom/moviecine/movieid/util/ScrollTextView;)Z

    .line 241
    move-result v4

    .line 242
    .line 243
    if-eqz v4, :cond_4

    .line 244
    .line 245
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 246
    .line 247
    .line 248
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->m(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 249
    move-result v4

    .line 250
    goto :goto_3

    .line 251
    :cond_4
    move v4, v3

    .line 252
    .line 253
    .line 254
    :goto_3
    invoke-static {v0, v4}, Lcom/moviecine/movieid/util/ScrollTextView;->q(Lcom/moviecine/movieid/util/ScrollTextView;I)I

    .line 255
    .line 256
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 257
    .line 258
    .line 259
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->a(Lcom/moviecine/movieid/util/ScrollTextView;)Z

    .line 260
    move-result v4

    .line 261
    .line 262
    if-eqz v4, :cond_5

    .line 263
    move v4, v3

    .line 264
    goto :goto_4

    .line 265
    .line 266
    :cond_5
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 267
    .line 268
    .line 269
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->m(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 270
    move-result v4

    .line 271
    neg-int v4, v4

    .line 272
    .line 273
    .line 274
    :goto_4
    invoke-static {v0, v4}, Lcom/moviecine/movieid/util/ScrollTextView;->s(Lcom/moviecine/movieid/util/ScrollTextView;I)I

    .line 275
    .line 276
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 277
    .line 278
    .line 279
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->j(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/widget/TextView;

    .line 280
    move-result-object v0

    .line 281
    .line 282
    new-array v1, v1, [F

    .line 283
    .line 284
    iget-object v4, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 285
    .line 286
    .line 287
    invoke-static {v4}, Lcom/moviecine/movieid/util/ScrollTextView;->p(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 288
    move-result v4

    .line 289
    int-to-float v4, v4

    .line 290
    .line 291
    aput v4, v1, v3

    .line 292
    .line 293
    iget-object v3, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 294
    .line 295
    .line 296
    invoke-static {v3}, Lcom/moviecine/movieid/util/ScrollTextView;->r(Lcom/moviecine/movieid/util/ScrollTextView;)I

    .line 297
    move-result v3

    .line 298
    int-to-float v3, v3

    .line 299
    .line 300
    aput v3, v1, v2

    .line 301
    .line 302
    .line 303
    invoke-static {v0, v5, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    .line 304
    move-result-object v0

    .line 305
    .line 306
    .line 307
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 308
    move-result-object v0

    .line 309
    .line 310
    .line 311
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 312
    .line 313
    iget-object v0, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 314
    .line 315
    .line 316
    invoke-static {v0}, Lcom/moviecine/movieid/util/ScrollTextView;->g(Lcom/moviecine/movieid/util/ScrollTextView;)Landroid/os/Handler;

    .line 317
    move-result-object v0

    .line 318
    .line 319
    iget-object v1, p0, Lcom/moviecine/movieid/util/ScrollTextView$a;->b:Lcom/moviecine/movieid/util/ScrollTextView;

    .line 320
    .line 321
    .line 322
    invoke-static {v1}, Lcom/moviecine/movieid/util/ScrollTextView;->d(Lcom/moviecine/movieid/util/ScrollTextView;)Ljava/lang/Runnable;

    .line 323
    move-result-object v1

    .line 324
    .line 325
    const-wide/16 v2, 0xbb8

    .line 326
    .line 327
    .line 328
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 329
    return-void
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
