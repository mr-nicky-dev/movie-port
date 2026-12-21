.class public Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;
.super Lcom/bumptech/glide/request/target/SimpleTarget;
.source "SimpleShareDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/SimpleTarget<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Lcom/bumptech/glide/request/target/SimpleTarget;-><init>()V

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
.method public a(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 2
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/request/transition/Transition;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lcom/bumptech/glide/request/transition/Transition<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    iget-object p2, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 3
    .line 4
    .line 5
    invoke-static {p2, p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->c(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 6
    .line 7
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 8
    const/4 p2, 0x1

    .line 9
    .line 10
    .line 11
    invoke-static {p1, p2}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->d(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;Z)Z

    .line 12
    .line 13
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 14
    .line 15
    .line 16
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->e(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Z

    .line 17
    move-result p1

    .line 18
    .line 19
    if-eqz p1, :cond_2

    .line 20
    .line 21
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 22
    .line 23
    .line 24
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->f(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Lwa/d;

    .line 25
    move-result-object p1

    .line 26
    .line 27
    if-eqz p1, :cond_2

    .line 28
    .line 29
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 30
    .line 31
    .line 32
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->f(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Lwa/d;

    .line 33
    move-result-object p1

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 37
    move-result p1

    .line 38
    .line 39
    if-eqz p1, :cond_2

    .line 40
    .line 41
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 42
    .line 43
    .line 44
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->f(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Lwa/d;

    .line 45
    move-result-object p1

    .line 46
    .line 47
    iget-object p1, p1, Lwa/d;->d:Landroid/graphics/drawable/AnimationDrawable;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 51
    .line 52
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 53
    .line 54
    .line 55
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->f(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Lwa/d;

    .line 56
    move-result-object p1

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 60
    .line 61
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 62
    .line 63
    .line 64
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->g(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Z

    .line 65
    move-result p1

    .line 66
    .line 67
    if-eqz p1, :cond_0

    .line 68
    .line 69
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 70
    .line 71
    .line 72
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->h(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/content/Context;

    .line 73
    move-result-object p1

    .line 74
    .line 75
    iget-object p2, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 76
    .line 77
    .line 78
    invoke-static {p2}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->b(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/graphics/Bitmap;

    .line 79
    move-result-object p2

    .line 80
    .line 81
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 82
    .line 83
    .line 84
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->i(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/graphics/Bitmap;

    .line 85
    move-result-object v0

    .line 86
    .line 87
    .line 88
    invoke-static {p2, v0}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->m(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 89
    move-result-object p2

    .line 90
    const/4 v0, 0x2

    .line 91
    .line 92
    .line 93
    invoke-static {p1, p2, v0}, Lha/e0;->d(Landroid/content/Context;Landroid/graphics/Bitmap;I)V

    .line 94
    goto :goto_0

    .line 95
    .line 96
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 97
    .line 98
    .line 99
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->j(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Z

    .line 100
    move-result p1

    .line 101
    .line 102
    if-eqz p1, :cond_1

    .line 103
    .line 104
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 105
    .line 106
    .line 107
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->h(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/content/Context;

    .line 108
    move-result-object p1

    .line 109
    .line 110
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 111
    .line 112
    .line 113
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->b(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/graphics/Bitmap;

    .line 114
    move-result-object v0

    .line 115
    .line 116
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 117
    .line 118
    .line 119
    invoke-static {v1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->i(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/graphics/Bitmap;

    .line 120
    move-result-object v1

    .line 121
    .line 122
    .line 123
    invoke-static {v0, v1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->m(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 124
    move-result-object v0

    .line 125
    .line 126
    .line 127
    invoke-static {p1, v0, p2}, Lha/e0;->d(Landroid/content/Context;Landroid/graphics/Bitmap;I)V

    .line 128
    goto :goto_0

    .line 129
    .line 130
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 131
    .line 132
    .line 133
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->k(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Z

    .line 134
    move-result p1

    .line 135
    .line 136
    if-eqz p1, :cond_2

    .line 137
    .line 138
    iget-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 139
    .line 140
    .line 141
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->l(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/app/Activity;

    .line 142
    move-result-object p1

    .line 143
    .line 144
    iget-object p2, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 145
    .line 146
    .line 147
    invoke-static {p2}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->b(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/graphics/Bitmap;

    .line 148
    move-result-object p2

    .line 149
    .line 150
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->b:Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;

    .line 151
    .line 152
    .line 153
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->i(Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;)Landroid/graphics/Bitmap;

    .line 154
    move-result-object v0

    .line 155
    .line 156
    .line 157
    invoke-static {p2, v0}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog;->m(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 158
    move-result-object p2

    .line 159
    .line 160
    .line 161
    invoke-static {p1, p2}, Lha/o;->c(Landroid/app/Activity;Landroid/graphics/Bitmap;)V

    .line 162
    .line 163
    .line 164
    :cond_2
    :goto_0
    const-string/jumbo p1, "wangyi"

    .line 165
    .line 166
    .line 167
    const-string/jumbo p2, "\u52a0\u8f7d\u5b8c\u62101"

    .line 168
    .line 169
    .line 170
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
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
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/request/transition/Transition;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 1
    .line 2
    check-cast p1, Landroid/graphics/Bitmap;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lcom/moviecine/movieid/widgets/dialog/SimpleShareDialog$a;->a(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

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
