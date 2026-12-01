.class public final Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;
.super Lcom/scribd/presentationia/messages/BasicDismissibleMessagePresenter;
.source "Scribd"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u00a2\u0006\u0004\u0008\u0004\u0010\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;",
        "Lcom/scribd/presentationia/messages/BasicDismissibleMessagePresenter;",
        "Lv96;",
        "contextProvider",
        "<init>",
        "(Lv96;)V",
        "Scribd"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public final f:Lv96;

.field public final g:Ljava/lang/String;

.field public final h:Lu96;


# direct methods
.method public constructor <init>(Lv96;)V
    .registers 10

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, p1}, Lcom/scribd/presentationia/messages/BasicDismissibleMessagePresenter;-><init>(Lv96;)V

    .line 7
    .line 8
    iput-object p1, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->f:Lv96;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lxob;->values()[Lxob;

    .line 12
    move-result-object p1

    .line 13
    array-length v0, p1

    .line 14
    const/4 v1, 0x0

    .line 15
    move v2, v1

    .line 16
    :goto_f
    const/4 v3, 0x0

    .line 17
    .line 18
    if-ge v2, v0, :cond_36

    .line 19
    .line 20
    aget-object v4, p1, v2

    .line 21
    .line 22
    .line 23
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 24
    move-result-object v5

    .line 25
    .line 26
    iget-object v6, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->f:Lv96;

    .line 27
    .line 28
    check-cast v6, Lmg9;

    .line 29
    .line 30
    iget-object v6, v6, Lmg9;->c:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v6, Landroid/os/Bundle;

    .line 33
    .line 34
    if-eqz v6, :cond_2b

    .line 35
    .line 36
    sget-object v7, Lgpb;->a:[Lgpb;

    .line 37
    .line 38
    const-string v7, "content"

    .line 39
    .line 40
    .line 41
    invoke-virtual {v6, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    move-result-object v6

    .line 43
    goto :goto_2c

    .line 44
    :cond_2b
    move-object v6, v3

    .line 45
    .line 46
    .line 47
    :goto_2c
    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 48
    move-result v5

    .line 49
    .line 50
    if-eqz v5, :cond_33

    .line 51
    goto :goto_37

    .line 52
    .line 53
    :cond_33
    add-int/lit8 v2, v2, 0x1

    .line 54
    goto :goto_f

    .line 55
    :cond_36
    move-object v4, v3

    .line 56
    .line 57
    :goto_37
    if-eqz v4, :cond_4d

    .line 58
    .line 59
    iget-object p1, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->f:Lv96;

    .line 60
    .line 61
    check-cast p1, Lmg9;

    .line 62
    .line 63
    iget-object v0, p1, Lmg9;->b:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    .line 66
    .line 67
    iget-object p1, p1, Lmg9;->c:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast p1, Landroid/os/Bundle;

    .line 70
    .line 71
    .line 72
    invoke-static {v4, v0, p1}, Ll5b;->J(Lxob;Landroidx/fragment/app/FragmentActivity;Landroid/os/Bundle;)Ljava/lang/String;

    .line 73
    move-result-object p1

    invoke-static {v4}, Lcom/hitel/scribdlocal/LocalPdfs;->onReaderMessage(Ljava/lang/Object;)V

    .line 74
    goto :goto_4e

    .line 75
    :cond_4d
    move-object p1, v3

    .line 76
    .line 77
    :goto_4e
    iput-object p1, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->g:Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    invoke-static {}, Lu96;->values()[Lu96;

    .line 81
    move-result-object p1

    .line 82
    array-length v0, p1

    .line 83
    .line 84
    :goto_55
    if-ge v1, v0, :cond_7c

    .line 85
    .line 86
    aget-object v2, p1, v1

    .line 87
    .line 88
    .line 89
    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 90
    move-result-object v4

    .line 91
    .line 92
    iget-object v5, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->f:Lv96;

    .line 93
    .line 94
    check-cast v5, Lmg9;

    .line 95
    .line 96
    iget-object v5, v5, Lmg9;->c:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast v5, Landroid/os/Bundle;

    .line 99
    .line 100
    if-eqz v5, :cond_70

    .line 101
    .line 102
    sget-object v6, Lgpb;->a:[Lgpb;

    .line 103
    .line 104
    const-string v6, "duration"

    .line 105
    .line 106
    .line 107
    invoke-virtual {v5, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 108
    move-result-object v5

    .line 109
    goto :goto_71

    .line 110
    :cond_70
    move-object v5, v3

    .line 111
    .line 112
    .line 113
    :goto_71
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 114
    move-result v4

    .line 115
    .line 116
    if-eqz v4, :cond_79

    .line 117
    move-object v3, v2

    .line 118
    goto :goto_7c

    .line 119
    .line 120
    :cond_79
    add-int/lit8 v1, v1, 0x1

    .line 121
    goto :goto_55

    .line 122
    .line 123
    :cond_7c
    :goto_7c
    if-nez v3, :cond_80

    .line 124
    .line 125
    sget-object v3, Lu96;->b:Lu96;

    .line 126
    .line 127
    :cond_80
    iput-object v3, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->h:Lu96;

    .line 128
    return-void
.end method


# virtual methods
.method public final c()Lv96;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->f:Lv96;

    .line 3
    return-object p0
.end method

.method public final d()Lu96;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->h:Lu96;

    .line 3
    return-object p0
.end method

.method public final e()Ljava/lang/String;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/presentationia/messages/DefaultDismissibleMessagePresenter;->g:Ljava/lang/String;

    .line 3
    return-object p0
.end method
