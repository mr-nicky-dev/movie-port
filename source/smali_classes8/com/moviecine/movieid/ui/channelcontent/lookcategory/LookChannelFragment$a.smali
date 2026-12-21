.class public Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;
.super Lcom/moviecine/movieid/widgets/AppBarStateChangeListener;
.source "LookChannelFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->initData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Lcom/moviecine/movieid/widgets/AppBarStateChangeListener;-><init>()V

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
.method public a(Lcom/google/android/material/appbar/AppBarLayout;Lcom/moviecine/movieid/widgets/AppBarStateChangeListener$State;)V
    .locals 3

    .line 1
    .line 2
    sget-object p1, Lcom/moviecine/movieid/widgets/AppBarStateChangeListener$State;->EXPANDED:Lcom/moviecine/movieid/widgets/AppBarStateChangeListener$State;

    .line 3
    .line 4
    const-string v0, ""

    .line 5
    const/4 v1, 0x0

    .line 6
    .line 7
    const/16 v2, 0x8

    .line 8
    .line 9
    if-ne p2, p1, :cond_0

    .line 10
    .line 11
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 12
    .line 13
    .line 14
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$000(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 18
    .line 19
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->n:Landroid/widget/TextView;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 23
    .line 24
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 25
    .line 26
    .line 27
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$100(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 28
    move-result-object p1

    .line 29
    .line 30
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 31
    .line 32
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->k:Landroid/widget/RelativeLayout;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 36
    .line 37
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 38
    .line 39
    .line 40
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$200(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 41
    move-result-object p1

    .line 42
    .line 43
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 44
    .line 45
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->i:Landroid/widget/LinearLayout;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 49
    goto :goto_0

    .line 50
    .line 51
    :cond_0
    sget-object p1, Lcom/moviecine/movieid/widgets/AppBarStateChangeListener$State;->COLLAPSED:Lcom/moviecine/movieid/widgets/AppBarStateChangeListener$State;

    .line 52
    .line 53
    if-ne p2, p1, :cond_1

    .line 54
    .line 55
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 56
    .line 57
    .line 58
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$400(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 59
    move-result-object p1

    .line 60
    .line 61
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 62
    .line 63
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->n:Landroid/widget/TextView;

    .line 64
    .line 65
    iget-object p2, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 66
    .line 67
    .line 68
    invoke-static {p2}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$300(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Lme/goldze/mvvmhabit/base/BaseViewModel;

    .line 69
    move-result-object p2

    .line 70
    .line 71
    check-cast p2, Lcom/moviecine/movieid/model/LOOKCHANNELVIEWMODEL;

    .line 72
    .line 73
    .line 74
    invoke-virtual {p2}, Lcom/moviecine/movieid/model/LOOKCHANNELVIEWMODEL;->H()Ljava/lang/String;

    .line 75
    move-result-object p2

    .line 76
    .line 77
    .line 78
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    .line 80
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 81
    .line 82
    .line 83
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$500(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 84
    move-result-object p1

    .line 85
    .line 86
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 87
    .line 88
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->k:Landroid/widget/RelativeLayout;

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 92
    .line 93
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 94
    .line 95
    .line 96
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$600(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 97
    move-result-object p1

    .line 98
    .line 99
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 100
    .line 101
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->i:Landroid/widget/LinearLayout;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 105
    goto :goto_0

    .line 106
    .line 107
    :cond_1
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 108
    .line 109
    .line 110
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$700(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 111
    move-result-object p1

    .line 112
    .line 113
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 114
    .line 115
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->n:Landroid/widget/TextView;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    .line 120
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 121
    .line 122
    .line 123
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$800(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 124
    move-result-object p1

    .line 125
    .line 126
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 127
    .line 128
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->k:Landroid/widget/RelativeLayout;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 132
    .line 133
    iget-object p1, p0, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment$a;->b:Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;

    .line 134
    .line 135
    .line 136
    invoke-static {p1}, Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;->access$900(Lcom/moviecine/movieid/ui/channelcontent/lookcategory/LookChannelFragment;)Landroidx/databinding/ViewDataBinding;

    .line 137
    move-result-object p1

    .line 138
    .line 139
    check-cast p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;

    .line 140
    .line 141
    iget-object p1, p1, Lcom/moviecine/movieid/databinding/FragmentChannelLookBinding;->i:Landroid/widget/LinearLayout;

    .line 142
    .line 143
    .line 144
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 145
    :goto_0
    return-void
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
