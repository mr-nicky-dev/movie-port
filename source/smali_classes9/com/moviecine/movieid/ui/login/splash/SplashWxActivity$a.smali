.class public Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;
.super Ljava/lang/Object;
.source "SplashWxActivity.java"

# interfaces
.implements Lcom/wangxiong/sdk/callBack/SplashAdCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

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
.method public onAdClick()V
    .locals 9

    .line 1
    .line 2
    const-string v0, "SplashActivity"

    .line 3
    .line 4
    .line 5
    const-string/jumbo v1, "\u5f00\u5c4f\u5e7f\u544a\u88ab\u70b9\u51fb\u4e86"

    .line 6
    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 11
    const/4 v1, 0x1

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->q(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;Z)Z

    .line 15
    .line 16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 20
    move-result-object v0

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_type()I

    .line 24
    move-result v2

    .line 25
    .line 26
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 27
    .line 28
    .line 29
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 34
    move-result v3

    .line 35
    .line 36
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 37
    .line 38
    .line 39
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->p(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)I

    .line 40
    move-result v5

    .line 41
    const/4 v1, 0x3

    .line 42
    const/4 v4, 0x1

    .line 43
    const/4 v6, 0x1

    .line 44
    const/4 v7, 0x0

    .line 45
    const/4 v8, 0x0

    .line 46
    .line 47
    .line 48
    invoke-static/range {v1 .. v8}, Lha/c;->c(IIIIIIII)V

    .line 49
    return-void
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

.method public onAdClose()V
    .locals 2

    .line 1
    .line 2
    const-string v0, "SplashActivity"

    .line 3
    .line 4
    .line 5
    const-string/jumbo v1, "\u5f00\u5c4f\u5e7f\u544a\u5173\u95ed"

    .line 6
    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 11
    const/4 v1, 0x1

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->q(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;Z)Z

    .line 15
    .line 16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->r(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)V

    .line 20
    return-void
    .line 21
    .line 22
    .line 23
.end method

.method public onAdComplete()V
    .locals 2

    .line 1
    .line 2
    const-string v0, "SplashActivity"

    .line 3
    .line 4
    .line 5
    const-string/jumbo v1, "\u5f00\u5c4f\u5e7f\u544a\u64ad\u653e\u5b8c\u6210"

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

.method public onAdFail(ILjava/lang/String;)V
    .locals 9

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
    const-string/jumbo v1, "\u5f00\u5c4f\u5e7f\u544a\u52a0\u8f7d\u5931\u8d25:"

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    const-string v1, "SplashActivity"

    .line 21
    .line 22
    .line 23
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 26
    .line 27
    .line 28
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 29
    move-result-object v0

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_type()I

    .line 33
    move-result v2

    .line 34
    .line 35
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 36
    .line 37
    .line 38
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 39
    move-result-object v0

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 43
    move-result v3

    .line 44
    .line 45
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 46
    .line 47
    .line 48
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->p(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)I

    .line 49
    move-result v5

    .line 50
    const/4 v1, 0x1

    .line 51
    const/4 v4, 0x1

    .line 52
    const/4 v6, 0x0

    .line 53
    const/4 v7, 0x0

    .line 54
    const/4 v8, 0x0

    .line 55
    .line 56
    .line 57
    invoke-static/range {v1 .. v8}, Lha/c;->c(IIIIIIII)V

    .line 58
    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    .line 64
    const-string v1, "adposition:1 Ad_source_id:"

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    iget-object v1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 70
    .line 71
    .line 72
    invoke-static {v1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 73
    move-result-object v1

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 77
    move-result v1

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    const-string v1, " +s:"

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    const-string p1, " s1:"

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    move-result-object p1

    .line 101
    .line 102
    .line 103
    invoke-static {p1}, Lha/c;->b(Ljava/lang/String;)V

    .line 104
    .line 105
    iget-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 106
    .line 107
    iget-object p2, p1, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->v:Lcom/wangxiong/sdk/callBack/SplashAdCallBack;

    .line 108
    .line 109
    if-eqz p2, :cond_0

    .line 110
    .line 111
    .line 112
    invoke-static {p1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->s(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)V

    .line 113
    :cond_0
    return-void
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

.method public onAdLoaded()V
    .locals 9

    .line 1
    .line 2
    const-string v0, "SplashActivity"

    .line 3
    .line 4
    .line 5
    const-string/jumbo v1, "\u5f00\u5c4f\u5e7f\u544a\u7f13\u5b58\u6210\u529f"

    .line 6
    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 11
    const/4 v1, 0x1

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->m(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;Z)Z

    .line 15
    .line 16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 20
    move-result-object v0

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_type()I

    .line 24
    move-result v2

    .line 25
    .line 26
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 27
    .line 28
    .line 29
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 34
    move-result v3

    .line 35
    .line 36
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 37
    .line 38
    .line 39
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->p(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)I

    .line 40
    move-result v5

    .line 41
    const/4 v1, 0x4

    .line 42
    const/4 v4, 0x1

    .line 43
    const/4 v6, 0x1

    .line 44
    const/4 v7, 0x0

    .line 45
    const/4 v8, 0x0

    .line 46
    .line 47
    .line 48
    invoke-static/range {v1 .. v8}, Lha/c;->c(IIIIIIII)V

    .line 49
    .line 50
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 51
    .line 52
    iget-object v1, v0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->v:Lcom/wangxiong/sdk/callBack/SplashAdCallBack;

    .line 53
    .line 54
    if-eqz v1, :cond_0

    .line 55
    .line 56
    iget-object v0, v0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->u:Lcom/wangxiong/sdk/view/SplashAd;

    .line 57
    .line 58
    if-eqz v0, :cond_0

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0}, Lcom/yk/e/view/MainSplashAd;->showAd()V

    .line 62
    :cond_0
    return-void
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

.method public onAdShow(Lcom/yk/e/object/AdInfo;)V
    .locals 8

    .line 1
    .line 2
    const-string p1, "SplashActivity"

    .line 3
    .line 4
    .line 5
    const-string/jumbo v0, "\u5f00\u5c4f\u5e7f\u544a\u5c55\u793a\u4e86"

    .line 6
    .line 7
    .line 8
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    const-string v0, "onShowSuccessed"

    .line 11
    .line 12
    .line 13
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    iget-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 16
    const/4 v0, 0x1

    .line 17
    .line 18
    .line 19
    invoke-static {p1, v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->m(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;Z)Z

    .line 20
    .line 21
    iget-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 22
    .line 23
    .line 24
    invoke-static {p1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->n(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Landroid/widget/RelativeLayout;

    .line 25
    move-result-object p1

    .line 26
    .line 27
    const/16 v1, 0x8

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 34
    move-result-object p1

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lcom/moviecine/movieid/db/AdNumShowDao;->getInstance()Lcom/moviecine/movieid/db/AdNumShowDao;

    .line 38
    move-result-object v1

    .line 39
    const/4 v2, 0x2

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1, v2}, Lcom/moviecine/movieid/db/AdNumShowDao;->getNum(I)I

    .line 43
    move-result v1

    .line 44
    add-int/2addr v1, v0

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, v1}, Lcom/moviecine/movieid/db/AdNumShowDao;->updateSplashTdNum(I)V

    .line 48
    .line 49
    iget-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 53
    move-result-object p1

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_type()I

    .line 57
    move-result v1

    .line 58
    .line 59
    iget-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 60
    .line 61
    .line 62
    invoke-static {p1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->o(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 63
    move-result-object p1

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;->getAd_source_id()I

    .line 67
    move-result v2

    .line 68
    .line 69
    iget-object p1, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 70
    .line 71
    .line 72
    invoke-static {p1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->p(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)I

    .line 73
    move-result v4

    .line 74
    const/4 v0, 0x2

    .line 75
    const/4 v3, 0x1

    .line 76
    const/4 v5, 0x1

    .line 77
    const/4 v6, 0x0

    .line 78
    const/4 v7, 0x0

    .line 79
    .line 80
    .line 81
    invoke-static/range {v0 .. v7}, Lha/c;->c(IIIIIIII)V

    .line 82
    return-void
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
.end method

.method public onAdSkipped()V
    .locals 2

    .line 1
    .line 2
    const-string v0, "SplashActivity"

    .line 3
    .line 4
    .line 5
    const-string/jumbo v1, "\u5f00\u5c4f\u5e7f\u544a\u8df3\u8fc7\u4e86"

    .line 6
    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 11
    const/4 v1, 0x1

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->q(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;Z)Z

    .line 15
    .line 16
    iget-object v0, p0, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity$a;->a:Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;->r(Lcom/moviecine/movieid/ui/login/splash/SplashWxActivity;)V

    .line 20
    return-void
    .line 21
    .line 22
    .line 23
.end method
