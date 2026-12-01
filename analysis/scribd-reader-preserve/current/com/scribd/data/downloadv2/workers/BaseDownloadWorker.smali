.class public abstract Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;
.super Lcom/scribd/data/worker/BaseQuotaMonitoredWorker;
.source "Scribd"

# interfaces
.implements Lnq6;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\'\u0018\u00002\u00020\u00012\u00020\u0002B\u001f\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0002\u00a2\u0006\u0004\u0008\u0008\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;",
        "Lcom/scribd/data/worker/BaseQuotaMonitoredWorker;",
        "Lnq6;",
        "Landroid/content/Context;",
        "appContext",
        "Landroidx/work/WorkerParameters;",
        "params",
        "operations",
        "<init>",
        "(Landroid/content/Context;Landroidx/work/WorkerParameters;Lnq6;)V",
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
.field public final synthetic g:Lnq6;

.field public final h:Z

.field public final i:Lto6;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;Lnq6;)V
    .registers 7

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-direct {p0, p1, p2}, Lcom/scribd/data/worker/BaseQuotaMonitoredWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    .line 13
    .line 14
    iput-object p3, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 15
    const/4 p1, 0x1

    .line 16
    .line 17
    iput-boolean p1, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->h:Z

    .line 18
    .line 19
    iget-object p1, p0, Lgza;->b:Landroidx/work/WorkerParameters;

    .line 20
    .line 21
    iget-object p1, p1, Landroidx/work/WorkerParameters;->b:Lt95;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    new-instance p2, Lto6;

    .line 27
    .line 28
    const-string p3, "doc_id"

    .line 29
    const/4 v0, -0x1

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, p3, v0}, Lt95;->b(Ljava/lang/String;I)I

    .line 33
    move-result p3

    .line 34
    .line 35
    const-string v0, "is_store_for_offline"

    .line 36
    const/4 v1, 0x0

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v0, v1}, Lt95;->a(Ljava/lang/String;Z)Z

    .line 40
    move-result v0

    .line 41
    .line 42
    const-string v2, "is_loading_for_reader"

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v2, v1}, Lt95;->a(Ljava/lang/String;Z)Z

    .line 46
    move-result p1

    .line 47
    .line 48
    .line 49
    invoke-direct {p2, p3, v0, p1}, Lto6;-><init>(IZZ)V

    .line 50
    .line 51
    iput-object p2, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 52
    return-void
.end method

.method public static A(Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;)Lfza;
    .registers 4

    .line 1
    .line 2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0542()V

    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 3
    .line 4
    .line 5
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0543()V

    invoke-virtual {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->p()Lco6;

    .line 6
    move-result-object v1

    invoke-static/range {v1 .. v1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0544(Ljava/lang/Object;)V

    .line 7
    .line 8
    iget-object v1, v1, Lco6;->a:Ljava/lang/String;

    .line 9
    const/4 v2, 0x0

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0545()V

    invoke-virtual {p0, v0, v1, v2}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->a(Lto6;Ljava/lang/String;Lt95;)Lfza;

    .line 13
    move-result-object p0

    invoke-static/range {p0 .. p0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0546(Ljava/lang/Object;)V

    .line 14
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0547()V

    return-object p0
.end method

.method public static r(Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;Low4;)Ljava/lang/Object;
    .registers 14

    .line 1
    .line 2
    instance-of v0, p1, Li81;

    .line 3
    .line 4
    if-eqz v0, :cond_13

    .line 5
    move-object v0, p1

    .line 6
    .line 7
    check-cast v0, Li81;

    .line 8
    .line 9
    iget v1, v0, Li81;->v:I

    .line 10
    .line 11
    const/high16 v2, -0x80000000

    .line 12
    .line 13
    and-int v3, v1, v2

    .line 14
    .line 15
    if-eqz v3, :cond_13

    .line 16
    sub-int/2addr v1, v2

    .line 17
    .line 18
    iput v1, v0, Li81;->v:I

    .line 19
    goto :goto_18

    .line 20
    .line 21
    :cond_13
    new-instance v0, Li81;

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, p0, p1}, Li81;-><init>(Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;Low4;)V

    .line 25
    .line 26
    :goto_18
    iget-object p1, v0, Li81;->t:Ljava/lang/Object;

    .line 27
    .line 28
    sget-object v1, Lh05;->a:Lh05;

    .line 29
    .line 30
    iget v2, v0, Li81;->v:I

    .line 31
    const/4 v3, 0x0

    .line 32
    const/4 v4, 0x1

    .line 33
    .line 34
    if-eqz v2, :cond_3d

    .line 35
    .line 36
    if-ne v2, v4, :cond_37

    .line 37
    .line 38
    iget p0, v0, Li81;->s:I

    .line 39
    .line 40
    iget v1, v0, Li81;->r:I

    .line 41
    .line 42
    iget-object v2, v0, Li81;->q:Landroid/content/Context;

    .line 43
    .line 44
    iget-object v4, v0, Li81;->p:Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;

    .line 45
    .line 46
    iget-object v0, v0, Li81;->o:Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;

    .line 47
    .line 48
    .line 49
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 50
    move v9, p0

    .line 51
    move-object p0, v0

    .line 52
    move v8, v1

    .line 53
    move-object v6, v4

    .line 54
    :goto_35
    move-object v7, v2

    .line 55
    goto :goto_67

    .line 56
    .line 57
    :cond_37
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 58
    .line 59
    .line 60
    invoke-static {p0}, Lzr;->j(Ljava/lang/String;)V

    .line 61
    return-object v3

    .line 62
    .line 63
    .line 64
    :cond_3d
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 65
    .line 66
    iget-object v2, p0, Lgza;->a:Landroid/content/Context;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->q()I

    .line 73
    move-result p1

    .line 74
    .line 75
    iget-object v5, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 76
    .line 77
    iget v5, v5, Lto6;->a:I

    .line 78
    .line 79
    iput-object p0, v0, Li81;->o:Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;

    .line 80
    .line 81
    iput-object p0, v0, Li81;->p:Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;

    .line 82
    .line 83
    iput-object v2, v0, Li81;->q:Landroid/content/Context;

    .line 84
    .line 85
    iput p1, v0, Li81;->r:I

    .line 86
    .line 87
    iput v5, v0, Li81;->s:I

    .line 88
    .line 89
    iput v4, v0, Li81;->v:I

    .line 90
    .line 91
    iget-object v4, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 92
    .line 93
    .line 94
    invoke-interface {v4, v5, v0}, Lnq6;->d(ILow4;)Ljava/lang/Object;

    .line 95
    move-result-object v0

    .line 96
    .line 97
    if-ne v0, v1, :cond_62

    .line 98
    return-object v1

    .line 99
    :cond_62
    move-object v6, p0

    .line 100
    move v8, p1

    .line 101
    move-object p1, v0

    .line 102
    move v9, v5

    .line 103
    goto :goto_35

    .line 104
    .line 105
    :goto_67
    check-cast p1, Lscf;

    .line 106
    .line 107
    if-eqz p1, :cond_71

    .line 108
    .line 109
    const-string v0, "title"

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1, v0}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 113
    move-result-object v3

    .line 114
    :cond_71
    move-object v10, v3

    .line 115
    .line 116
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 117
    .line 118
    iget-boolean v11, p0, Lto6;->b:Z

    .line 119
    .line 120
    .line 121
    invoke-virtual/range {v6 .. v11}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->f(Landroid/content/Context;IILjava/lang/String;Z)Lng8;

    .line 122
    move-result-object p0

    .line 123
    return-object p0
.end method


# virtual methods
.method public final a(Lto6;Ljava/lang/String;Lt95;)Lfza;
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 6
    .line 7
    .line 8
    invoke-interface {p0, p1, p2, p3}, Lnq6;->a(Lto6;Ljava/lang/String;Lt95;)Lfza;

    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public final b(Lto6;Ljava/lang/String;Ljava/lang/String;)Lfza;
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 6
    .line 7
    .line 8
    invoke-interface {p0, p1, p2, p3}, Lnq6;->b(Lto6;Ljava/lang/String;Ljava/lang/String;)Lfza;

    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public final c(Landroidx/work/CoroutineWorker;Landroid/content/Context;IILjava/lang/String;ZLjava/lang/String;ZLow4;)Ljava/lang/Object;
    .registers 10

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 3
    .line 4
    .line 5
    invoke-interface/range {p0 .. p9}, Lnq6;->c(Landroidx/work/CoroutineWorker;Landroid/content/Context;IILjava/lang/String;ZLjava/lang/String;ZLow4;)Ljava/lang/Object;

    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final d(ILow4;)Ljava/lang/Object;
    .registers 3

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 3
    .line 4
    .line 5
    invoke-interface {p0, p1, p2}, Lnq6;->d(ILow4;)Ljava/lang/Object;

    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final e(Ljava/lang/Exception;IZLjava/lang/String;Ljava/lang/String;IIZLh81;Lba;)Ljava/lang/Object;
    .registers 11

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 3
    .line 4
    .line 5
    invoke-interface/range {p0 .. p10}, Lnq6;->e(Ljava/lang/Exception;IZLjava/lang/String;Ljava/lang/String;IIZLh81;Lba;)Ljava/lang/Object;

    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final f(Landroid/content/Context;IILjava/lang/String;Z)Lng8;
    .registers 6

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 6
    .line 7
    .line 8
    invoke-interface/range {p0 .. p5}, Lnq6;->f(Landroid/content/Context;IILjava/lang/String;Z)Lng8;

    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public final j(Lmw4;)Ljava/lang/Object;
    .registers 6

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->s()Lkotlin/coroutines/CoroutineContext;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    new-instance v1, Lba;

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x7

    .line 9
    .line 10
    .line 11
    invoke-direct {v1, p0, v2, v3}, Lba;-><init>(Ljava/lang/Object;Lmw4;I)V

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1, p1}, Lr1k;->P(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lmw4;)Ljava/lang/Object;

    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final k(Ll05;)Ljava/lang/Object;
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-static {p0, p1}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->r(Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;Low4;)Ljava/lang/Object;

    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final o(Ljava/lang/String;)Lfza;
    .registers 4

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0548()V

    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    iget v0, v0, Lto6;->a:I

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0549()V

    invoke-static {v0}, Lcom/hitel/scribdlocal/LocalPdfs;->onDocumentError(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0550()V

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0551()V

    invoke-virtual {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->p()Lco6;

    .line 4
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0552(Ljava/lang/Object;)V

    .line 5
    .line 6
    iget-object v0, v0, Lco6;->a:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0553()V

    invoke-virtual {p0, v1, p1, v0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->b(Lto6;Ljava/lang/String;Ljava/lang/String;)Lfza;

    .line 12
    move-result-object p0

    invoke-static/range {p0 .. p0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0554(Ljava/lang/Object;)V

    .line 13
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0555()V

    return-object p0
.end method

.method public abstract p()Lco6;
.end method

.method public q()I
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public abstract s()Lkotlin/coroutines/CoroutineContext;
.end method

.method public abstract t()I
.end method

.method public u()Z
    .registers 1

    .line 1
    .line 2
    iget-boolean p0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->h:Z

    .line 3
    return p0
.end method

.method public v()Z
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public w(ZLmw4;)Ljava/lang/Object;
    .registers 3

    .line 1
    .line 2
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 3
    return-object p0
.end method

.method public x()Lkotlin/Unit;
    .registers 1

    .line 1
    .line 2
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 3
    return-object p0
.end method

.method public abstract y(Lscf;Low4;)Ljava/lang/Object;
.end method

.method public final z(ILjava/lang/String;Low4;)Ljava/lang/Object;
    .registers 14

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 3
    .line 4
    iget-boolean v1, v0, Lto6;->b:Z

    .line 5
    .line 6
    if-nez v1, :cond_9

    .line 7
    .line 8
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 9
    return-object p0

    .line 10
    .line 11
    :cond_9
    iget-object v2, p0, Lgza;->a:Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    iget v3, v0, Lto6;->a:I

    .line 17
    .line 18
    iget-boolean v6, v0, Lto6;->c:Z

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->p()Lco6;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    iget-object v7, v0, Lco6;->a:Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->u()Z

    .line 28
    move-result v8

    .line 29
    .line 30
    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 31
    move-object v1, p0

    .line 32
    move v4, p1

    .line 33
    move-object v5, p2

    .line 34
    move-object v9, p3

    .line 35
    .line 36
    .line 37
    invoke-interface/range {v0 .. v9}, Lnq6;->c(Landroidx/work/CoroutineWorker;Landroid/content/Context;IILjava/lang/String;ZLjava/lang/String;ZLow4;)Ljava/lang/Object;

    .line 38
    move-result-object p0

    .line 39
    .line 40
    sget-object p1, Lh05;->a:Lh05;

    .line 41
    .line 42
    if-ne p0, p1, :cond_2b

    .line 43
    return-object p0

    .line 44
    .line 45
    :cond_2b
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 46
    return-object p0
.end method
