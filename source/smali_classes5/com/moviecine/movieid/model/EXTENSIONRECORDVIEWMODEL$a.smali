.class public Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;
.super Ljava/lang/Object;
.source "EXTENSIONRECORDVIEWMODEL.java"

# interfaces
.implements Lsh/u;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->r()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lsh/u<",
        "Lme/goldze/mvvmhabit/http/BaseResponse<",
        "Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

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
.method public a(Lme/goldze/mvvmhabit/http/BaseResponse;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/goldze/mvvmhabit/http/BaseResponse<",
            "Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;",
            ">;)V"
        }
    .end annotation

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->c()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->isOk()Z

    .line 9
    move-result v0

    .line 10
    .line 11
    if-eqz v0, :cond_2

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 15
    move-result-object v0

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    check-cast v0, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;->getInvited_list()Ljava/util/List;

    .line 27
    move-result-object v0

    .line 28
    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 33
    move-result-object v0

    .line 34
    .line 35
    check-cast v0, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;->getInvited_list()Ljava/util/List;

    .line 39
    move-result-object v0

    .line 40
    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 43
    move-result v0

    .line 44
    .line 45
    if-lez v0, :cond_0

    .line 46
    .line 47
    iget-object v0, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 48
    .line 49
    iget-object v0, v0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 50
    .line 51
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 55
    .line 56
    iget-object v0, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 57
    .line 58
    iget-object v0, v0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 62
    .line 63
    iget-object v0, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/http/BaseResponse;->getResult()Ljava/lang/Object;

    .line 67
    move-result-object p1

    .line 68
    .line 69
    check-cast p1, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1}, Lcom/moviecine/movieid/netbean/ExtensionRecordEntry;->getInvited_list()Ljava/util/List;

    .line 73
    move-result-object p1

    .line 74
    .line 75
    .line 76
    invoke-virtual {v0, p1}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->p(Ljava/util/List;)V

    .line 77
    goto :goto_0

    .line 78
    .line 79
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 80
    .line 81
    iget-object p1, p1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 82
    .line 83
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 87
    .line 88
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 89
    .line 90
    iget-object p1, p1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 91
    .line 92
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 96
    goto :goto_0

    .line 97
    .line 98
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 99
    .line 100
    iget-object p1, p1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 101
    .line 102
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 106
    .line 107
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 108
    .line 109
    iget-object p1, p1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 110
    .line 111
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 115
    :cond_2
    :goto_0
    return-void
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

.method public onError(Ljava/lang/Throwable;)V
    .locals 1

    .line 1
    .line 2
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1}, Lme/goldze/mvvmhabit/base/BaseViewModel;->c()V

    .line 6
    .line 7
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 8
    .line 9
    iget-object p1, p1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->p:Landroidx/databinding/ObservableField;

    .line 10
    .line 11
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 15
    .line 16
    iget-object p1, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 17
    .line 18
    iget-object p1, p1, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 19
    .line 20
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 24
    return-void
    .line 25
    .line 26
.end method

.method public onSubscribe(Lwh/b;)V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->b:Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;

    .line 3
    .line 4
    .line 5
    invoke-static {v0, p1}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;->o(Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL;Lwh/b;)V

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

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1
    .line 2
    check-cast p1, Lme/goldze/mvvmhabit/http/BaseResponse;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/moviecine/movieid/model/EXTENSIONRECORDVIEWMODEL$a;->a(Lme/goldze/mvvmhabit/http/BaseResponse;)V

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
