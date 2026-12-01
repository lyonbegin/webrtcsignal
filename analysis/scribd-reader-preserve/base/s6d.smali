.class public final Ls6d;
.super Low4;
.source "Scribd"


# instance fields
.field public o:Lscf;

.field public p:J

.field public synthetic q:Ljava/lang/Object;

.field public final synthetic r:Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;

.field public s:I


# direct methods
.method public constructor <init>(Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Low4;)V
    .registers 3

    .line 1
    .line 2
    iput-object p1, p0, Ls6d;->r:Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;

    .line 3
    .line 4
    .line 5
    invoke-direct {p0, p2}, Low4;-><init>(Lmw4;)V

    .line 6
    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    .line 2
    iput-object p1, p0, Ls6d;->q:Ljava/lang/Object;

    .line 3
    .line 4
    iget p1, p0, Ls6d;->s:I

    .line 5
    .line 6
    const/high16 v0, -0x80000000

    .line 7
    or-int/2addr p1, v0

    .line 8
    .line 9
    iput p1, p0, Ls6d;->s:I

    .line 10
    .line 11
    iget-object p1, p0, Ls6d;->r:Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;

    .line 12
    const/4 v0, 0x0

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1, v0, p0}, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->y(Lscf;Low4;)Ljava/lang/Object;

    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
