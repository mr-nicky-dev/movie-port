.class public Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "TvAndComicLandDownnloadAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$c;,
        Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;",
        ">;"
    }
.end annotation


# instance fields
.field public j:Landroid/content/Context;

.field public k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Landroid/view/LayoutInflater;

.field public m:Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 4
    .line 5
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->j:Landroid/content/Context;

    .line 6
    .line 7
    iput-object p2, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->k:Ljava/util/List;

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 11
    move-result-object p1

    .line 12
    .line 13
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->l:Landroid/view/LayoutInflater;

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

.method public static synthetic c(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;)Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$c;
    .locals 0

    .line 1
    .line 2
    iget-object p0, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->m:Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$c;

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
.method public d(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;I)V
    .locals 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->k:Ljava/util/List;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    check-cast v0, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;->isCheck()Z

    .line 12
    move-result v0

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/TextView;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->j:Landroid/content/Context;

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
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/TextView;

    .line 38
    move-result-object v0

    .line 39
    .line 40
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->j:Landroid/content/Context;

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
    .line 56
    .line 57
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/ImageView;

    .line 58
    move-result-object v0

    .line 59
    const/4 v1, 0x0

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 63
    .line 64
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->j:Landroid/content/Context;

    .line 65
    .line 66
    .line 67
    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    .line 68
    move-result-object v0

    .line 69
    .line 70
    .line 71
    const v1, 0x7f0802f5

    .line 72
    .line 73
    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 75
    move-result-object v1

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    .line 79
    move-result-object v0

    .line 80
    .line 81
    .line 82
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/ImageView;

    .line 83
    move-result-object v1

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 87
    goto :goto_0

    .line 88
    .line 89
    .line 90
    :cond_0
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/TextView;

    .line 91
    move-result-object v0

    .line 92
    .line 93
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->j:Landroid/content/Context;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 97
    move-result-object v1

    .line 98
    .line 99
    .line 100
    const v2, 0x7f0800c6

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 104
    move-result-object v1

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    .line 109
    .line 110
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/TextView;

    .line 111
    move-result-object v0

    .line 112
    .line 113
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->j:Landroid/content/Context;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 117
    move-result-object v1

    .line 118
    .line 119
    .line 120
    const v2, 0x7f0600a1

    .line 121
    .line 122
    .line 123
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 124
    move-result v1

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    .line 129
    .line 130
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->c(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/ImageView;

    .line 131
    move-result-object v0

    .line 132
    .line 133
    const/16 v1, 0x8

    .line 134
    .line 135
    .line 136
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 137
    .line 138
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    .line 143
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->k:Ljava/util/List;

    .line 144
    .line 145
    .line 146
    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 147
    move-result-object v1

    .line 148
    .line 149
    check-cast v1, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1}, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;->getCollection()I

    .line 153
    move-result v1

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    const-string v1, ""

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 165
    move-result-object v0

    .line 166
    .line 167
    .line 168
    invoke-static {v0}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 169
    move-result v0

    .line 170
    .line 171
    if-nez v0, :cond_1

    .line 172
    .line 173
    .line 174
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->b(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/TextView;

    .line 175
    move-result-object v0

    .line 176
    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 181
    .line 182
    iget-object v3, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->k:Ljava/util/List;

    .line 183
    .line 184
    .line 185
    invoke-interface {v3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 186
    move-result-object v3

    .line 187
    .line 188
    check-cast v3, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;

    .line 189
    .line 190
    .line 191
    invoke-virtual {v3}, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;->getCollection()I

    .line 192
    move-result v3

    .line 193
    .line 194
    .line 195
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    move-result-object v1

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    .line 207
    .line 208
    :cond_1
    invoke-static {p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;->d(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;)Landroid/widget/RelativeLayout;

    .line 209
    move-result-object p1

    .line 210
    .line 211
    new-instance v0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$a;

    .line 212
    .line 213
    .line 214
    invoke-direct {v0, p0, p2}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$a;-><init>(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;I)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    return-void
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

.method public e(Landroid/view/ViewGroup;I)Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;
    .locals 3

    .line 1
    .line 2
    new-instance p2, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;

    .line 3
    .line 4
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->l:Landroid/view/LayoutInflater;

    .line 5
    .line 6
    .line 7
    const v1, 0x7f0d0186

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
    invoke-direct {p2, p0, p1}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;-><init>(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;Landroid/view/View;)V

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

.method public f(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$c;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->m:Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$c;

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
            "Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;",
            ">;I)V"
        }
    .end annotation

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->k:Ljava/util/List;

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
    check-cast v2, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;

    .line 19
    const/4 v3, 0x1

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2, v3}, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;->setCheck(Z)V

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
    check-cast v2, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2, v0}, Lcom/moviecine/movieid/dbtable/VideoDownloadEntity;->setCheck(Z)V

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
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->k:Ljava/util/List;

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

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 1
    .line 2
    check-cast p1, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->d(Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;I)V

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
    invoke-virtual {p0, p1, p2}, Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter;->e(Landroid/view/ViewGroup;I)Lcom/moviecine/movieid/widgets/dialog/downloadcomplete/TvAndComicLandDownnloadAdapter$b;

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
