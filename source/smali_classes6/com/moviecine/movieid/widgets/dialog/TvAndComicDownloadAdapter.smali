.class public Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "TvAndComicDownloadAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$c;,
        Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;",
        ">;"
    }
.end annotation


# instance fields
.field public j:Landroid/content/Context;

.field public k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/VideoBean;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Landroid/view/LayoutInflater;

.field public m:Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/VideoBean;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 4
    .line 5
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 6
    .line 7
    iput-object p2, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 11
    move-result-object p1

    .line 12
    .line 13
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->l:Landroid/view/LayoutInflater;

    .line 14
    return-void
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

.method public static synthetic c(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;)Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$c;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->m:Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$c;

    .line 3
    return-object p0
    .line 4
    .line 5
    .line 6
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
.method public d(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;I)V
    .locals 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->isCheck()Z

    .line 12
    move-result v0

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/TextView;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 24
    move-result-object v1

    .line 25
    .line 26
    .line 27
    const v2, 0x7f0800b0

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 31
    move-result-object v1

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 35
    .line 36
    .line 37
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/TextView;

    .line 38
    move-result-object v0

    .line 39
    .line 40
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 44
    move-result-object v1

    .line 45
    .line 46
    .line 47
    const v2, 0x7f060082

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 51
    move-result v1

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    goto :goto_1

    .line 56
    .line 57
    :cond_0
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 58
    .line 59
    .line 60
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 61
    move-result-object v0

    .line 62
    .line 63
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->getVod_url()Ljava/lang/String;

    .line 67
    move-result-object v0

    .line 68
    .line 69
    .line 70
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 71
    move-result v0

    .line 72
    .line 73
    if-eqz v0, :cond_1

    .line 74
    .line 75
    .line 76
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/TextView;

    .line 77
    move-result-object v0

    .line 78
    .line 79
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 83
    move-result-object v1

    .line 84
    .line 85
    .line 86
    const v2, 0x7f060036

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 90
    move-result v1

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    goto :goto_0

    .line 95
    .line 96
    .line 97
    :cond_1
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/TextView;

    .line 98
    move-result-object v0

    .line 99
    .line 100
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 104
    move-result-object v1

    .line 105
    .line 106
    .line 107
    const v2, 0x7f060070

    .line 108
    .line 109
    .line 110
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 111
    move-result v1

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    .line 116
    .line 117
    :goto_0
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/TextView;

    .line 118
    move-result-object v0

    .line 119
    .line 120
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 124
    move-result-object v1

    .line 125
    .line 126
    .line 127
    const v2, 0x7f0800af

    .line 128
    .line 129
    .line 130
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 131
    move-result-object v1

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 135
    .line 136
    :goto_1
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 137
    .line 138
    .line 139
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 140
    move-result-object v0

    .line 141
    .line 142
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 143
    .line 144
    .line 145
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->isDownload()Z

    .line 146
    move-result v0

    .line 147
    .line 148
    if-eqz v0, :cond_3

    .line 149
    .line 150
    .line 151
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/ImageView;

    .line 152
    move-result-object v0

    .line 153
    const/4 v1, 0x0

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 157
    .line 158
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 159
    .line 160
    .line 161
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 162
    move-result-object v0

    .line 163
    .line 164
    check-cast v0, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/VideoBean;->isCompleteDownload()Z

    .line 168
    move-result v0

    .line 169
    .line 170
    if-eqz v0, :cond_2

    .line 171
    .line 172
    .line 173
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/ImageView;

    .line 174
    move-result-object v0

    .line 175
    .line 176
    .line 177
    const v1, 0x7f0802ec

    .line 178
    .line 179
    .line 180
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 181
    goto :goto_2

    .line 182
    .line 183
    :cond_2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->j:Landroid/content/Context;

    .line 184
    .line 185
    .line 186
    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    .line 187
    move-result-object v0

    .line 188
    .line 189
    .line 190
    const v1, 0x7f0802f4

    .line 191
    .line 192
    .line 193
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 194
    move-result-object v1

    .line 195
    .line 196
    .line 197
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    .line 198
    move-result-object v0

    .line 199
    .line 200
    .line 201
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/ImageView;

    .line 202
    move-result-object v1

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 206
    goto :goto_2

    .line 207
    .line 208
    .line 209
    :cond_3
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/ImageView;

    .line 210
    move-result-object v0

    .line 211
    .line 212
    const/16 v1, 0x8

    .line 213
    .line 214
    .line 215
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 216
    .line 217
    .line 218
    :goto_2
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/TextView;

    .line 219
    move-result-object v0

    .line 220
    .line 221
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 222
    .line 223
    .line 224
    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 225
    move-result-object v1

    .line 226
    .line 227
    check-cast v1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v1}, Lcom/moviecine/movieid/netbean/VideoBean;->getTitle()Ljava/lang/String;

    .line 231
    move-result-object v1

    .line 232
    .line 233
    .line 234
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    .line 236
    .line 237
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;->d(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)Landroid/widget/RelativeLayout;

    .line 238
    move-result-object v0

    .line 239
    .line 240
    new-instance v1, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$a;

    .line 241
    .line 242
    .line 243
    invoke-direct {v1, p0, p2, p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$a;-><init>(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;ILcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    return-void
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

.method public e(Landroid/view/ViewGroup;I)Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;
    .locals 3

    .line 1
    .line 2
    new-instance p2, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;

    .line 3
    .line 4
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->l:Landroid/view/LayoutInflater;

    .line 5
    .line 6
    .line 7
    const v1, 0x7f0d018a

    .line 8
    const/4 v2, 0x0

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 12
    move-result-object p1

    .line 13
    .line 14
    .line 15
    invoke-direct {p2, p0, p1}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;-><init>(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;Landroid/view/View;)V

    .line 16
    return-object p2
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

.method public f(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$c;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->m:Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$c;

    .line 3
    return-void
    .line 4
    .line 5
    .line 6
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

.method public g(Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/VideoBean;",
            ">;I)V"
        }
    .end annotation

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 3
    const/4 v0, 0x0

    .line 4
    move v1, v0

    .line 5
    .line 6
    .line 7
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 8
    move-result v2

    .line 9
    .line 10
    if-ge v1, v2, :cond_1

    .line 11
    .line 12
    if-ne p2, v1, :cond_0

    .line 13
    .line 14
    .line 15
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 16
    move-result-object v2

    .line 17
    .line 18
    check-cast v2, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 19
    const/4 v3, 0x1

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2, v3}, Lcom/moviecine/movieid/netbean/VideoBean;->setCheck(Z)V

    .line 23
    goto :goto_1

    .line 24
    .line 25
    .line 26
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 27
    move-result-object v2

    .line 28
    .line 29
    check-cast v2, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2, v0}, Lcom/moviecine/movieid/netbean/VideoBean;->setCheck(Z)V

    .line 33
    .line 34
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 35
    goto :goto_0

    .line 36
    .line 37
    .line 38
    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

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
.end method

.method public getItemCount()I
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 6
    move-result v0

    .line 7
    return v0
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
.end method

.method public h(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/VideoBean;",
            ">;I)V"
        }
    .end annotation

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 3
    .line 4
    .line 5
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    check-cast p1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 9
    const/4 p2, 0x0

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/netbean/VideoBean;->setDownload(Z)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 16
    return-void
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

.method public i(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/netbean/VideoBean;",
            ">;I)V"
        }
    .end annotation

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->k:Ljava/util/List;

    .line 3
    .line 4
    .line 5
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    check-cast p1, Lcom/moviecine/movieid/netbean/VideoBean;

    .line 9
    const/4 p2, 0x1

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, p2}, Lcom/moviecine/movieid/netbean/VideoBean;->setDownload(Z)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 16
    return-void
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

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 1
    .line 2
    check-cast p1, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->d(Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;I)V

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

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter;->e(Landroid/view/ViewGroup;I)Lcom/moviecine/movieid/widgets/dialog/TvAndComicDownloadAdapter$b;

    .line 4
    move-result-object p1

    .line 5
    return-object p1
    .line 6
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
