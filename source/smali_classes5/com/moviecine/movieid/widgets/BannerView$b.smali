.class public Lcom/moviecine/movieid/widgets/BannerView$b;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "BannerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/widgets/BannerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic h:Lcom/moviecine/movieid/widgets/BannerView;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/widgets/BannerView;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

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
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 1
    .line 2
    check-cast p3, Landroid/view/View;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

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
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
.end method

.method public getCount()I
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/BannerView;->b(Lcom/moviecine/movieid/widgets/BannerView;)Ljava/util/ArrayList;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 10
    move-result v0

    .line 11
    return v0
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

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 12

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/widgets/BannerView;->b(Lcom/moviecine/movieid/widgets/BannerView;)Ljava/util/ArrayList;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 10
    move-result v0

    .line 11
    rem-int/2addr p2, v0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    .line 20
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    .line 24
    const v1, 0x7f0d02cc

    .line 25
    const/4 v2, 0x0

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 29
    move-result-object v0

    .line 30
    .line 31
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 32
    .line 33
    .line 34
    invoke-static {v1}, Lcom/moviecine/movieid/widgets/BannerView;->b(Lcom/moviecine/movieid/widgets/BannerView;)Ljava/util/ArrayList;

    .line 35
    move-result-object v1

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 39
    move-result-object v1

    .line 40
    .line 41
    check-cast v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;

    .line 42
    .line 43
    .line 44
    const v2, 0x7f0a0387

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 48
    move-result-object v2

    .line 49
    .line 50
    check-cast v2, Landroid/widget/ImageView;

    .line 51
    .line 52
    .line 53
    const v3, 0x7f0a0730

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 57
    move-result-object v3

    .line 58
    move-object v9, v3

    .line 59
    .line 60
    check-cast v9, Landroid/widget/TextView;

    .line 61
    .line 62
    .line 63
    const v3, 0x7f0a03d5

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 67
    move-result-object v3

    .line 68
    .line 69
    check-cast v3, Landroid/widget/FrameLayout;

    .line 70
    .line 71
    iget-object v4, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->url:Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    invoke-static {v4}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 75
    move-result v4

    .line 76
    const/4 v10, 0x0

    .line 77
    .line 78
    const/16 v11, 0x8

    .line 79
    .line 80
    if-eqz v4, :cond_1

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    .line 87
    .line 88
    iget-object p2, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->entry:Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;

    .line 89
    .line 90
    if-eqz p2, :cond_4

    .line 91
    .line 92
    iget-object v2, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->mMtgNativeAD:Lja/b;

    .line 93
    .line 94
    if-eqz v2, :cond_0

    .line 95
    .line 96
    iget-object v1, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v1, v2, p2, v3}, Lcom/moviecine/movieid/widgets/BannerView;->f(Lja/b;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/widget/FrameLayout;)V

    .line 100
    goto :goto_2

    .line 101
    .line 102
    :cond_0
    iget-object v1, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->infomationAD:Lia/b;

    .line 103
    .line 104
    if-eqz v1, :cond_4

    .line 105
    .line 106
    iget-object v2, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 107
    .line 108
    .line 109
    invoke-static {v2, v1, p2, v3}, Lcom/moviecine/movieid/widgets/BannerView;->d(Lcom/moviecine/movieid/widgets/BannerView;Lia/b;Lcom/moviecine/movieid/netbean/AdInfoDetailEntry;Landroid/widget/FrameLayout;)V

    .line 110
    goto :goto_2

    .line 111
    .line 112
    .line 113
    :cond_1
    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    .line 117
    .line 118
    iget-object v3, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->url:Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    invoke-static {v3}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 122
    move-result v3

    .line 123
    .line 124
    if-nez v3, :cond_2

    .line 125
    .line 126
    iget-object v3, p0, Lcom/moviecine/movieid/widgets/BannerView$b;->h:Lcom/moviecine/movieid/widgets/BannerView;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 130
    move-result-object v3

    .line 131
    .line 132
    iget-object v4, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->url:Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    const v5, 0x7f0802e2

    .line 136
    .line 137
    .line 138
    const v6, 0x7f0802e2

    .line 139
    const/4 v8, 0x0

    .line 140
    move-object v7, v2

    .line 141
    .line 142
    .line 143
    invoke-static/range {v3 .. v8}, Lya/c;->c(Landroid/content/Context;Ljava/lang/String;IILandroid/widget/ImageView;Z)V

    .line 144
    goto :goto_0

    .line 145
    .line 146
    .line 147
    :cond_2
    const v3, 0x7f0802e2

    .line 148
    .line 149
    .line 150
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 151
    .line 152
    :goto_0
    iget-object v3, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->title:Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    invoke-static {v3}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 156
    move-result v3

    .line 157
    .line 158
    if-nez v3, :cond_3

    .line 159
    .line 160
    iget-object v3, v1, Lcom/moviecine/movieid/widgets/BannerView$Banner;->title:Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    .line 167
    goto :goto_1

    .line 168
    .line 169
    .line 170
    :cond_3
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    .line 171
    .line 172
    const-string v3, ""

    .line 173
    .line 174
    .line 175
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    .line 177
    :goto_1
    new-instance v3, Lcom/moviecine/movieid/widgets/BannerView$b$a;

    .line 178
    .line 179
    .line 180
    invoke-direct {v3, p0, p2, v1}, Lcom/moviecine/movieid/widgets/BannerView$b$a;-><init>(Lcom/moviecine/movieid/widgets/BannerView$b;ILcom/moviecine/movieid/widgets/BannerView$Banner;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    .line 185
    .line 186
    :cond_4
    :goto_2
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 187
    return-object v0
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

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
