.class public Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;
.super Ljava/lang/Object;
.source "SearchContentVideoActivity.java"

# interfaces
.implements Lsh/r;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->ext(Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lsh/r<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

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
.method public a(Ljava/lang/String;)V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 6
    move-result-object p1

    .line 7
    .line 8
    .line 9
    invoke-static {v0, p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->x(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 12
    .line 13
    .line 14
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->B(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 18
    .line 19
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    .line 23
    move-result-object p1

    .line 24
    .line 25
    check-cast p1, Ljava/lang/String;

    .line 26
    .line 27
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 28
    .line 29
    .line 30
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->v(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Ljava/lang/String;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    move-result p1

    .line 36
    .line 37
    if-eqz p1, :cond_0

    .line 38
    goto :goto_0

    .line 39
    .line 40
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 41
    .line 42
    .line 43
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->C(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 44
    move-result-object p1

    .line 45
    .line 46
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 47
    .line 48
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->l:Landroidx/databinding/ObservableBoolean;

    .line 49
    const/4 v0, 0x0

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 53
    .line 54
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 55
    .line 56
    .line 57
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->D(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 58
    move-result-object p1

    .line 59
    .line 60
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 61
    .line 62
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->k:Landroidx/databinding/ObservableBoolean;

    .line 63
    const/4 v0, 0x1

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableBoolean;->set(Z)V

    .line 67
    .line 68
    :goto_0
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 69
    .line 70
    .line 71
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->v(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Ljava/lang/String;

    .line 72
    move-result-object p1

    .line 73
    .line 74
    .line 75
    invoke-static {p1}, Lql/o;->b(Ljava/lang/CharSequence;)Z

    .line 76
    move-result p1

    .line 77
    .line 78
    .line 79
    const v0, 0x7f120307

    .line 80
    .line 81
    if-nez p1, :cond_2

    .line 82
    .line 83
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 84
    .line 85
    .line 86
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->E(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 87
    move-result-object p1

    .line 88
    .line 89
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 90
    .line 91
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->l:Landroidx/databinding/ObservableBoolean;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1}, Landroidx/databinding/ObservableBoolean;->get()Z

    .line 95
    move-result p1

    .line 96
    .line 97
    if-eqz p1, :cond_1

    .line 98
    .line 99
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 100
    .line 101
    .line 102
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->F(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 103
    move-result-object p1

    .line 104
    .line 105
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 106
    .line 107
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->g:Landroidx/databinding/ObservableField;

    .line 108
    .line 109
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 113
    move-result-object v1

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 117
    move-result-object v0

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 121
    goto :goto_1

    .line 122
    .line 123
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 124
    .line 125
    .line 126
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->G(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 127
    move-result-object p1

    .line 128
    .line 129
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 130
    .line 131
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->g:Landroidx/databinding/ObservableField;

    .line 132
    .line 133
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 137
    move-result-object v0

    .line 138
    .line 139
    .line 140
    const v1, 0x7f120319

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 144
    move-result-object v0

    .line 145
    .line 146
    .line 147
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 148
    .line 149
    :goto_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 150
    .line 151
    .line 152
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->H(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 153
    move-result-object p1

    .line 154
    .line 155
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 156
    .line 157
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->m:Landroidx/databinding/ObservableField;

    .line 158
    .line 159
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 160
    .line 161
    .line 162
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 163
    .line 164
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 165
    .line 166
    .line 167
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->I(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 168
    move-result-object p1

    .line 169
    .line 170
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 171
    .line 172
    iget-object v0, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 173
    .line 174
    .line 175
    invoke-static {v0}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->v(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Ljava/lang/String;

    .line 176
    move-result-object v0

    .line 177
    .line 178
    .line 179
    invoke-virtual {p1, v0}, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->F(Ljava/lang/String;)V

    .line 180
    goto :goto_2

    .line 181
    .line 182
    :cond_2
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 183
    .line 184
    .line 185
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->w(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 186
    move-result-object p1

    .line 187
    .line 188
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 189
    .line 190
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->g:Landroidx/databinding/ObservableField;

    .line 191
    .line 192
    iget-object v1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 196
    move-result-object v1

    .line 197
    .line 198
    .line 199
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 200
    move-result-object v0

    .line 201
    .line 202
    .line 203
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 204
    .line 205
    iget-object p1, p0, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->b:Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;

    .line 206
    .line 207
    .line 208
    invoke-static {p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;->y(Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 209
    move-result-object p1

    .line 210
    .line 211
    check-cast p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;

    .line 212
    .line 213
    iget-object p1, p1, Lcom/moviecine/movieid/model/SEARCHCONTENTVIDEOVIEWMODEL;->m:Landroidx/databinding/ObservableField;

    .line 214
    .line 215
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 216
    .line 217
    .line 218
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 219
    :goto_2
    return-void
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

.method public onComplete()V
    .locals 0

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 1
    .line 2
    check-cast p1, Ljava/lang/String;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/ui/homecontent/videosearch/SearchContentVideoActivity$c;->a(Ljava/lang/String;)V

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

.method public onSubscribe(Lwh/b;)V
    .locals 0

    return-void
.end method
