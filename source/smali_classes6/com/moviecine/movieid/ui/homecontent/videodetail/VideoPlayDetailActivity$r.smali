.class public Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;
.super Ljava/lang/Object;
.source "VideoPlayDetailActivity.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->LeLinkHorizalPop()V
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
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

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
.method public a(Lx/l;Lgn/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lx/l;",
            "Lgn/a<",
            "***>;)V"
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_3

    .line 9
    .line 10
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 18
    move-result v0

    .line 19
    .line 20
    if-lez v0, :cond_3

    .line 21
    .line 22
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 23
    .line 24
    .line 25
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->X0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;

    .line 26
    move-result-object v0

    .line 27
    .line 28
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 29
    .line 30
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 31
    .line 32
    if-eqz v0, :cond_0

    .line 33
    .line 34
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 35
    .line 36
    .line 37
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->Z0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;

    .line 38
    move-result-object v0

    .line 39
    .line 40
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 41
    .line 42
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 43
    const/4 v1, 0x0

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setLeLinkState(I)V

    .line 47
    .line 48
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 49
    .line 50
    .line 51
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 52
    move-result-object v0

    .line 53
    .line 54
    if-eqz v0, :cond_1

    .line 55
    .line 56
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 57
    .line 58
    .line 59
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 60
    move-result-object v0

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Lt/a;->O()V

    .line 64
    .line 65
    :cond_1
    if-eqz p1, :cond_2

    .line 66
    .line 67
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 68
    .line 69
    .line 70
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->U0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/TextView;

    .line 71
    move-result-object v0

    .line 72
    .line 73
    .line 74
    invoke-virtual {p2}, Lgn/a;->m()Lgn/b;

    .line 75
    move-result-object p2

    .line 76
    .line 77
    .line 78
    invoke-virtual {p2}, Lgn/b;->d()Ljava/lang/String;

    .line 79
    move-result-object p2

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    .line 84
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 85
    .line 86
    .line 87
    invoke-static {p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->V0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/TextView;

    .line 88
    move-result-object p2

    .line 89
    .line 90
    .line 91
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 92
    move-result-object v0

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 96
    move-result-object v0

    .line 97
    .line 98
    .line 99
    const v1, 0x7f12026e

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 103
    move-result-object v0

    .line 104
    .line 105
    .line 106
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    .line 108
    :cond_2
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 109
    .line 110
    .line 111
    invoke-static {p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 112
    move-result-object p2

    .line 113
    .line 114
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 115
    .line 116
    .line 117
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 118
    move-result v0

    .line 119
    .line 120
    .line 121
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 122
    move-result-object p2

    .line 123
    .line 124
    check-cast p2, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 125
    .line 126
    .line 127
    invoke-virtual {p2}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 128
    move-result-object p2

    .line 129
    .line 130
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getip()Ljava/lang/String;

    .line 134
    move-result-object v0

    .line 135
    .line 136
    const-string v1, "127.0.0.1"

    .line 137
    .line 138
    .line 139
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 140
    move-result-object p2

    .line 141
    .line 142
    const-string v0, "setasetaseta"

    .line 143
    .line 144
    .line 145
    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    .line 147
    new-instance v0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r$a;

    .line 148
    .line 149
    .line 150
    invoke-direct {v0, p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$r;Lx/l;)V

    .line 151
    .line 152
    const-string v1, "11"

    .line 153
    .line 154
    .line 155
    invoke-interface {p1, p2, v1, v0}, Lx/b;->b(Ljava/lang/String;Ljava/lang/String;Lx/p;)V

    .line 156
    :cond_3
    return-void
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
