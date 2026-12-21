.class public Lcom/moviecine/movieid/widgets/dialog/c$c;
.super Ljava/lang/Object;
.source "VideoDetailLandFeedbackPop.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/c;-><init>(Landroid/content/Context;Lcom/moviecine/movieid/netbean/RecommandVideosEntity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/widgets/dialog/c;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/c;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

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
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 3
    .line 4
    .line 5
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/c;->a(Lcom/moviecine/movieid/widgets/dialog/c;)Ljava/util/List;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    .line 9
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 10
    move-result p1

    .line 11
    .line 12
    if-lez p1, :cond_1

    .line 13
    .line 14
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/c;->a(Lcom/moviecine/movieid/widgets/dialog/c;)Ljava/util/List;

    .line 18
    move-result-object p1

    .line 19
    .line 20
    .line 21
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 22
    move-result-object p1

    .line 23
    .line 24
    .line 25
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    move-result v0

    .line 27
    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    .line 31
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    move-result-object v0

    .line 33
    .line 34
    check-cast v0, Lcom/moviecine/movieid/netbean/VodFeedbackEntry;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VodFeedbackEntry;->isCheck()Z

    .line 38
    move-result v1

    .line 39
    .line 40
    if-eqz v1, :cond_0

    .line 41
    .line 42
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VodFeedbackEntry;->getTitle()Ljava/lang/String;

    .line 46
    move-result-object v0

    .line 47
    .line 48
    .line 49
    invoke-static {v1, v0}, Lcom/moviecine/movieid/widgets/dialog/c;->e(Lcom/moviecine/movieid/widgets/dialog/c;Ljava/lang/String;)Ljava/lang/String;

    .line 50
    goto :goto_0

    .line 51
    .line 52
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 53
    .line 54
    .line 55
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/c;->d(Lcom/moviecine/movieid/widgets/dialog/c;)Ljava/lang/String;

    .line 56
    move-result-object p1

    .line 57
    .line 58
    .line 59
    invoke-static {p1}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 60
    move-result p1

    .line 61
    .line 62
    if-eqz p1, :cond_2

    .line 63
    .line 64
    .line 65
    const-string/jumbo p1, "\u8bf7\u9009\u62e9\u6807\u7b7e"

    .line 66
    .line 67
    .line 68
    invoke-static {p1}, Lql/p;->b(Ljava/lang/CharSequence;)V

    .line 69
    return-void

    .line 70
    .line 71
    :cond_2
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 72
    .line 73
    .line 74
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/c;->h(Lcom/moviecine/movieid/widgets/dialog/c;)Landroid/widget/EditText;

    .line 75
    move-result-object v0

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 79
    move-result-object v0

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 83
    move-result-object v0

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 87
    move-result-object v0

    .line 88
    .line 89
    .line 90
    invoke-static {p1, v0}, Lcom/moviecine/movieid/widgets/dialog/c;->g(Lcom/moviecine/movieid/widgets/dialog/c;Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 93
    .line 94
    .line 95
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/c;->i(Lcom/moviecine/movieid/widgets/dialog/c;)Lcom/moviecine/movieid/widgets/dialog/c$d;

    .line 96
    move-result-object p1

    .line 97
    .line 98
    if-eqz p1, :cond_3

    .line 99
    .line 100
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 101
    .line 102
    .line 103
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/c;->i(Lcom/moviecine/movieid/widgets/dialog/c;)Lcom/moviecine/movieid/widgets/dialog/c$d;

    .line 104
    move-result-object p1

    .line 105
    .line 106
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 107
    .line 108
    .line 109
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/c;->d(Lcom/moviecine/movieid/widgets/dialog/c;)Ljava/lang/String;

    .line 110
    move-result-object v0

    .line 111
    .line 112
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/c$c;->b:Lcom/moviecine/movieid/widgets/dialog/c;

    .line 113
    .line 114
    .line 115
    invoke-static {v1}, Lcom/moviecine/movieid/widgets/dialog/c;->f(Lcom/moviecine/movieid/widgets/dialog/c;)Ljava/lang/String;

    .line 116
    move-result-object v1

    .line 117
    .line 118
    .line 119
    invoke-interface {p1, v0, v1}, Lcom/moviecine/movieid/widgets/dialog/c$d;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    :cond_3
    return-void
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
