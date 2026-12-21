.class public Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl$a;
.super Ljava/lang/Object;
.source "ItemDownloadCompleteSecondBindingImpl.java"

# interfaces
.implements Landroidx/databinding/InverseBindingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;


# direct methods
.method public constructor <init>(Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;)V
    .locals 0

    .line 1
    .line 2
    iput-object p1, p0, Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl$a;->b:Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;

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
.method public onChange()V
    .locals 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl$a;->b:Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;->a(Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;)Landroid/widget/CheckBox;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 10
    move-result v0

    .line 11
    .line 12
    iget-object v1, p0, Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl$a;->b:Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBindingImpl;

    .line 13
    .line 14
    iget-object v1, v1, Lcom/moviecine/movieid/databinding/ItemDownloadCompleteSecondBinding;->d:Lm9/f1;

    .line 15
    const/4 v2, 0x1

    .line 16
    const/4 v3, 0x0

    .line 17
    .line 18
    if-eqz v1, :cond_0

    .line 19
    move v4, v2

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move v4, v3

    .line 22
    .line 23
    :goto_0
    if-eqz v4, :cond_2

    .line 24
    .line 25
    iget-object v1, v1, Lm9/f1;->f:Landroidx/databinding/ObservableField;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    goto :goto_1

    .line 29
    :cond_1
    move v2, v3

    .line 30
    .line 31
    :goto_1
    if-eqz v2, :cond_2

    .line 32
    .line 33
    .line 34
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 35
    move-result-object v0

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, v0}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    .line 39
    :cond_2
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
