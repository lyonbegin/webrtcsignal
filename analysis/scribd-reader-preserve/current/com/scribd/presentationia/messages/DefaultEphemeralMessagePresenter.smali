.class public final Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;
.super Ljava/lang/Object;
.source "Scribd"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0004\u0008\u0003\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;",
        "Luc7;",
        "contextProvider",
        "<init>",
        "(Luc7;)V",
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
.field public a:Leth;

.field public final b:Luc7;

.field public final c:Ljava/lang/String;

.field public final d:Ltc7;


# direct methods
.method public constructor <init>(Luc7;)V
    .registers 10

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    sget-object v0, Lcr1;->k:Lv85;

    .line 9
    .line 10
    iget-object v0, v0, Lv85;->k2:Ldagger/internal/Provider;

    .line 11
    .line 12
    .line 13
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    check-cast v0, Leth;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->a:Leth;

    .line 19
    .line 20
    iput-object p1, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->b:Luc7;

    .line 21
    .line 22
    .line 23
    invoke-static {}, Lxob;->values()[Lxob;

    .line 24
    move-result-object p1

    .line 25
    array-length v0, p1

    .line 26
    const/4 v1, 0x0

    .line 27
    move v2, v1

    .line 28
    :goto_1b
    const/4 v3, 0x0

    .line 29
    .line 30
    if-ge v2, v0, :cond_42

    .line 31
    .line 32
    aget-object v4, p1, v2

    .line 33
    .line 34
    .line 35
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 36
    move-result-object v5

    .line 37
    .line 38
    iget-object v6, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->b:Luc7;

    .line 39
    .line 40
    check-cast v6, Lmp8;

    .line 41
    .line 42
    iget-object v6, v6, Lmp8;->c:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v6, Landroid/os/Bundle;

    .line 45
    .line 46
    if-eqz v6, :cond_37

    .line 47
    .line 48
    sget-object v7, Lgpb;->a:[Lgpb;

    .line 49
    .line 50
    const-string v7, "content"

    .line 51
    .line 52
    .line 53
    invoke-virtual {v6, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 54
    move-result-object v6

    .line 55
    goto :goto_38

    .line 56
    :cond_37
    move-object v6, v3

    .line 57
    .line 58
    .line 59
    :goto_38
    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 60
    move-result v5

    .line 61
    .line 62
    if-eqz v5, :cond_3f

    .line 63
    goto :goto_43

    .line 64
    .line 65
    :cond_3f
    add-int/lit8 v2, v2, 0x1

    .line 66
    goto :goto_1b

    .line 67
    :cond_42
    move-object v4, v3

    .line 68
    .line 69
    :goto_43
    if-eqz v4, :cond_59

    .line 70
    .line 71
    iget-object p1, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->b:Luc7;

    .line 72
    .line 73
    check-cast p1, Lmp8;

    .line 74
    .line 75
    iget-object v0, p1, Lmp8;->b:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    .line 78
    .line 79
    iget-object p1, p1, Lmp8;->c:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast p1, Landroid/os/Bundle;

    .line 82
    .line 83
    .line 84
    invoke-static {v4, v0, p1}, Ll5b;->J(Lxob;Landroidx/fragment/app/FragmentActivity;Landroid/os/Bundle;)Ljava/lang/String;

    .line 85
    move-result-object p1

    invoke-static {v4}, Lcom/hitel/scribdlocal/LocalPdfs;->onReaderMessage(Ljava/lang/Object;)V

    .line 86
    goto :goto_5a

    .line 87
    :cond_59
    move-object p1, v3

    .line 88
    .line 89
    :goto_5a
    iput-object p1, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->c:Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    invoke-static {}, Ltc7;->values()[Ltc7;

    .line 93
    move-result-object p1

    .line 94
    array-length v0, p1

    .line 95
    .line 96
    :goto_61
    if-ge v1, v0, :cond_88

    .line 97
    .line 98
    aget-object v2, p1, v1

    .line 99
    .line 100
    .line 101
    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 102
    move-result-object v4

    .line 103
    .line 104
    iget-object v5, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->b:Luc7;

    .line 105
    .line 106
    check-cast v5, Lmp8;

    .line 107
    .line 108
    iget-object v5, v5, Lmp8;->c:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v5, Landroid/os/Bundle;

    .line 111
    .line 112
    if-eqz v5, :cond_7c

    .line 113
    .line 114
    sget-object v6, Lgpb;->a:[Lgpb;

    .line 115
    .line 116
    const-string v6, "duration"

    .line 117
    .line 118
    .line 119
    invoke-virtual {v5, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 120
    move-result-object v5

    .line 121
    goto :goto_7d

    .line 122
    :cond_7c
    move-object v5, v3

    .line 123
    .line 124
    .line 125
    :goto_7d
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 126
    move-result v4

    .line 127
    .line 128
    if-eqz v4, :cond_85

    .line 129
    move-object v3, v2

    .line 130
    goto :goto_88

    .line 131
    .line 132
    :cond_85
    add-int/lit8 v1, v1, 0x1

    .line 133
    goto :goto_61

    .line 134
    .line 135
    :cond_88
    :goto_88
    if-nez v3, :cond_8c

    .line 136
    .line 137
    sget-object v3, Ltc7;->b:Ltc7;

    .line 138
    .line 139
    :cond_8c
    iput-object v3, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->d:Ltc7;

    .line 140
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->c:Ljava/lang/String;

    .line 3
    .line 4
    if-eqz v0, :cond_39

    .line 5
    .line 6
    iget-object v1, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->a:Leth;

    .line 7
    .line 8
    if-eqz v1, :cond_32

    .line 9
    .line 10
    iget-object p0, p0, Lcom/scribd/presentationia/messages/DefaultEphemeralMessagePresenter;->d:Ltc7;

    .line 11
    .line 12
    if-nez p0, :cond_e

    .line 13
    .line 14
    sget-object p0, Ltc7;->b:Ltc7;

    .line 15
    .line 16
    .line 17
    :cond_e
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 18
    move-result p0

    .line 19
    const/4 v1, 0x1

    .line 20
    .line 21
    if-eqz p0, :cond_1e

    .line 22
    .line 23
    if-ne p0, v1, :cond_1a

    .line 24
    .line 25
    sget-object p0, Ldth;->b:Ldth;

    .line 26
    goto :goto_20

    .line 27
    .line 28
    .line 29
    :cond_1a
    invoke-static {}, Ljr1;->h()V

    .line 30
    return-void

    .line 31
    .line 32
    :cond_1e
    sget-object p0, Ldth;->a:Ldth;

    .line 33
    .line 34
    .line 35
    :goto_20
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 36
    move-result p0

    .line 37
    .line 38
    if-eqz p0, :cond_2e

    .line 39
    .line 40
    if-ne p0, v1, :cond_2a

    .line 41
    const/4 v1, 0x0

    .line 42
    goto :goto_2e

    .line 43
    .line 44
    .line 45
    :cond_2a
    invoke-static {}, Ljr1;->h()V

    .line 46
    return-void

    .line 47
    .line 48
    .line 49
    :cond_2e
    :goto_2e
    invoke-static {v1, v0}, Lfth;->b(ILjava/lang/String;)V

    .line 50
    return-void

    .line 51
    .line 52
    :cond_32
    const-string p0, "toast"

    .line 53
    .line 54
    .line 55
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 56
    const/4 p0, 0x0

    .line 57
    throw p0

    .line 58
    :cond_39
    return-void
.end method
