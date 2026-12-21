.class public Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;
.super Ljava/lang/Object;
.source "VideoPlayDetailActivity.java"

# interfaces
.implements Lcom/moviecine/movieid/widgets/dialog/ClingDeviceDialog$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->LelinkPop()V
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
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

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
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 3
    .line 4
    .line 5
    invoke-static {v0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->N0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;Lx/l;)Lx/l;

    .line 6
    .line 7
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 8
    .line 9
    .line 10
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    if-eqz v0, :cond_3

    .line 14
    .line 15
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 16
    .line 17
    .line 18
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 19
    move-result-object v0

    .line 20
    .line 21
    .line 22
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 23
    move-result v0

    .line 24
    .line 25
    if-lez v0, :cond_3

    .line 26
    .line 27
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 28
    .line 29
    .line 30
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->S0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 34
    .line 35
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 36
    .line 37
    if-eqz v0, :cond_0

    .line 38
    .line 39
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 40
    .line 41
    .line 42
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->T0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroidx/databinding/ViewDataBinding;

    .line 43
    move-result-object v0

    .line 44
    .line 45
    check-cast v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;

    .line 46
    .line 47
    iget-object v0, v0, Lcom/moviecine/movieid/databinding/ActivityVideoPlayDetailBinding;->b:Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;

    .line 48
    const/4 v1, 0x0

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v1}, Lchuangyuan/ycj/videolibrary/widget/VideoPlayerView;->setLeLinkState(I)V

    .line 52
    .line 53
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 54
    .line 55
    .line 56
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 57
    move-result-object v0

    .line 58
    .line 59
    if-eqz v0, :cond_1

    .line 60
    .line 61
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 62
    .line 63
    .line 64
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->e1(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lt/a;

    .line 65
    move-result-object v0

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, Lt/a;->O()V

    .line 69
    .line 70
    :cond_1
    if-eqz p1, :cond_2

    .line 71
    .line 72
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 73
    .line 74
    .line 75
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->U0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/TextView;

    .line 76
    move-result-object v0

    .line 77
    .line 78
    .line 79
    invoke-virtual {p2}, Lgn/a;->m()Lgn/b;

    .line 80
    move-result-object p2

    .line 81
    .line 82
    .line 83
    invoke-virtual {p2}, Lgn/b;->d()Ljava/lang/String;

    .line 84
    move-result-object p2

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    .line 89
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 90
    .line 91
    .line 92
    invoke-static {p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->V0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Landroid/widget/TextView;

    .line 93
    move-result-object p2

    .line 94
    .line 95
    .line 96
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 97
    move-result-object v0

    .line 98
    .line 99
    .line 100
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 101
    move-result-object v0

    .line 102
    .line 103
    .line 104
    const v1, 0x7f12026e

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 108
    move-result-object v0

    .line 109
    .line 110
    .line 111
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    .line 113
    :cond_2
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 114
    .line 115
    .line 116
    invoke-static {p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 117
    move-result-object p2

    .line 118
    .line 119
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 120
    .line 121
    .line 122
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 123
    move-result v0

    .line 124
    .line 125
    .line 126
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 127
    move-result-object p2

    .line 128
    .line 129
    check-cast p2, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 130
    .line 131
    .line 132
    invoke-virtual {p2}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 133
    move-result-object p2

    .line 134
    .line 135
    const-string v0, "setasetaseta"

    .line 136
    .line 137
    .line 138
    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    .line 140
    iget-object p2, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 141
    .line 142
    .line 143
    invoke-static {p2}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->v0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Ljava/util/List;

    .line 144
    move-result-object p2

    .line 145
    .line 146
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 147
    .line 148
    .line 149
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->w0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)I

    .line 150
    move-result v0

    .line 151
    .line 152
    .line 153
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 154
    move-result-object p2

    .line 155
    .line 156
    check-cast p2, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 157
    .line 158
    .line 159
    invoke-virtual {p2}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 160
    move-result-object p2

    .line 161
    .line 162
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->getip()Ljava/lang/String;

    .line 166
    move-result-object v0

    .line 167
    .line 168
    const-string v1, "127.0.0.1"

    .line 169
    .line 170
    .line 171
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 172
    move-result-object p2

    .line 173
    .line 174
    const-string v0, "setasetasetb"

    .line 175
    .line 176
    .line 177
    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    .line 179
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;->a:Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;

    .line 180
    .line 181
    .line 182
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;->W0(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity;)Lcom/moviecine/movieid/netbean/RecommandVideosEntity;

    .line 183
    move-result-object v0

    .line 184
    .line 185
    .line 186
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/RecommandVideosEntity;->getVod_name()Ljava/lang/String;

    .line 187
    move-result-object v0

    .line 188
    .line 189
    new-instance v1, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q$a;

    .line 190
    .line 191
    .line 192
    invoke-direct {v1, p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q$a;-><init>(Lcom/moviecine/movieid/ui/homecontent/videodetail/VideoPlayDetailActivity$q;Lx/l;)V

    .line 193
    .line 194
    .line 195
    invoke-interface {p1, p2, v0, v1}, Lx/b;->b(Ljava/lang/String;Ljava/lang/String;Lx/p;)V

    .line 196
    :cond_3
    return-void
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
