.class public Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;
.super Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel;
.source "SETTINGVIEWMODEL.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel<",
        "Ld9/a;",
        ">;"
    }
.end annotation


# instance fields
.field public A:Lel/b;

.field public B:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public C:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public D:Lel/b;

.field public E:Lel/b;

.field public F:Lel/b;

.field public G:Lel/b;

.field public o:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public p:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public r:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public s:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public t:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public u:Landroidx/databinding/ObservableField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/databinding/ObservableField<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public v:Lel/b;

.field public w:Lel/b;

.field public x:Lel/b;

.field public y:Lel/b;

.field public z:Lel/b;


# direct methods
.method public constructor <init>(Landroid/app/Application;Ld9/a;)V
    .locals 4
    .param p1    # Landroid/app/Application;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel;-><init>(Landroid/app/Application;Lil/a;)V

    .line 4
    .line 5
    new-instance p2, Landroidx/databinding/ObservableField;

    .line 6
    .line 7
    .line 8
    invoke-direct {p2}, Landroidx/databinding/ObservableField;-><init>()V

    .line 9
    .line 10
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 11
    .line 12
    new-instance p2, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 13
    .line 14
    .line 15
    invoke-direct {p2}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 16
    .line 17
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->p:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 18
    .line 19
    new-instance p2, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 20
    .line 21
    .line 22
    invoke-direct {p2}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 23
    .line 24
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 25
    .line 26
    new-instance p2, Landroidx/databinding/ObservableField;

    .line 27
    .line 28
    .line 29
    invoke-direct {p2}, Landroidx/databinding/ObservableField;-><init>()V

    .line 30
    .line 31
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->r:Landroidx/databinding/ObservableField;

    .line 32
    .line 33
    new-instance p2, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 34
    .line 35
    .line 36
    invoke-direct {p2}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 37
    .line 38
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->s:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 39
    .line 40
    new-instance p2, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 41
    .line 42
    .line 43
    invoke-direct {p2}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 44
    .line 45
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->t:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 46
    .line 47
    new-instance p2, Landroidx/databinding/ObservableField;

    .line 48
    .line 49
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 50
    .line 51
    .line 52
    invoke-direct {p2, v0}, Landroidx/databinding/ObservableField;-><init>(Ljava/lang/Object;)V

    .line 53
    .line 54
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->u:Landroidx/databinding/ObservableField;

    .line 55
    .line 56
    new-instance p2, Lel/b;

    .line 57
    .line 58
    new-instance v1, Lm9/z4;

    .line 59
    .line 60
    .line 61
    invoke-direct {v1, p0}, Lm9/z4;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 62
    .line 63
    .line 64
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 65
    .line 66
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->v:Lel/b;

    .line 67
    .line 68
    new-instance p2, Lel/b;

    .line 69
    .line 70
    new-instance v1, Lm9/a5;

    .line 71
    .line 72
    .line 73
    invoke-direct {v1, p0}, Lm9/a5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 74
    .line 75
    .line 76
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 77
    .line 78
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->w:Lel/b;

    .line 79
    .line 80
    new-instance p2, Lel/b;

    .line 81
    .line 82
    new-instance v1, Lm9/b5;

    .line 83
    .line 84
    .line 85
    invoke-direct {v1, p0}, Lm9/b5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 86
    .line 87
    .line 88
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 89
    .line 90
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->x:Lel/b;

    .line 91
    .line 92
    new-instance p2, Lel/b;

    .line 93
    .line 94
    new-instance v1, Lm9/c5;

    .line 95
    .line 96
    .line 97
    invoke-direct {v1, p0}, Lm9/c5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 98
    .line 99
    .line 100
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 101
    .line 102
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->y:Lel/b;

    .line 103
    .line 104
    new-instance p2, Lel/b;

    .line 105
    .line 106
    new-instance v1, Lm9/d5;

    .line 107
    .line 108
    .line 109
    invoke-direct {v1, p0}, Lm9/d5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 110
    .line 111
    .line 112
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 113
    .line 114
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->z:Lel/b;

    .line 115
    .line 116
    new-instance p2, Lel/b;

    .line 117
    .line 118
    new-instance v1, Lm9/e5;

    .line 119
    .line 120
    .line 121
    invoke-direct {v1, p0}, Lm9/e5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 122
    .line 123
    .line 124
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 125
    .line 126
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->A:Lel/b;

    .line 127
    .line 128
    new-instance p2, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 129
    .line 130
    .line 131
    invoke-direct {p2}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 132
    .line 133
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->B:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 134
    .line 135
    new-instance p2, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 136
    .line 137
    .line 138
    invoke-direct {p2}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;-><init>()V

    .line 139
    .line 140
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->C:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 141
    .line 142
    new-instance p2, Lel/b;

    .line 143
    .line 144
    new-instance v1, Lm9/f5;

    .line 145
    .line 146
    .line 147
    invoke-direct {v1, p0}, Lm9/f5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 148
    .line 149
    .line 150
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 151
    .line 152
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->D:Lel/b;

    .line 153
    .line 154
    new-instance p2, Lel/b;

    .line 155
    .line 156
    new-instance v1, Lm9/g5;

    .line 157
    .line 158
    .line 159
    invoke-direct {v1, p0}, Lm9/g5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 160
    .line 161
    .line 162
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 163
    .line 164
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->E:Lel/b;

    .line 165
    .line 166
    new-instance p2, Lel/b;

    .line 167
    .line 168
    new-instance v1, Lm9/h5;

    .line 169
    .line 170
    .line 171
    invoke-direct {v1, p0}, Lm9/h5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 172
    .line 173
    .line 174
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 175
    .line 176
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->F:Lel/b;

    .line 177
    .line 178
    new-instance p2, Lel/b;

    .line 179
    .line 180
    new-instance v1, Lm9/i5;

    .line 181
    .line 182
    .line 183
    invoke-direct {v1, p0}, Lm9/i5;-><init>(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V

    .line 184
    .line 185
    .line 186
    invoke-direct {p2, v1}, Lel/b;-><init>(Lel/a;)V

    .line 187
    .line 188
    iput-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->G:Lel/b;

    .line 189
    .line 190
    iget-object p2, p0, Lcom/moviecine/movieid/ui/toolbar/ToolbarViewModel;->g:Landroidx/databinding/ObservableField;

    .line 191
    .line 192
    .line 193
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 194
    move-result-object v1

    .line 195
    .line 196
    .line 197
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 198
    move-result-object v1

    .line 199
    .line 200
    .line 201
    const v2, 0x7f12033b

    .line 202
    .line 203
    .line 204
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 205
    move-result-object v1

    .line 206
    .line 207
    .line 208
    invoke-virtual {p2, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 209
    .line 210
    iget-object p2, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->o:Landroidx/databinding/ObservableField;

    .line 211
    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    .line 213
    .line 214
    .line 215
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 216
    .line 217
    .line 218
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 219
    move-result-object v2

    .line 220
    .line 221
    .line 222
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 223
    move-result-object v2

    .line 224
    .line 225
    .line 226
    const v3, 0x7f1202b8

    .line 227
    .line 228
    .line 229
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 230
    move-result-object v2

    .line 231
    .line 232
    .line 233
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    const-string v2, " "

    .line 236
    .line 237
    .line 238
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-static {p1}, Lha/y;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 242
    move-result-object p1

    .line 243
    .line 244
    .line 245
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    .line 247
    .line 248
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 249
    move-result-object p1

    .line 250
    .line 251
    .line 252
    invoke-virtual {p2, p1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 253
    .line 254
    .line 255
    invoke-static {}, Lha/l0;->z()I

    .line 256
    move-result p1

    .line 257
    .line 258
    if-lez p1, :cond_0

    .line 259
    .line 260
    iget-object p1, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->u:Landroidx/databinding/ObservableField;

    .line 261
    .line 262
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 263
    .line 264
    .line 265
    invoke-virtual {p1, p2}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 266
    goto :goto_0

    .line 267
    .line 268
    :cond_0
    iget-object p1, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->u:Landroidx/databinding/ObservableField;

    .line 269
    .line 270
    .line 271
    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 272
    :goto_0
    return-void
    .line 273
    .line 274
    .line 275
    .line 276
.end method

.method private synthetic A()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->q:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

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
.end method

.method private synthetic B()V
    .locals 3

    .line 1
    .line 2
    new-instance v0, Landroid/os/Bundle;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lql/r;->a()Landroid/content/Context;

    .line 9
    move-result-object v1

    .line 10
    .line 11
    .line 12
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 13
    move-result-object v1

    .line 14
    .line 15
    .line 16
    const v2, 0x7f120338

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 20
    move-result-object v1

    .line 21
    .line 22
    .line 23
    const-string/jumbo v2, "web_title"

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-static {}, Lha/l0;->Y()Ljava/lang/String;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    .line 33
    const-string/jumbo v2, "web_url"

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    const-class v1, Lcom/moviecine/movieid/ui/web/WebActivity;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, v1, v0}, Lme/goldze/mvvmhabit/base/BaseViewModel;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 42
    return-void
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
.end method

.method private synthetic C()V
    .locals 2

    .line 1
    .line 2
    new-instance v0, Landroid/content/Intent;

    .line 3
    .line 4
    const-string v1, "android.intent.action.VIEW"

    .line 5
    .line 6
    .line 7
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    const-string v1, "https://play.google.com/store/apps/details?id=com.moviecine.movie_id"

    .line 10
    .line 11
    .line 12
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 13
    move-result-object v1

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 17
    .line 18
    const-string v1, "com.android.vending"

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 22
    .line 23
    const/high16 v1, 0x10000000

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Landroidx/lifecycle/AndroidViewModel;->getApplication()Landroid/app/Application;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    .line 33
    invoke-static {v1, v0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    .line 34
    return-void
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
.end method

.method private synthetic D()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->B:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 8
    return-void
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

.method private synthetic E()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->B:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 8
    return-void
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

.method private synthetic F()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->C:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 8
    return-void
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

.method private synthetic G()V
    .locals 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->C:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 8
    return-void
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

.method public static synthetic n(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->D()V

    return-void
.end method

.method public static synthetic o(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->C()V

    return-void
.end method

.method public static synthetic p(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->G()V

    return-void
.end method

.method public static synthetic q(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->F()V

    return-void
.end method

.method public static synthetic r(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->x()V

    return-void
.end method

.method public static synthetic s(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->E()V

    return-void
.end method

.method public static safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p0, "p0"    # Landroid/content/Context;
    .param p1, "p1"    # Landroid/content/Intent;

    const-string v0, "SafeDK-Special|SafeDK: Call> Landroid/content/Context;->startActivity(Landroid/content/Intent;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic t(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->A()V

    return-void
.end method

.method public static synthetic u(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->z()V

    return-void
.end method

.method public static synthetic v(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->B()V

    return-void
.end method

.method public static synthetic w(Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;)V
    .locals 0

    invoke-direct {p0}, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->y()V

    return-void
.end method

.method private synthetic x()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->p:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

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
.end method

.method private synthetic y()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->s:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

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
.end method

.method private synthetic z()V
    .locals 1

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/model/SETTINGVIEWMODEL;->t:Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lme/goldze/mvvmhabit/base/bus/event/SingleLiveEvent;->call()V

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
.end method
