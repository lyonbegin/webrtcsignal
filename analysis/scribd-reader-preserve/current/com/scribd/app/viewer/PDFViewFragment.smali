.class public Lcom/scribd/app/viewer/PDFViewFragment;
.super Lcom/scribd/app/viewer/DocumentViewFragment;
.source "Scribd"

# interfaces
.implements Lr29;


# instance fields
.field public A1:Lxnh;

.field public B1:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

.field public final C1:Ldzc;

.field public D1:Ljava/util/ArrayList;

.field public E1:I

.field public F1:F

.field public G1:F

.field public H1:Z

.field public I1:Lkf;

.field public J1:Lbzc;

.field public K1:Lcom/pspdfkit/datastructures/TextSelection;

.field public L1:Lcom/pspdfkit/configuration/PdfConfiguration;

.field public volatile M1:Z

.field public N1:Lg10;

.field public O1:Z

.field public n1:I

.field public o1:Lcom/pspdfkit/ui/PdfFragment;

.field public p1:Lcom/pspdfkit/document/PdfDocument;

.field public q1:Z

.field public volatile r1:Z

.field public final s1:Lcom/pspdfkit/ui/search/SearchResultHighlighter;

.field public t1:Lvm6;

.field public final u1:Ltyc;

.field public v1:Lwyc;

.field public w1:Lpo5;

.field public final x1:Larb;

.field public final y1:Ltsc;

.field public z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;-><init>()V

    .line 4
    const/4 v0, 0x0

    .line 5
    .line 6
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->r1:Z

    .line 7
    .line 8
    new-instance v0, Lcom/pspdfkit/ui/search/SearchResultHighlighter;

    .line 9
    .line 10
    sget-object v1, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 11
    .line 12
    .line 13
    invoke-direct {v0, v1}, Lcom/pspdfkit/ui/search/SearchResultHighlighter;-><init>(Landroid/content/Context;)V

    .line 14
    .line 15
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->s1:Lcom/pspdfkit/ui/search/SearchResultHighlighter;

    .line 16
    .line 17
    new-instance v0, Ltyc;

    .line 18
    .line 19
    .line 20
    invoke-direct {v0}, Ltyc;-><init>()V

    .line 21
    .line 22
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->u1:Ltyc;

    .line 23
    .line 24
    new-instance v0, Larb;

    .line 25
    .line 26
    .line 27
    invoke-direct {v0, p0}, Larb;-><init>(Ljava/lang/Object;)V

    .line 28
    .line 29
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->x1:Larb;

    .line 30
    .line 31
    new-instance v0, Ltsc;

    .line 32
    const/4 v1, 0x1

    .line 33
    .line 34
    .line 35
    invoke-direct {v0, v1, p0}, Ltsc;-><init>(ILjava/lang/Object;)V

    .line 36
    .line 37
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->y1:Ltsc;

    .line 38
    .line 39
    new-instance v0, Ldzc;

    .line 40
    .line 41
    .line 42
    invoke-direct {v0, p0}, Ldzc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;)V

    .line 43
    .line 44
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->C1:Ldzc;

    .line 45
    return-void
.end method

.method public static E0(Lcom/scribd/app/viewer/PDFViewFragment;)V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 3
    .line 4
    iget-object v0, v0, Lukc;->b:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Lg10;

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Lr1k;->O(Lg10;)Ljava/lang/String;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    .line 13
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    const v1, 0x7f1300c2

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v1, v0}, Landroidx/fragment/app/Fragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 25
    move-result-object v1

    .line 26
    const/4 v2, 0x0

    .line 27
    .line 28
    .line 29
    invoke-static {v1, v0, v2}, Lufg;->p(Landroid/view/View;Ljava/lang/CharSequence;I)Lufg;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    sget v1, Lcom/pspdfkit/R$string;->pspdf__undo:I

    .line 33
    .line 34
    new-instance v3, Lyyc;

    .line 35
    const/4 v4, 0x1

    .line 36
    .line 37
    .line 38
    invoke-direct {v3, p0, v4}, Lyyc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1, v3}, Lufg;->q(ILandroid/view/View$OnClickListener;)V

    .line 42
    .line 43
    new-instance v1, Lazc;

    .line 44
    .line 45
    .line 46
    invoke-direct {v1, v2, p0}, Lazc;-><init>(ILjava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, Lga1;->a(Lazc;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0}, Lga1;->l()V

    .line 53
    return-void
.end method

.method public static F0(Ljava/util/ArrayList;Ljava/util/List;)V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    move-result-object p1

    .line 5
    .line 6
    .line 7
    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_39

    .line 11
    .line 12
    .line 13
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    check-cast v0, Lcom/pspdfkit/document/OutlineElement;

    .line 17
    .line 18
    new-instance v1, Ll6d;

    .line 19
    .line 20
    .line 21
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Lcom/pspdfkit/document/OutlineElement;->getAction()Lcom/pspdfkit/annotations/actions/Action;

    .line 25
    move-result-object v2

    .line 26
    .line 27
    if-eqz v2, :cond_21

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lcom/pspdfkit/document/OutlineElement;->getAction()Lcom/pspdfkit/annotations/actions/Action;

    .line 31
    move-result-object v2

    .line 32
    .line 33
    iput-object v2, v1, Ll6d;->a:Lcom/pspdfkit/annotations/actions/Action;

    .line 34
    .line 35
    .line 36
    :cond_21
    invoke-virtual {v0}, Lcom/pspdfkit/document/OutlineElement;->getTitle()Ljava/lang/String;

    .line 37
    move-result-object v2

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v2}, Ll6d;->b(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Lcom/pspdfkit/document/OutlineElement;->getChildren()Ljava/util/List;

    .line 47
    move-result-object v1

    .line 48
    .line 49
    if-eqz v1, :cond_4

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0}, Lcom/pspdfkit/document/OutlineElement;->getChildren()Ljava/util/List;

    .line 53
    move-result-object v0

    .line 54
    .line 55
    .line 56
    invoke-static {p0, v0}, Lcom/scribd/app/viewer/PDFViewFragment;->F0(Ljava/util/ArrayList;Ljava/util/List;)V

    .line 57
    goto :goto_4

    .line 58
    :cond_39
    return-void
.end method

.method public static J0(Lbd;)V
    .registers 1

    .line 1
    .line 2
    if-eqz p0, :cond_5

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0}, Lbd;->a()V

    .line 6
    :cond_5
    return-void
.end method


# virtual methods
.method public final A(I)V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    const-string v1, "Scribd-PDF"

    .line 5
    .line 6
    if-nez v0, :cond_c

    .line 7
    .line 8
    const-string p0, "Can\'t go to chapter because PDF fragment is null"

    .line 9
    .line 10
    .line 11
    invoke-static {v1, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    .line 14
    .line 15
    :cond_c
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    if-eqz v0, :cond_56

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    check-cast v0, Ljava/util/ArrayList;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 28
    move-result v0

    .line 29
    .line 30
    if-eqz v0, :cond_1f

    .line 31
    goto :goto_56

    .line 32
    .line 33
    :cond_1f
    iput p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z0:I

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 37
    move-result-object v0

    .line 38
    .line 39
    check-cast v0, Ljava/util/ArrayList;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 43
    move-result-object v0

    .line 44
    .line 45
    check-cast v0, Ll6d;

    .line 46
    .line 47
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    .line 48
    .line 49
    if-nez v1, :cond_37

    .line 50
    .line 51
    const-string p0, "pdfDocument null in goToChapter"

    .line 52
    .line 53
    .line 54
    invoke-static {p0}, Lu2j;->L(Ljava/lang/String;)V

    .line 55
    return-void

    .line 56
    .line 57
    :cond_37
    iget-object v0, v0, Ll6d;->a:Lcom/pspdfkit/annotations/actions/Action;

    .line 58
    .line 59
    if-nez v0, :cond_50

    .line 60
    .line 61
    const-string v0, "No action for chapter "

    .line 62
    .line 63
    const-string v1, " in doc "

    .line 64
    .line 65
    .line 66
    invoke-static {p1, v0, v1}, Lsrf;->q(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    move-result-object p1

    .line 68
    .line 69
    iget p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    move-result-object p0

    .line 77
    .line 78
    .line 79
    invoke-static {p0}, Lu2j;->L(Ljava/lang/String;)V

    .line 80
    return-void

    .line 81
    .line 82
    :cond_50
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, v0}, Lcom/pspdfkit/ui/PdfFragment;->executeAction(Lcom/pspdfkit/annotations/actions/Action;)V

    .line 86
    return-void

    .line 87
    .line 88
    :cond_56
    :goto_56
    const-string p0, "Can\'t go to chapter because chapters are null or empty"

    .line 89
    .line 90
    .line 91
    invoke-static {v1, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    return-void
.end method

.method public final B()V
    .registers 3

    .line 1
    .line 2
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 3
    .line 4
    const/high16 v1, 0x3f800000    # 1.0f

    .line 5
    sub-float/2addr v0, v1

    .line 6
    const/4 v1, 0x1

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, v0, v1}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    .line 10
    return-void
.end method

.method public final C(I)V
    .registers 3

    .line 1
    int-to-float p1, p1

    .line 2
    const/4 v0, 0x0

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1, v0}, Lcom/scribd/app/viewer/PDFViewFragment;->M0(FZ)V

    .line 6
    return-void
.end method

.method public final D()V
    .registers 3

    .line 1
    .line 2
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 3
    .line 4
    const/high16 v1, 0x3f800000    # 1.0f

    .line 5
    add-float/2addr v0, v1

    .line 6
    const/4 v1, 0x1

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, v0, v1}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    .line 10
    return-void
.end method

.method public final E()V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 3
    .line 4
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 5
    .line 6
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 7
    const/4 v1, 0x0

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 11
    .line 12
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 13
    .line 14
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 15
    .line 16
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p0}, Lcom/scribd/app/ui/HistorySeekBar;->setHistorySeekBarOnChangeListener(Lr29;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 23
    move-result-object v0

    .line 24
    .line 25
    .line 26
    const v2, 0x7f0a08a1

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    check-cast v0, Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 33
    .line 34
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->B1:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    .line 41
    move-result-object v0

    .line 42
    .line 43
    .line 44
    const v1, 0x7f070742

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 48
    move-result v0

    .line 49
    .line 50
    iput v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->n1:I

    .line 51
    return-void
.end method

.method public final G()V
    .registers 2

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->H1:Z

    .line 3
    .line 4
    if-eqz v0, :cond_11

    .line 5
    .line 6
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/pspdfkit/ui/search/PdfSearchViewModular;->hide()V

    .line 10
    const/4 v0, 0x0

    .line 11
    .line 12
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->H1:Z

    .line 13
    const/4 v0, 0x1

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->x0(Z)V

    .line 17
    return-void

    .line 18
    .line 19
    .line 20
    :cond_11
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->G()V

    .line 21
    return-void
.end method

.method public final G0()V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lscf;->N()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_33

    .line 9
    .line 10
    new-instance v0, Landroid/graphics/Paint;

    .line 11
    .line 12
    .line 13
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 14
    .line 15
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    .line 16
    .line 17
    iget-object v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->A1:Lxnh;

    .line 18
    .line 19
    check-cast v2, Lznh;

    .line 20
    .line 21
    iget-object v2, v2, Lznh;->j:Ltnh;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v2}, Ltnh;->t()I

    .line 25
    move-result v2

    .line 26
    .line 27
    iget-object v3, p0, Lcom/scribd/app/viewer/PDFViewFragment;->A1:Lxnh;

    .line 28
    .line 29
    check-cast v3, Lznh;

    .line 30
    .line 31
    iget-object v3, v3, Lznh;->b:Ltnh;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v3}, Ltnh;->t()I

    .line 35
    move-result v3

    .line 36
    .line 37
    .line 38
    invoke-static {v2, v3}, Ll5b;->h(II)Landroid/graphics/ColorMatrix;

    .line 39
    move-result-object v2

    .line 40
    .line 41
    .line 42
    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 46
    .line 47
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->B1:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 48
    const/4 v2, 0x2

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, v2, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 52
    .line 53
    :cond_33
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->A1:Lxnh;

    .line 54
    .line 55
    check-cast v0, Lznh;

    .line 56
    .line 57
    iget-object v0, v0, Lznh;->m:Ltnh;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Ltnh;->t()I

    .line 61
    move-result v0

    .line 62
    .line 63
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->u1:Ltyc;

    .line 64
    .line 65
    iput v0, v1, Ltyc;->b:I

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1}, Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;->notifyDrawablesChanged()V

    .line 69
    .line 70
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->A1:Lxnh;

    .line 71
    .line 72
    check-cast v0, Lznh;

    .line 73
    .line 74
    iget-object v0, v0, Lznh;->n:Ltnh;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0}, Ltnh;->t()I

    .line 78
    move-result v0

    .line 79
    .line 80
    iput v0, v1, Ltyc;->c:I

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;->notifyDrawablesChanged()V

    .line 84
    .line 85
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 89
    move-result-object v1

    .line 90
    .line 91
    .line 92
    const v2, 0x7f06055d

    .line 93
    .line 94
    .line 95
    invoke-static {v1, v2}, Luv4;->getColor(Landroid/content/Context;I)I

    .line 96
    move-result v1

    .line 97
    .line 98
    iput v1, v0, Lwyc;->d:I

    .line 99
    .line 100
    sget-object v2, Lwyc;->l:Landroid/graphics/drawable/Drawable;

    .line 101
    .line 102
    .line 103
    invoke-static {v2, v1}, Ll6j;->B(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 104
    move-result-object v2

    .line 105
    .line 106
    .line 107
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    .line 109
    sput-object v2, Lwyc;->l:Landroid/graphics/drawable/Drawable;

    .line 110
    .line 111
    sget-object v2, Lwyc;->m:Landroid/graphics/drawable/Drawable;

    .line 112
    .line 113
    .line 114
    invoke-static {v2, v1}, Ll6j;->B(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 115
    move-result-object v1

    .line 116
    .line 117
    .line 118
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    sput-object v1, Lwyc;->m:Landroid/graphics/drawable/Drawable;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0}, Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;->notifyDrawablesChanged()V

    .line 124
    .line 125
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0}, Lscf;->N()Z

    .line 129
    move-result v0

    .line 130
    .line 131
    if-eqz v0, :cond_90

    .line 132
    .line 133
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 134
    .line 135
    iget-object p0, p0, Lsb6;->m:Landroid/view/View;

    .line 136
    .line 137
    if-eqz p0, :cond_90

    .line 138
    .line 139
    sget-object v0, Lspi;->a:Ljava/util/LinkedHashMap;

    .line 140
    .line 141
    const/16 v0, 0x8

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 145
    :cond_90
    return-void
.end method

.method public final H(Z)V
    .registers 9

    .line 1
    .line 2
    sget-object v0, Lsv7;->a:Lsv7;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->F(Lsv7;)Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-eqz v0, :cond_9

    .line 9
    return-void

    .line 10
    .line 11
    .line 12
    :cond_9
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o()V

    .line 13
    .line 14
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 15
    .line 16
    iget v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 17
    .line 18
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 19
    float-to-int v6, v0

    .line 20
    .line 21
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 22
    .line 23
    const-string v2, "document_type"

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v2}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    move-result-object v2

    .line 28
    .line 29
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Lscf;->i()Ljava/lang/String;

    .line 33
    move-result-object v4

    .line 34
    move v5, p1

    .line 35
    .line 36
    .line 37
    invoke-virtual/range {v1 .. v6}, Loxb;->i(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 38
    return-void
.end method

.method public final H0()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    .line 3
    .line 4
    if-eqz v0, :cond_51

    .line 5
    .line 6
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    .line 13
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    move-result v1

    .line 15
    .line 16
    if-eqz v1, :cond_51

    .line 17
    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    move-result-object v1

    .line 21
    .line 22
    check-cast v1, Lg10;

    .line 23
    .line 24
    iget-object v2, v1, Lg10;->g:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 25
    .line 26
    sget-object v3, Lcom/scribd/dataia/room/model/AnnotationType;->PDF_NOTE:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 27
    .line 28
    if-ne v2, v3, :cond_a

    .line 29
    .line 30
    iget v2, v1, Lg10;->d:I

    .line 31
    .line 32
    iget-object v3, p0, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    .line 33
    .line 34
    .line 35
    invoke-interface {v3}, Lcom/pspdfkit/document/PdfDocument;->getPageCount()I

    .line 36
    move-result v3

    .line 37
    .line 38
    if-ge v2, v3, :cond_a

    .line 39
    .line 40
    iget-object v2, v1, Lg10;->l:[Li8d;

    .line 41
    array-length v2, v2

    .line 42
    .line 43
    if-nez v2, :cond_4b

    .line 44
    .line 45
    new-instance v2, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    const-string v3, "Empty PdfRects for annotation: "

    .line 48
    .line 49
    .line 50
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    iget-wide v3, v1, Lg10;->m:J

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    const-string v1, " on document: "

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 63
    .line 64
    .line 65
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 69
    move-result-object v1

    .line 70
    .line 71
    const-string v2, "Scribd-PDF"

    .line 72
    .line 73
    .line 74
    invoke-static {v2, v1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    goto :goto_a

    .line 76
    .line 77
    :cond_4b
    iget-object v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v2, v1}, Lwyc;->b(Lg10;)V

    .line 81
    goto :goto_a

    .line 82
    :cond_51
    return-void
.end method

.method public final I0()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 3
    .line 4
    iget-object v0, v0, Lukc;->b:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Lg10;

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Le2k;->w(Lg10;)Z

    .line 10
    move-result v0

    .line 11
    .line 12
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 13
    .line 14
    if-eqz v0, :cond_7b

    .line 15
    .line 16
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->w1:Lpo5;

    .line 17
    .line 18
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 19
    .line 20
    iget-object v2, v2, Lukc;->b:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v2, Lg10;

    .line 23
    .line 24
    iget-wide v2, v2, Lg10;->m:J

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v2, v3}, Lpo5;->s(J)V

    .line 28
    .line 29
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 30
    .line 31
    iget-object v0, v0, Lukc;->c:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v0, Ljava/util/Set;

    .line 34
    .line 35
    if-eqz v0, :cond_a1

    .line 36
    .line 37
    .line 38
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 39
    move-result v0

    .line 40
    .line 41
    if-nez v0, :cond_a1

    .line 42
    .line 43
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 44
    .line 45
    iget-object v0, v0, Lukc;->c:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v0, Ljava/util/Set;

    .line 48
    .line 49
    iget-object v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->y1:Ltsc;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 56
    move-result-object v0

    .line 57
    .line 58
    .line 59
    :goto_38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    move-result v3

    .line 61
    .line 62
    if-eqz v3, :cond_4e

    .line 63
    .line 64
    .line 65
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    move-result-object v3

    .line 67
    .line 68
    check-cast v3, Lg10;

    .line 69
    .line 70
    iget-object v4, v2, Ltsc;->b:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v4, Lcom/scribd/app/viewer/PDFViewFragment;

    .line 73
    .line 74
    iget-object v4, v4, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v4, v3}, Lwyc;->c(Lg10;)V

    .line 78
    goto :goto_38

    .line 79
    .line 80
    :cond_4e
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 81
    .line 82
    iget-object v0, v0, Lukc;->c:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v0, Ljava/util/Set;

    .line 85
    .line 86
    .line 87
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 88
    move-result-object v0

    .line 89
    .line 90
    .line 91
    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 92
    move-result v2

    .line 93
    .line 94
    if-eqz v2, :cond_6a

    .line 95
    .line 96
    .line 97
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 98
    move-result-object v2

    .line 99
    .line 100
    check-cast v2, Lg10;

    .line 101
    .line 102
    iget-object v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v3, v2}, Loxb;->h(Lg10;)V

    .line 106
    goto :goto_58

    .line 107
    .line 108
    :cond_6a
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 109
    .line 110
    iget-object v0, v0, Lukc;->c:Ljava/lang/Object;

    .line 111
    .line 112
    check-cast v0, Ljava/util/Set;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 116
    .line 117
    .line 118
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 119
    move-result v0

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->t0(I)V

    .line 123
    goto :goto_a1

    .line 124
    .line 125
    :cond_7b
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 126
    .line 127
    iget-object v0, v0, Lukc;->b:Ljava/lang/Object;

    .line 128
    .line 129
    check-cast v0, Lg10;

    .line 130
    .line 131
    .line 132
    invoke-static {v0}, Le2k;->x(Lg10;)Z

    .line 133
    move-result v0

    .line 134
    .line 135
    if-eqz v0, :cond_a1

    .line 136
    .line 137
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 138
    .line 139
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 140
    .line 141
    iget-object v2, v2, Lukc;->b:Ljava/lang/Object;

    .line 142
    .line 143
    check-cast v2, Lg10;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v0, v2}, Loxb;->h(Lg10;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 150
    move-result-object v0

    .line 151
    .line 152
    if-eqz v0, :cond_a1

    .line 153
    .line 154
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 155
    .line 156
    iget-object v2, v2, Lukc;->b:Ljava/lang/Object;

    .line 157
    .line 158
    check-cast v2, Lg10;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0, v2}, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->u(Lg10;)V

    .line 162
    .line 163
    .line 164
    :cond_a1
    :goto_a1
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 165
    move-result-object p0

    .line 166
    .line 167
    if-eqz p0, :cond_de

    .line 168
    .line 169
    iget-object v0, p0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 170
    .line 171
    .line 172
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 173
    .line 174
    iget-object v0, p0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 175
    .line 176
    .line 177
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 178
    .line 179
    .line 180
    invoke-virtual {p0}, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->q()Lsx3;

    .line 181
    move-result-object v0

    .line 182
    .line 183
    iget-object v1, p0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->t:Lk20;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 187
    move-result-object v2

    .line 188
    .line 189
    .line 190
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 191
    .line 192
    .line 193
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 194
    .line 195
    iget-object v1, v1, Ln5;->b:Ljava/lang/Object;

    .line 196
    .line 197
    check-cast v1, Landroid/content/SharedPreferences;

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 201
    .line 202
    .line 203
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 204
    move-result-object v1

    .line 205
    .line 206
    const-string v3, "annotations_sort_pref"

    .line 207
    .line 208
    .line 209
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 210
    .line 211
    .line 212
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 213
    .line 214
    iget-object v1, p0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 215
    .line 216
    iget-object v0, v0, Lsx3;->b:Ljava/util/Comparator;

    .line 217
    .line 218
    .line 219
    invoke-interface {v1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 220
    .line 221
    .line 222
    invoke-virtual {p0}, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->w()V

    .line 223
    :cond_de
    return-void
.end method

.method public final J(Z)V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    .line 3
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 4
    .line 5
    if-nez p1, :cond_8

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->O0()V

    .line 9
    .line 10
    .line 11
    :cond_8
    invoke-super {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->J(Z)V

    .line 12
    return-void
.end method

.method public final K0(FZ)V
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    .line 3
    .line 4
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    .line 5
    move-result p1

    .line 6
    .line 7
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 8
    .line 9
    add-int/lit8 v0, v0, -0x1

    .line 10
    int-to-float v0, v0

    .line 11
    .line 12
    .line 13
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    .line 14
    move-result p1

    .line 15
    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v1, "jumpToPage - page: "

    .line 19
    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    const-string v1, "Scribd-PDF"

    .line 31
    .line 32
    .line 33
    invoke-static {v1, v0}, Lu2j;->V(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    .line 35
    iput p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/scribd/app/viewer/PDFViewFragment;->M0(FZ)V

    .line 39
    return-void
.end method

.method public final L()V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    iget-boolean v0, v0, Lscf;->j:Z

    .line 5
    .line 6
    if-nez v0, :cond_18

    .line 7
    .line 8
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 9
    const/4 v1, 0x4

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Lfn6;->a(I)V

    .line 13
    .line 14
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 15
    .line 16
    sget-object v1, Lbgi;->B:Lbgi;

    .line 17
    .line 18
    iput-object v1, v0, Lfn6;->d:Lbgi;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D0()Z

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->u()V

    .line 25
    :cond_18
    return-void
.end method

.method public final L0(I)V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    if-nez v0, :cond_c

    .line 5
    .line 6
    const-string p0, "Scribd-PDF"

    .line 7
    .line 8
    const-string p1, "Can\'t scroll to page top because PDF fragment is null"

    .line 9
    .line 10
    .line 11
    invoke-static {p0, p1}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    .line 14
    :cond_c
    iget v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 15
    float-to-int v1, v1

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->getZoomScale(I)F

    .line 19
    move-result v0

    .line 20
    .line 21
    const/high16 v1, 0x3f800000    # 1.0f

    .line 22
    .line 23
    cmpl-float v0, v0, v1

    .line 24
    .line 25
    if-gtz v0, :cond_3d

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->j0()Z

    .line 29
    move-result v0

    .line 30
    .line 31
    if-nez v0, :cond_20

    .line 32
    goto :goto_3d

    .line 33
    .line 34
    :cond_20
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->t1:Lvm6;

    .line 35
    .line 36
    if-eqz v0, :cond_30

    .line 37
    const/4 v1, 0x1

    .line 38
    .line 39
    new-array v1, v1, [Ly7i;

    .line 40
    const/4 v2, 0x0

    .line 41
    .line 42
    aput-object v0, v1, v2

    .line 43
    .line 44
    .line 45
    invoke-static {v1}, Lz7i;->c([Ly7i;)V

    .line 46
    const/4 v0, 0x0

    .line 47
    .line 48
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->t1:Lvm6;

    .line 49
    .line 50
    :cond_30
    new-instance v0, Lvm6;

    .line 51
    const/4 v1, 0x2

    .line 52
    .line 53
    .line 54
    invoke-direct {v0, p0, p1, v1}, Lvm6;-><init>(Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;II)V

    .line 55
    .line 56
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->t1:Lvm6;

    .line 57
    .line 58
    const-wide/16 p0, 0x12c

    .line 59
    .line 60
    .line 61
    invoke-static {v0, p0, p1}, Lz7i;->b(Ly7i;J)V

    .line 62
    :cond_3d
    :goto_3d
    return-void
.end method

.method public final M0(FZ)V
    .registers 5

    .line 1
    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    const-string v1, "setPage: "

    .line 5
    .line 6
    .line 7
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    const-string v1, "Scribd-PDF"

    .line 17
    .line 18
    .line 19
    invoke-static {v1, v0}, Lu2j;->V(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 22
    .line 23
    if-nez v0, :cond_1d

    .line 24
    .line 25
    const-string p0, "Can\'t set page because PDF fragment is null"

    .line 26
    .line 27
    .line 28
    invoke-static {v1, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    return-void

    .line 30
    .line 31
    .line 32
    :cond_1d
    invoke-virtual {v0}, Lcom/pspdfkit/ui/PdfFragment;->getDocument()Lcom/pspdfkit/document/PdfDocument;

    .line 33
    move-result-object v0

    .line 34
    .line 35
    if-nez v0, :cond_29

    .line 36
    .line 37
    const-string p0, "document is null, skipping setPage()"

    .line 38
    .line 39
    .line 40
    invoke-static {v1, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    return-void

    .line 42
    :cond_29
    const/4 v0, 0x0

    .line 43
    .line 44
    cmpg-float v0, p1, v0

    .line 45
    .line 46
    if-gez v0, :cond_45

    .line 47
    .line 48
    new-instance p0, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    const-string p2, "page: "

    .line 51
    .line 52
    .line 53
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    const-string p1, " invalid page selection, skipping setPage()"

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    move-result-object p0

    .line 66
    .line 67
    .line 68
    invoke-static {v1, p0}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    return-void

    .line 70
    .line 71
    :cond_45
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 72
    .line 73
    add-int/lit8 v0, v0, -0x1

    .line 74
    int-to-float v0, v0

    .line 75
    .line 76
    cmpl-float v0, p1, v0

    .line 77
    .line 78
    if-lez v0, :cond_52

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->W()V

    .line 82
    return-void

    .line 83
    .line 84
    :cond_52
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 85
    float-to-int p1, p1

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0, p1, p2}, Lcom/pspdfkit/ui/PdfFragment;->setPageIndex(IZ)V

    .line 89
    return-void
.end method

.method public final N()Z
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->D1:Ljava/util/ArrayList;

    .line 3
    .line 4
    if-eqz p0, :cond_c

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 8
    move-result p0

    .line 9
    .line 10
    if-nez p0, :cond_c

    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final N0(Lsh8;)V
    .registers 10

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0394()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0395()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 4
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0396(Ljava/lang/Object;)V

    .line 5
    .line 6
    const-string v1, "PDFViewFragment"

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0397()V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 10
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0398(Ljava/lang/Object;)V

    .line 11
    .line 12
    check-cast v0, Lcom/pspdfkit/ui/PdfFragment;

    .line 13
    const/4 v2, 0x0

    .line 14
    .line 15
    const-string v3, "Scribd-PDF"

    .line 16
    .line 17
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0399()V

    if-eqz v0, :cond_92

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0400()V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0401()V

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    .line 21
    move-result v4

    invoke-static/range {v4 .. v4}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0402(Z)V

    .line 22
    .line 23
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0403()V

    if-eqz v4, :cond_92

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0404()V

    .line 24
    .line 25
    const-string p1, "Reusing existing PdfFragment after config change"

    .line 26
    .line 27
    .line 28
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0405()V

    invoke-static {v3, p1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0406()V

    .line 29
    .line 30
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 31
    .line 32
    const-string p1, "Re-adding document listener and text selection listener on setUpFragment()"

    .line 33
    .line 34
    .line 35
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0407()V

    invoke-static {v3, p1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0408()V

    .line 36
    .line 37
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 38
    .line 39
    new-instance v0, Lbzc;

    .line 40
    .line 41
    .line 42
    invoke-direct {v0, p0, v2}, Lbzc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;Z)V

    .line 43
    .line 44
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->J1:Lbzc;

    .line 45
    .line 46
    .line 47
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0409()V

    invoke-virtual {p1, v0}, Lcom/pspdfkit/ui/PdfFragment;->addDocumentListener(Lcom/pspdfkit/listeners/DocumentListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0410()V

    .line 48
    .line 49
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 50
    .line 51
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->C1:Ldzc;

    .line 52
    .line 53
    .line 54
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0411()V

    invoke-virtual {p1, v0}, Lcom/pspdfkit/ui/PdfFragment;->addOnTextSelectionChangeListener(Lcom/pspdfkit/ui/special_mode/manager/TextSelectionManager$OnTextSelectionChangeListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0412()V

    .line 55
    .line 56
    .line 57
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0413()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    .line 58
    move-result-object p1

    invoke-static/range {p1 .. p1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0414(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0415()V

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 62
    move-result-object p1

    invoke-static/range {p1 .. p1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0416(Ljava/lang/Object;)V

    .line 63
    .line 64
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0417()V

    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/PDFViewFragment;->L0(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0418()V

    .line 68
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0419()V

    return-void

    .line 69
    .line 70
    .line 71
    :cond_92
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0420()V

    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->j0()Z

    .line 72
    move-result v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0421(Z)V

    .line 73
    .line 74
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0422()V

    if-eqz v0, :cond_b8

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0423()V

    .line 75
    .line 76
    sget-object v0, Lcom/pspdfkit/configuration/page/PageScrollMode;->CONTINUOUS:Lcom/pspdfkit/configuration/page/PageScrollMode;

    .line 77
    .line 78
    sget-object v4, Lcom/pspdfkit/configuration/page/PageFitMode;->FIT_TO_WIDTH:Lcom/pspdfkit/configuration/page/PageFitMode;

    .line 79
    .line 80
    sget-object v5, Lcom/pspdfkit/configuration/page/PageScrollDirection;->VERTICAL:Lcom/pspdfkit/configuration/page/PageScrollDirection;

    .line 81
    .line 82
    iget-object v6, p0, Lcom/scribd/app/viewer/PDFViewFragment;->B1:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 83
    .line 84
    sget-object v7, Leef;->b:Leef;

    .line 85
    .line 86
    .line 87
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0424()V

    invoke-virtual {v6, v7}, Lcom/scribd/app/ui/ScrollDetectingFrameLayout;->setDirection(Leef;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0425()V

    .line 88
    goto :goto_cb

    .line 89
    .line 90
    :cond_b8
    sget-object v0, Lcom/pspdfkit/configuration/page/PageScrollMode;->PER_PAGE:Lcom/pspdfkit/configuration/page/PageScrollMode;

    .line 91
    .line 92
    sget-object v4, Lcom/pspdfkit/configuration/page/PageFitMode;->FIT_TO_SCREEN:Lcom/pspdfkit/configuration/page/PageFitMode;

    .line 93
    .line 94
    sget-object v5, Lcom/pspdfkit/configuration/page/PageScrollDirection;->HORIZONTAL:Lcom/pspdfkit/configuration/page/PageScrollDirection;

    .line 95
    .line 96
    iget-object v6, p0, Lcom/scribd/app/viewer/PDFViewFragment;->B1:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 97
    .line 98
    sget-object v7, Leef;->a:Leef;

    .line 99
    .line 100
    .line 101
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0426()V

    invoke-virtual {v6, v7}, Lcom/scribd/app/ui/ScrollDetectingFrameLayout;->setDirection(Leef;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0427()V

    .line 102
    .line 103
    :goto_cb
    new-instance v6, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 104
    .line 105
    .line 106
    invoke-direct {v6}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0428()V

    invoke-virtual {v6, v0}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->scrollMode(Lcom/pspdfkit/configuration/page/PageScrollMode;)Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 110
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0429(Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0430()V

    invoke-virtual {v0, v4}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->fitMode(Lcom/pspdfkit/configuration/page/PageFitMode;)Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 114
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0431(Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0432()V

    invoke-virtual {v0, v5}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->scrollDirection(Lcom/pspdfkit/configuration/page/PageScrollDirection;)Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 118
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0433(Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0434()V

    invoke-virtual {v0, v2}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->textSelectionPopupToolbarEnabled(Z)Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 122
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0435(Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0436()V

    invoke-virtual {v0, v2}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->contentEditingEnabled(Z)Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 126
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0437(Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0438()V

    invoke-virtual {v0, v2}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->scrollOnEdgeTapEnabled(Z)Lcom/pspdfkit/configuration/PdfConfiguration$Builder;

    .line 130
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0439(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0440()V

    invoke-virtual {v0}, Lcom/pspdfkit/configuration/PdfConfiguration$Builder;->build()Lcom/pspdfkit/configuration/PdfConfiguration;

    .line 134
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0441(Ljava/lang/Object;)V

    .line 135
    .line 136
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->L1:Lcom/pspdfkit/configuration/PdfConfiguration;

    .line 137
    .line 138
    sget-object v0, Lxyd;->a:Lxyd;

    .line 139
    .line 140
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 141
    .line 142
    .line 143
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0442()V

    invoke-static {v0}, Lkak;->D(I)Ljava/lang/String;

    .line 144
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0443(Ljava/lang/Object;)V

    .line 145
    const/4 v4, 0x1

    .line 146
    .line 147
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0444()V

    if-eqz v0, :cond_131

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0445()V

    .line 148
    move v5, v4

    .line 149
    goto :goto_132

    .line 150
    :cond_131
    move v5, v2

    .line 151
    .line 152
    :goto_132
    new-instance v6, Ljava/lang/StringBuilder;

    .line 153
    .line 154
    const-string v7, "Opening PDF - DRM: "

    .line 155
    .line 156
    .line 157
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0446()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    const-string v7, "; documentId "

    .line 163
    .line 164
    .line 165
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0447()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    iget v7, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 168
    .line 169
    .line 170
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0448()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0449()V

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 174
    move-result-object v6

    invoke-static/range {v6 .. v6}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0450(Ljava/lang/Object;)V

    .line 175
    .line 176
    .line 177
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0451()V

    invoke-static {v3, v6}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0452()V

    .line 178
    .line 179
    .line 180
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0453()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 181
    move-result-object v6

    invoke-static/range {v6 .. v6}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0454(Ljava/lang/Object;)V

    .line 182
    .line 183
    iget v7, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 184
    .line 185
    .line 186
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0455()V

    invoke-static {v7, v6}, Lvd6;->r(ILandroid/content/Context;)Ljava/io/File;

    .line 187
    move-result-object v6

    invoke-static/range {v6 .. v6}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0456(Ljava/lang/Object;)V

    .line 188
    const/4 v7, 0x0

    .line 189
    .line 190
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0457()V

    if-nez v6, :cond_1d6

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0458()V

    .line 191
    .line 192
    iget-boolean p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 193
    .line 194
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0459()V

    if-eqz p1, :cond_19a

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0460()V

    .line 195
    .line 196
    const-string p0, "setUpFragment: document is queued or downloading"

    .line 197
    .line 198
    .line 199
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0461()V

    invoke-static {v3, p0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0462()V

    .line 200
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0463()V

    return-void

    .line 201
    .line 202
    :cond_19a
    const-string p1, "pdfFile is null"

    .line 203
    .line 204
    .line 205
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0464()V

    invoke-static {v3, p1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0465()V

    .line 206
    .line 207
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 208
    const/4 v0, 0x4

    .line 209
    .line 210
    .line 211
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0466()V

    invoke-static {p1, v0}, Lvmj;->s(II)Ljava/util/HashMap;

    .line 212
    move-result-object p1

    invoke-static/range {p1 .. p1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0467(Ljava/lang/Object;)V

    .line 213
    .line 214
    sget-object v0, Lsaf;->d:Lgx8;

    .line 215
    .line 216
    const-string v0, "READER_RENDER_FAILED"

    .line 217
    .line 218
    .line 219
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0468()V

    invoke-static {v0, p1}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0469()V

    .line 220
    .line 221
    .line 222
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0470()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 223
    move-result-object p1

    invoke-static/range {p1 .. p1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0471(Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0472()V

    invoke-virtual {p0, v2, p1, v7}, Lcom/scribd/app/viewer/DocumentViewFragment;->v(ZLjava/lang/Integer;Landroid/content/Intent;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0473()V

    .line 227
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0474()V

    return-void

    .line 228
    .line 229
    :cond_1d6
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0475()V

    if-eqz v5, :cond_212

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0476()V

    .line 230
    .line 231
    const-string v5, "Creating new PDF fragment with encrypted document"

    .line 232
    .line 233
    .line 234
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0477()V

    invoke-static {v3, v5}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0478()V

    .line 235
    .line 236
    new-instance v5, Lqyc;

    .line 237
    .line 238
    iget v6, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 239
    .line 240
    .line 241
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0479()V

    invoke-static {v0}, Lkak;->E(Ljava/lang/String;)[B

    .line 242
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0480(Ljava/lang/Object;)V

    .line 243
    .line 244
    .line 245
    invoke-direct {v5, v0, v6}, Lqyc;-><init>([BI)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0481()V

    invoke-static {p0, v5}, Lcom/hitel/scribdlocal/LocalPdfs;->stageProvider(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0482()V

    .line 246
    .line 247
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->L1:Lcom/pspdfkit/configuration/PdfConfiguration;

    .line 248
    .line 249
    .line 250
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0483()V

    invoke-static {v5, v7, v0}, Lcom/pspdfkit/ui/PdfFragment;->newInstance(Lcom/pspdfkit/document/providers/DataProvider;Ljava/lang/String;Lcom/pspdfkit/configuration/PdfConfiguration;)Lcom/pspdfkit/ui/PdfFragment;

    .line 251
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0484(Ljava/lang/Object;)V

    .line 252
    .line 253
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 254
    goto :goto_23e

    .line 255
    .line 256
    :cond_212
    const-string v0, "Creating new PDF fragment with unencrypted document"

    .line 257
    .line 258
    .line 259
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0485()V

    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0486()V

    .line 260
    .line 261
    .line 262
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0487()V

    invoke-static {p0, v6}, Lcom/hitel/scribdlocal/LocalPdfs;->stageFile(Ljava/lang/Object;Ljava/io/File;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0488()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0489()V

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    .line 263
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0490(Ljava/lang/Object;)V

    .line 264
    .line 265
    iget-object v5, p0, Lcom/scribd/app/viewer/PDFViewFragment;->L1:Lcom/pspdfkit/configuration/PdfConfiguration;

    .line 266
    .line 267
    .line 268
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0491()V

    invoke-static {v0, v5}, Lcom/pspdfkit/ui/PdfFragment;->newInstance(Landroid/net/Uri;Lcom/pspdfkit/configuration/PdfConfiguration;)Lcom/pspdfkit/ui/PdfFragment;

    .line 269
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0492(Ljava/lang/Object;)V

    .line 270
    .line 271
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 272
    .line 273
    :goto_23e
    iput-boolean v4, p0, Lcom/scribd/app/viewer/PDFViewFragment;->q1:Z

    .line 274
    .line 275
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0493()V

    if-eqz p1, :cond_25e

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0494()V

    .line 276
    .line 277
    const-string v0, "Setting initial saved state on setUpFragment()"

    .line 278
    .line 279
    .line 280
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0495()V

    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0496()V

    .line 281
    .line 282
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 283
    .line 284
    .line 285
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0497()V

    invoke-virtual {v0, p1}, Landroidx/fragment/app/Fragment;->setInitialSavedState(Lsh8;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0498()V

    .line 286
    .line 287
    .line 288
    :cond_25e
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0499()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 289
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0500(Ljava/lang/Object;)V

    .line 290
    .line 291
    .line 292
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0501()V

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/z;

    .line 293
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0502(Ljava/lang/Object;)V

    .line 294
    .line 295
    .line 296
    const v5, 0x7f0a08a1

    .line 297
    .line 298
    iget-object v6, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 299
    .line 300
    .line 301
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0503()V

    invoke-virtual {v0, v5, v6, v1}, Landroidx/fragment/app/z;->k(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0504()V

    .line 302
    .line 303
    .line 304
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0505()V

    invoke-virtual {v0}, Landroidx/fragment/app/z;->g()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0506()V

    .line 305
    .line 306
    const-string v0, "Adding document listener and text selection listener on setUpFragment()"

    .line 307
    .line 308
    .line 309
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0507()V

    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0508()V

    .line 310
    .line 311
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 312
    .line 313
    new-instance v1, Lbzc;

    .line 314
    .line 315
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0509()V

    if-nez p1, :cond_2a2

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0510()V

    .line 316
    move v5, v4

    .line 317
    goto :goto_2a3

    .line 318
    :cond_2a2
    move v5, v2

    .line 319
    .line 320
    .line 321
    :goto_2a3
    invoke-direct {v1, p0, v5}, Lbzc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;Z)V

    .line 322
    .line 323
    iput-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->J1:Lbzc;

    .line 324
    .line 325
    .line 326
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0511()V

    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->addDocumentListener(Lcom/pspdfkit/listeners/DocumentListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0512()V

    .line 327
    .line 328
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 329
    .line 330
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->C1:Ldzc;

    .line 331
    .line 332
    .line 333
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0513()V

    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->addOnTextSelectionChangeListener(Lcom/pspdfkit/ui/special_mode/manager/TextSelectionManager$OnTextSelectionChangeListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0514()V

    .line 334
    .line 335
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 336
    .line 337
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->u1:Ltyc;

    .line 338
    .line 339
    .line 340
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0515()V

    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->addDrawableProvider(Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0516()V

    .line 341
    .line 342
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 343
    .line 344
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 345
    .line 346
    .line 347
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0517()V

    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->addDrawableProvider(Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0518()V

    .line 348
    .line 349
    .line 350
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0519()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    .line 351
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0520(Ljava/lang/Object;)V

    .line 352
    .line 353
    .line 354
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0521()V

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 355
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0522(Ljava/lang/Object;)V

    .line 356
    .line 357
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    .line 358
    .line 359
    .line 360
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0523()V

    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/PDFViewFragment;->L0(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0524()V

    .line 361
    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    const-string v1, "setUpFragment pdfFragment isAdded "

    .line 365
    .line 366
    .line 367
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 368
    .line 369
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 370
    .line 371
    .line 372
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0525()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    .line 373
    move-result p0

    invoke-static/range {p0 .. p0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0526(Z)V

    .line 374
    .line 375
    .line 376
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0527()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 377
    .line 378
    const-string p0, "; hasSavedState "

    .line 379
    .line 380
    .line 381
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0528()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    .line 383
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0529()V

    if-eqz p1, :cond_321

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0530()V

    .line 384
    move v2, v4

    .line 385
    .line 386
    .line 387
    :cond_321
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0531()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 388
    .line 389
    .line 390
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0532()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 391
    move-result-object p0

    invoke-static/range {p0 .. p0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0533(Ljava/lang/Object;)V

    .line 392
    .line 393
    .line 394
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0534()V

    invoke-static {v3, p0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0535()V

    .line 395
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0536()V

    return-void
.end method

.method public final O()V
    .registers 2

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->H1:Z

    .line 3
    .line 4
    if-eqz v0, :cond_5

    .line 5
    return-void

    .line 6
    .line 7
    .line 8
    :cond_5
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->O()V

    .line 9
    return-void
.end method

.method public final O0()V
    .registers 5

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->r1:Z

    .line 3
    .line 4
    if-eqz v0, :cond_c

    .line 5
    .line 6
    const-string p0, "Scribd-PDF"

    .line 7
    .line 8
    const-string v0, "Document already loading, skipping duplicate startLoadingDocumentFromFile"

    .line 9
    .line 10
    .line 11
    invoke-static {p0, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    :cond_c
    const/4 v0, 0x1

    .line 14
    .line 15
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->r1:Z

    .line 16
    .line 17
    const-string v1, "Scribd-PDF"

    .line 18
    .line 19
    new-instance v2, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v3, "start loading "

    .line 22
    .line 23
    .line 24
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    iget v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 27
    .line 28
    .line 29
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    move-result-object v2

    .line 34
    .line 35
    .line 36
    invoke-static {v1, v2}, Lu2j;->V(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-static {}, Lvk7;->b()Lvk7;

    .line 40
    move-result-object v1

    .line 41
    .line 42
    const-class v2, Llrg;

    .line 43
    .line 44
    iget-object v3, v1, Lvk7;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 45
    monitor-enter v3

    .line 46
    .line 47
    :try_start_2d
    iget-object v1, v1, Lvk7;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    move-result-object v1

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    move-result-object v1

    .line 56
    monitor-exit v3
    :try_end_38
    .catchall {:try_start_2d .. :try_end_38} :catchall_7e

    .line 57
    .line 58
    if-nez v1, :cond_7a

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 62
    move-result-object v1

    .line 63
    .line 64
    iget v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 65
    .line 66
    .line 67
    invoke-static {v2, v1}, Lwdb;->t(ILandroid/content/Context;)Lix1;

    .line 68
    move-result-object v1

    .line 69
    .line 70
    .line 71
    invoke-virtual {v1}, Lix1;->a()Z

    .line 72
    move-result v1

    .line 73
    .line 74
    if-eqz v1, :cond_5c

    .line 75
    .line 76
    new-array v0, v0, [Lscf;

    .line 77
    .line 78
    new-instance v1, Lq84;

    .line 79
    const/4 v2, 0x4

    .line 80
    .line 81
    .line 82
    invoke-direct {v1, v2, p0, v0}, Lq84;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 83
    .line 84
    new-instance v2, Lr84;

    .line 85
    const/4 v3, 0x6

    .line 86
    .line 87
    .line 88
    invoke-direct {v2, v3, p0, v0}, Lr84;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-static {v1, v2}, Lkp5;->b(Lip5;Ly7i;)V

    .line 92
    return-void

    .line 93
    .line 94
    :cond_5c
    const-string v1, "READER_RENDER_FAILED"

    .line 95
    .line 96
    iget v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 97
    const/4 v3, 0x5

    .line 98
    .line 99
    .line 100
    invoke-static {v2, v3}, Lvmj;->s(II)Ljava/util/HashMap;

    .line 101
    move-result-object v2

    .line 102
    .line 103
    sget-object v3, Lsaf;->d:Lgx8;

    .line 104
    .line 105
    .line 106
    invoke-static {v1, v2}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    .line 107
    .line 108
    .line 109
    const v1, 0x7f130b0c

    .line 110
    .line 111
    .line 112
    invoke-static {v1, v0}, Lfth;->c(II)V

    .line 113
    const/4 v1, 0x0

    .line 114
    .line 115
    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    move-result-object v1

    .line 118
    const/4 v2, 0x0

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0, v0, v1, v2}, Lcom/scribd/app/viewer/DocumentViewFragment;->v(ZLjava/lang/Integer;Landroid/content/Intent;)V

    .line 122
    return-void

    .line 123
    .line 124
    .line 125
    :cond_7a
    invoke-static {}, Ls1c;->h()V

    .line 126
    return-void

    .line 127
    :catchall_7e
    move-exception p0

    .line 128
    :try_start_7f
    monitor-exit v3
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    .line 129
    throw p0
.end method

.method public final S()Z
    .registers 2

    .line 1
    .line 2
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 3
    .line 4
    if-eqz v0, :cond_f

    .line 5
    .line 6
    iget p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 7
    .line 8
    add-int/lit8 v0, v0, -0x5

    .line 9
    int-to-float v0, v0

    .line 10
    .line 11
    cmpl-float p0, p0, v0

    .line 12
    .line 13
    if-ltz p0, :cond_f

    .line 14
    const/4 p0, 0x1

    .line 15
    return p0

    .line 16
    :cond_f
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public final U()Z
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->U()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->R:Lbd;

    .line 9
    .line 10
    if-nez p0, :cond_c

    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final V()Z
    .registers 7

    .line 1
    .line 2
    const-string v0, "Bad page index ("

    .line 3
    .line 4
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 5
    .line 6
    const-string v2, "Scribd-PDF"

    .line 7
    const/4 v3, 0x0

    .line 8
    .line 9
    if-nez v1, :cond_f

    .line 10
    .line 11
    const-string p0, "Can\'t scroll to end of page because PDF fragment is null"

    .line 12
    .line 13
    .line 14
    invoke-static {v2, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    return v3

    .line 16
    .line 17
    .line 18
    :cond_f
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 19
    move-result-object v1

    .line 20
    .line 21
    if-nez v1, :cond_16

    .line 22
    return v3

    .line 23
    .line 24
    :cond_16
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->L1:Lcom/pspdfkit/configuration/PdfConfiguration;

    .line 25
    const/4 v4, 0x1

    .line 26
    .line 27
    if-eqz v1, :cond_24

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/pspdfkit/configuration/PdfConfiguration;->getScrollDirection()Lcom/pspdfkit/configuration/page/PageScrollDirection;

    .line 31
    move-result-object v1

    .line 32
    .line 33
    sget-object v5, Lcom/pspdfkit/configuration/page/PageScrollDirection;->HORIZONTAL:Lcom/pspdfkit/configuration/page/PageScrollDirection;

    .line 34
    .line 35
    if-ne v1, v5, :cond_24

    .line 36
    return v4

    .line 37
    .line 38
    :cond_24
    new-instance v1, Landroid/graphics/PointF;

    .line 39
    const/4 v5, 0x0

    .line 40
    .line 41
    .line 42
    invoke-direct {v1, v5, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 43
    .line 44
    :try_start_2a
    iget-object v5, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v5}, Lcom/pspdfkit/ui/PdfFragment;->getPageIndex()I

    .line 48
    move-result v5

    .line 49
    .line 50
    if-ltz v5, :cond_50

    .line 51
    .line 52
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0}, Lcom/pspdfkit/ui/PdfFragment;->getViewProjection()Lcom/pspdfkit/projection/ViewProjection;

    .line 56
    move-result-object v0

    .line 57
    .line 58
    .line 59
    invoke-interface {v0, v1, v5}, Lcom/pspdfkit/projection/ViewProjection;->toViewPoint(Landroid/graphics/PointF;I)V

    .line 60
    .line 61
    iget v0, v1, Landroid/graphics/PointF;->y:F

    .line 62
    .line 63
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 67
    move-result-object p0

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 71
    move-result p0

    .line 72
    int-to-float p0, p0

    .line 73
    .line 74
    cmpg-float p0, v0, p0

    .line 75
    .line 76
    if-gtz p0, :cond_4d

    .line 77
    return v4

    .line 78
    :cond_4d
    return v3

    .line 79
    :catch_4e
    move-exception p0

    .line 80
    goto :goto_6d

    .line 81
    .line 82
    :cond_50
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 83
    .line 84
    new-instance v5, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 90
    .line 91
    .line 92
    invoke-virtual {p0}, Lcom/pspdfkit/ui/PdfFragment;->getPageIndex()I

    .line 93
    move-result p0

    .line 94
    .line 95
    .line 96
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    const-string p0, ")"

    .line 99
    .line 100
    .line 101
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    move-result-object p0

    .line 106
    .line 107
    .line 108
    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 109
    throw v1
    :try_end_6d
    .catch Ljava/lang/IllegalStateException; {:try_start_2a .. :try_end_6d} :catch_4e

    .line 110
    .line 111
    :goto_6d
    const-string v0, "Exception converting PDF coordinate to view coordinate"

    .line 112
    .line 113
    .line 114
    invoke-static {v4, v2, v0, p0}, Lu2j;->d0(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 115
    return v3
.end method

.method public final X(Lzrd;)V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Lzrd;->getOffset()D

    .line 4
    move-result-wide v0

    .line 5
    double-to-int p1, v0

    .line 6
    int-to-float p1, p1

    .line 7
    const/4 v0, 0x0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, v0}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    .line 11
    return-void
.end method

.method public final c0(Lg10;)V
    .registers 10

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-eqz v0, :cond_76

    .line 9
    .line 10
    .line 11
    invoke-super {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->c0(Lg10;)V

    .line 12
    .line 13
    iget-object v0, p1, Lg10;->g:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 14
    .line 15
    sget-object v1, Lcom/scribd/dataia/room/model/AnnotationType;->PDF_HIGHLIGHT:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 16
    .line 17
    if-ne v0, v1, :cond_19

    .line 18
    .line 19
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->w1:Lpo5;

    .line 20
    .line 21
    iget-wide v0, p1, Lg10;->m:J

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, v0, v1}, Lpo5;->s(J)V

    .line 25
    return-void

    .line 26
    .line 27
    :cond_19
    sget-object v1, Lcom/scribd/dataia/room/model/AnnotationType;->BOOKMARK:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 28
    .line 29
    if-ne v0, v1, :cond_37

    .line 30
    .line 31
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 32
    .line 33
    iget v4, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 34
    .line 35
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 36
    float-to-int v7, p1

    .line 37
    .line 38
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 39
    .line 40
    const-string v0, "document_type"

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v0}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    move-result-object v3

    .line 45
    .line 46
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Lscf;->i()Ljava/lang/String;

    .line 50
    move-result-object v5

    .line 51
    const/4 v6, 0x0

    .line 52
    .line 53
    .line 54
    invoke-virtual/range {v2 .. v7}, Loxb;->i(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 55
    return-void

    .line 56
    .line 57
    :cond_37
    sget-object v1, Lcom/scribd/dataia/room/model/AnnotationType;->PDF_NOTE:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 58
    .line 59
    if-ne v0, v1, :cond_76

    .line 60
    .line 61
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 62
    .line 63
    iget-object p0, p0, Loxb;->b:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast p0, Ltsc;

    .line 66
    .line 67
    iget-object p0, p0, Ltsc;->b:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast p0, Lcom/scribd/app/viewer/PDFViewFragment;

    .line 70
    .line 71
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, p1}, Lwyc;->c(Lg10;)V

    .line 75
    .line 76
    new-instance v0, Lukc;

    .line 77
    const/4 v1, 0x5

    .line 78
    const/4 v2, 0x0

    .line 79
    const/4 v3, 0x0

    .line 80
    .line 81
    .line 82
    invoke-direct {v0, v1, p1, v3, v2}, Lukc;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    .line 83
    .line 84
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 85
    .line 86
    if-eqz v1, :cond_59

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->I0()V

    .line 90
    .line 91
    :cond_59
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 95
    move-result-object v0

    .line 96
    .line 97
    if-eqz v0, :cond_6d

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 101
    move-result-object v0

    .line 102
    .line 103
    iget-object v0, v0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 104
    .line 105
    .line 106
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 107
    move-result p1

    .line 108
    .line 109
    if-nez p1, :cond_73

    .line 110
    .line 111
    .line 112
    :cond_6d
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 113
    move-result-object p1

    .line 114
    .line 115
    if-nez p1, :cond_76

    .line 116
    .line 117
    .line 118
    :cond_73
    invoke-static {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->E0(Lcom/scribd/app/viewer/PDFViewFragment;)V

    .line 119
    :cond_76
    return-void
.end method

.method public final f(I)V
    .registers 3

    .line 1
    int-to-float p1, p1

    .line 2
    const/4 v0, 0x0

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1, v0}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    .line 6
    .line 7
    const/16 p1, 0xb

    .line 8
    .line 9
    iput p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 10
    return-void
.end method

.method public final f0(Ljava/util/List;)V
    .registers 8

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->f0(Ljava/util/List;)V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 6
    .line 7
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 8
    float-to-int v1, v1

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1, p1}, Loxb;->m(ILjava/util/List;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->u0()V

    .line 15
    .line 16
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->w1:Lpo5;

    .line 17
    .line 18
    iget-object v1, v0, Lpo5;->b:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, Ljava/util/HashMap;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 24
    .line 25
    .line 26
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 27
    move-result-object v2

    .line 28
    .line 29
    .line 30
    :cond_1b
    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    move-result v3

    .line 32
    .line 33
    if-eqz v3, :cond_37

    .line 34
    .line 35
    .line 36
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    move-result-object v3

    .line 38
    .line 39
    check-cast v3, Lg10;

    .line 40
    .line 41
    .line 42
    invoke-static {v3}, Le2k;->w(Lg10;)Z

    .line 43
    move-result v4

    .line 44
    .line 45
    if-eqz v4, :cond_1b

    .line 46
    .line 47
    iget-wide v4, v3, Lg10;->m:J

    .line 48
    .line 49
    .line 50
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 51
    move-result-object v4

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    goto :goto_1b

    .line 56
    .line 57
    .line 58
    :cond_37
    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    .line 59
    move-result v1

    .line 60
    .line 61
    if-lez v1, :cond_44

    .line 62
    .line 63
    iget-object v0, v0, Lpo5;->c:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v0, Larb;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    :cond_44
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 72
    move-result-object p1

    .line 73
    .line 74
    .line 75
    :cond_48
    :goto_48
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 76
    move-result v0

    .line 77
    .line 78
    if-eqz v0, :cond_60

    .line 79
    .line 80
    .line 81
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 82
    move-result-object v0

    .line 83
    .line 84
    check-cast v0, Lg10;

    .line 85
    .line 86
    iget-object v1, v0, Lg10;->g:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 87
    .line 88
    sget-object v2, Lcom/scribd/dataia/room/model/AnnotationType;->PDF_HIGHLIGHT:Lcom/scribd/dataia/room/model/AnnotationType;

    .line 89
    .line 90
    if-ne v1, v2, :cond_48

    .line 91
    .line 92
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->u1:Ltyc;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v1, v0}, Ltyc;->b(Lg10;)V

    .line 96
    goto :goto_48

    .line 97
    .line 98
    .line 99
    :cond_60
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->H0()V

    .line 100
    return-void
.end method

.method public final i0()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->i0()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Lscf;->N()Z

    .line 9
    move-result v0

    .line 10
    .line 11
    if-eqz v0, :cond_24

    .line 12
    .line 13
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 14
    .line 15
    .line 16
    const v1, 0x7f0a0566

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 20
    move-result-object v0

    .line 21
    .line 22
    check-cast v0, Landroid/widget/TextView;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    .line 26
    move-result-object p0

    .line 27
    .line 28
    .line 29
    const v1, 0x7f130170

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 33
    move-result-object p0

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    :cond_24
    return-void
.end method

.method public final m(I)V
    .registers 4

    .line 1
    .line 2
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 3
    .line 4
    if-gtz v0, :cond_5

    .line 5
    goto :goto_18

    .line 6
    .line 7
    :cond_5
    new-instance v0, Ls30;

    .line 8
    const/4 v1, 0x5

    .line 9
    .line 10
    .line 11
    invoke-direct {v0, p0, p1, v1}, Ls30;-><init>(Ljava/lang/Object;II)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    if-eqz p1, :cond_18

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 21
    move-result-object p0

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 25
    :cond_18
    :goto_18
    return-void
.end method

.method public final n0()V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    if-nez v0, :cond_c

    .line 5
    .line 6
    const-string p0, "Scribd-PDF"

    .line 7
    .line 8
    const-string v0, "Can\'t start search result because PDF fragment is null"

    .line 9
    .line 10
    .line 11
    invoke-static {p0, v0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    .line 14
    :cond_c
    iget-boolean v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->q1:Z

    .line 15
    const/4 v2, 0x0

    .line 16
    .line 17
    if-eqz v1, :cond_25

    .line 18
    .line 19
    iput-boolean v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->q1:Z

    .line 20
    .line 21
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->s1:Lcom/pspdfkit/ui/search/SearchResultHighlighter;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->addDrawableProvider(Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;)V

    .line 25
    .line 26
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 27
    .line 28
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    .line 29
    .line 30
    iget-object v3, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v3}, Lcom/pspdfkit/ui/PdfFragment;->getConfiguration()Lcom/pspdfkit/configuration/PdfConfiguration;

    .line 34
    move-result-object v3

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1, v3}, Lcom/pspdfkit/ui/search/AbstractPdfSearchView;->setDocument(Lcom/pspdfkit/document/PdfDocument;Lcom/pspdfkit/configuration/PdfConfiguration;)V

    .line 38
    .line 39
    :cond_25
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 43
    .line 44
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Lcom/pspdfkit/ui/search/PdfSearchViewModular;->show()V

    .line 48
    const/4 v0, 0x1

    .line 49
    .line 50
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->H1:Z

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v2}, Lcom/scribd/app/viewer/DocumentViewFragment;->x0(Z)V

    .line 54
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 7

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 4
    .line 5
    iget-boolean p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->O1:Z

    .line 6
    .line 7
    if-eqz p1, :cond_12

    .line 8
    .line 9
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 10
    .line 11
    iget-object p1, p1, Lscf;->m:Lnk6;

    .line 12
    .line 13
    .line 14
    invoke-static {p1}, Lrd6;->isFullAccess(Lnk6;)Z

    .line 15
    move-result p1

    .line 16
    .line 17
    if-nez p1, :cond_12

    .line 18
    return-void

    .line 19
    .line 20
    :cond_12
    iget p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 21
    float-to-int p1, p1

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->w0(I)V

    .line 25
    .line 26
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 27
    .line 28
    const-string v0, "Scribd-PDF"

    .line 29
    .line 30
    if-nez p1, :cond_24

    .line 31
    .line 32
    const-string p0, "Can\'t restore previous fragment because PDF fragment is null"

    .line 33
    .line 34
    .line 35
    invoke-static {v0, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    return-void

    .line 37
    .line 38
    .line 39
    :cond_24
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 40
    move-result-object p1

    .line 41
    .line 42
    const-string v1, "PDFViewFragment"

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 46
    move-result-object p1

    .line 47
    .line 48
    check-cast p1, Lcom/pspdfkit/ui/PdfFragment;

    .line 49
    .line 50
    if-eqz p1, :cond_3b

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 54
    move-result-object v0

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->saveFragmentInstanceState(Landroidx/fragment/app/Fragment;)Lsh8;

    .line 58
    move-result-object p1

    .line 59
    goto :goto_57

    .line 60
    .line 61
    .line 62
    :cond_3b
    invoke-static {}, Lcom/scribd/app/build/BuildConfig;->isExternalBuild()Z

    .line 63
    move-result p1

    .line 64
    const/4 v1, 0x0

    .line 65
    .line 66
    if-nez p1, :cond_51

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 70
    move-result-object p1

    .line 71
    .line 72
    new-instance v2, Ljava/io/PrintWriter;

    .line 73
    .line 74
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 75
    const/4 v4, 0x1

    .line 76
    .line 77
    .line 78
    invoke-direct {v2, v3, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, v0, v1, v2, v1}, Landroidx/fragment/app/FragmentManager;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 82
    .line 83
    :cond_51
    const-string p1, "restorePdfFragment couldn\'t find PdfFragment"

    .line 84
    .line 85
    .line 86
    invoke-static {v0, p1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    move-object p1, v1

    .line 88
    .line 89
    .line 90
    :goto_57
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/PDFViewFragment;->N0(Lsh8;)V

    .line 91
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->onCreate(Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object p1

    .line 8
    .line 9
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 10
    .line 11
    .line 12
    invoke-static {v0, p1}, Lwdb;->t(ILandroid/content/Context;)Lix1;

    .line 13
    move-result-object v0

    .line 14
    .line 15
    new-instance v1, Loxb;

    .line 16
    .line 17
    const/16 v2, 0x9

    .line 18
    .line 19
    .line 20
    invoke-direct {v1, v2}, Loxb;-><init>(I)V

    .line 21
    .line 22
    iput-object p0, v1, Loxb;->e:Ljava/lang/Object;

    .line 23
    .line 24
    new-instance v2, Ljava/util/ArrayList;

    .line 25
    .line 26
    .line 27
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 28
    .line 29
    iput-object v2, v1, Loxb;->b:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v2, Lcr1;->k:Lv85;

    .line 32
    .line 33
    iget-object v2, v2, Lv85;->f3:Ldagger/internal/Provider;

    .line 34
    .line 35
    .line 36
    invoke-interface {v2}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 37
    move-result-object v2

    .line 38
    .line 39
    check-cast v2, La10;

    .line 40
    .line 41
    iput-object v2, v1, Loxb;->d:Ljava/lang/Object;

    .line 42
    .line 43
    iput-object p0, v1, Loxb;->f:Ljava/lang/Object;

    .line 44
    .line 45
    sget-object v2, Lcr1;->k:Lv85;

    .line 46
    .line 47
    iget-object v3, v2, Lv85;->f3:Ldagger/internal/Provider;

    .line 48
    .line 49
    .line 50
    invoke-interface {v3}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 51
    move-result-object v3

    .line 52
    .line 53
    check-cast v3, La10;

    .line 54
    .line 55
    iput-object v3, v1, Loxb;->d:Ljava/lang/Object;

    .line 56
    .line 57
    iget-object v2, v2, Lv85;->f3:Ldagger/internal/Provider;

    .line 58
    .line 59
    .line 60
    invoke-interface {v2}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 61
    move-result-object v2

    .line 62
    .line 63
    check-cast v2, La10;

    .line 64
    .line 65
    iput-object v2, v1, Loxb;->c:Ljava/lang/Object;

    .line 66
    .line 67
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 68
    .line 69
    new-instance v1, Lpo5;

    .line 70
    .line 71
    iget-object v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->x1:Larb;

    .line 72
    .line 73
    .line 74
    invoke-direct {v1, v2, p1}, Lpo5;-><init>(Larb;Landroidx/fragment/app/FragmentActivity;)V

    .line 75
    .line 76
    iput-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->w1:Lpo5;

    .line 77
    .line 78
    new-instance v1, Loxb;

    .line 79
    .line 80
    iget-object v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->y1:Ltsc;

    .line 81
    const/4 v3, 0x5

    .line 82
    .line 83
    .line 84
    invoke-direct {v1, v3}, Loxb;-><init>(I)V

    .line 85
    .line 86
    iput-object v2, v1, Loxb;->b:Ljava/lang/Object;

    .line 87
    .line 88
    iput-object p1, v1, Loxb;->d:Ljava/lang/Object;

    .line 89
    .line 90
    sget-object v2, Lcr1;->k:Lv85;

    .line 91
    .line 92
    iget-object v2, v2, Lv85;->f3:Ldagger/internal/Provider;

    .line 93
    .line 94
    .line 95
    invoke-interface {v2}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 96
    move-result-object v2

    .line 97
    .line 98
    check-cast v2, La10;

    .line 99
    .line 100
    iput-object v2, v1, Loxb;->c:Ljava/lang/Object;

    .line 101
    .line 102
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 103
    .line 104
    new-instance v1, Lwyc;

    .line 105
    .line 106
    .line 107
    invoke-direct {v1, p1}, Lwyc;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    .line 108
    .line 109
    iput-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 110
    .line 111
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s:Lycf;

    .line 112
    .line 113
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 114
    .line 115
    check-cast p1, Lddf;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p1, v1}, Lddf;->k(I)Z

    .line 119
    move-result p1

    .line 120
    .line 121
    iput-boolean p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 122
    .line 123
    iget-boolean p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 124
    .line 125
    if-nez p1, :cond_97

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0}, Lix1;->a()Z

    .line 129
    move-result p1

    .line 130
    const/4 v0, 0x0

    .line 131
    .line 132
    if-eqz p1, :cond_8e

    .line 133
    .line 134
    new-instance p1, Lxyc;

    .line 135
    const/4 v1, 0x0

    .line 136
    .line 137
    .line 138
    invoke-direct {p1, p0, v1}, Lxyc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;I)V

    .line 139
    .line 140
    .line 141
    invoke-static {p1, v0}, Lkp5;->b(Lip5;Ly7i;)V

    .line 142
    return-void

    .line 143
    .line 144
    :cond_8e
    new-instance p1, Lxyc;

    .line 145
    const/4 v1, 0x1

    .line 146
    .line 147
    .line 148
    invoke-direct {p1, p0, v1}, Lxyc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;I)V

    .line 149
    .line 150
    .line 151
    invoke-static {p1, v0}, Lkp5;->b(Lip5;Ly7i;)V

    .line 152
    :cond_97
    return-void
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2}, Lcom/scribd/app/viewer/DocumentViewFragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object p1

    .line 8
    .line 9
    if-nez p1, :cond_f

    .line 10
    .line 11
    const-string p0, "AND-3987 pdf fragment not attached to activity in onCreateOptionsMenu"

    .line 12
    .line 13
    .line 14
    invoke-static {p0}, Lu2j;->q0(Ljava/lang/String;)V

    .line 15
    return-void

    .line 16
    .line 17
    :cond_f
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Lscf;->N()Z

    .line 21
    move-result p1

    .line 22
    .line 23
    if-eqz p1, :cond_1f

    .line 24
    .line 25
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X:Landroid/view/MenuItem;

    .line 26
    .line 27
    .line 28
    const p1, 0x7f130235

    .line 29
    .line 30
    .line 31
    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 32
    :cond_1f
    return-void
.end method

.method public final onDestroy()V
    .registers 8

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    .line 6
    const-string v3, "Scribd-PDF"

    .line 7
    .line 8
    if-eqz v0, :cond_20

    .line 9
    .line 10
    const-string v0, "Stopped non-streaming reader download on onDestroy()"

    .line 11
    .line 12
    .line 13
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s:Lycf;

    .line 16
    .line 17
    iget v4, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 18
    .line 19
    check-cast v0, Lddf;

    .line 20
    .line 21
    iget-object v5, v0, Lddf;->n:Lcw4;

    .line 22
    .line 23
    new-instance v6, Lvhc;

    .line 24
    .line 25
    .line 26
    invoke-direct {v6, v0, v4, v2}, Lvhc;-><init>(Lddf;ILmw4;)V

    .line 27
    const/4 v0, 0x3

    .line 28
    .line 29
    .line 30
    invoke-static {v5, v2, v2, v6, v0}, Lr1k;->y(Le05;Lkotlin/coroutines/CoroutineContext;Lj05;Lkotlin/jvm/functions/Function2;I)Laog;

    .line 31
    .line 32
    iput-boolean v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 33
    .line 34
    :cond_20
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 35
    .line 36
    if-eqz v0, :cond_ff

    .line 37
    .line 38
    const-string v0, "Deleting pending annotation on onDestroy()"

    .line 39
    .line 40
    .line 41
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    .line 43
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 44
    .line 45
    iget-object v0, v0, Lukc;->b:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v0, Lg10;

    .line 48
    .line 49
    .line 50
    invoke-static {v0}, Le2k;->w(Lg10;)Z

    .line 51
    move-result v0

    .line 52
    .line 53
    if-eqz v0, :cond_a9

    .line 54
    .line 55
    const-string v0, "Deleting highlight on onDestroy()"

    .line 56
    .line 57
    .line 58
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    .line 60
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->w1:Lpo5;

    .line 61
    .line 62
    iget-object v4, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 63
    .line 64
    iget-object v4, v4, Lukc;->b:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v4, Lg10;

    .line 67
    .line 68
    iget-wide v4, v4, Lg10;->m:J

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, v4, v5}, Lpo5;->s(J)V

    .line 72
    .line 73
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 74
    .line 75
    iget-object v0, v0, Lukc;->b:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v0, Lg10;

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/PDFViewFragment;->c0(Lg10;)V

    .line 81
    .line 82
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 83
    .line 84
    iget-object v0, v0, Lukc;->c:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v0, Ljava/util/Set;

    .line 87
    .line 88
    if-eqz v0, :cond_b9

    .line 89
    .line 90
    .line 91
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 92
    move-result v0

    .line 93
    .line 94
    if-nez v0, :cond_b9

    .line 95
    .line 96
    const-string v0, "Deleting associated notes on onDestroy()"

    .line 97
    .line 98
    .line 99
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    .line 101
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->y1:Ltsc;

    .line 102
    .line 103
    iget-object v4, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 104
    .line 105
    iget-object v4, v4, Lukc;->c:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast v4, Ljava/util/Set;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 114
    move-result-object v4

    .line 115
    .line 116
    .line 117
    :goto_72
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 118
    move-result v5

    .line 119
    .line 120
    if-eqz v5, :cond_88

    .line 121
    .line 122
    .line 123
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 124
    move-result-object v5

    .line 125
    .line 126
    check-cast v5, Lg10;

    .line 127
    .line 128
    iget-object v6, v0, Ltsc;->b:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v6, Lcom/scribd/app/viewer/PDFViewFragment;

    .line 131
    .line 132
    iget-object v6, v6, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v6, v5}, Lwyc;->c(Lg10;)V

    .line 136
    goto :goto_72

    .line 137
    .line 138
    :cond_88
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 139
    .line 140
    iget-object v0, v0, Lukc;->c:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast v0, Ljava/util/Set;

    .line 143
    .line 144
    .line 145
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 146
    move-result-object v0

    .line 147
    .line 148
    .line 149
    :goto_92
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 150
    move-result v4

    .line 151
    .line 152
    if-eqz v4, :cond_b9

    .line 153
    .line 154
    .line 155
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 156
    move-result-object v4

    .line 157
    .line 158
    check-cast v4, Lg10;

    .line 159
    .line 160
    const-string v5, "Deleting note $note.localId on onDestroy()"

    .line 161
    .line 162
    .line 163
    invoke-static {v3, v5}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    .line 165
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v5, v4}, Loxb;->h(Lg10;)V

    .line 169
    goto :goto_92

    .line 170
    .line 171
    :cond_a9
    const-string v0, "Deleting annotation $annotationToBeDeleted.annotation.localId on onDestroy()"

    .line 172
    .line 173
    .line 174
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    .line 176
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 177
    .line 178
    iget-object v4, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 179
    .line 180
    iget-object v4, v4, Lukc;->b:Ljava/lang/Object;

    .line 181
    .line 182
    check-cast v4, Lg10;

    .line 183
    .line 184
    .line 185
    invoke-virtual {v0, v4}, Loxb;->h(Lg10;)V

    .line 186
    .line 187
    :cond_b9
    iput-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 188
    .line 189
    const-string v0, "Updated annotations page fragment on onDestroy()"

    .line 190
    .line 191
    .line 192
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 196
    move-result-object v0

    .line 197
    .line 198
    if-eqz v0, :cond_ff

    .line 199
    .line 200
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 201
    .line 202
    iget-object v4, v0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 203
    .line 204
    .line 205
    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 206
    .line 207
    iget-object v4, v0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 208
    .line 209
    .line 210
    invoke-interface {v4, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 211
    .line 212
    .line 213
    invoke-virtual {v0}, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->q()Lsx3;

    .line 214
    move-result-object v2

    .line 215
    .line 216
    iget-object v4, v0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->t:Lk20;

    .line 217
    .line 218
    .line 219
    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 220
    move-result-object v5

    .line 221
    .line 222
    .line 223
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 227
    .line 228
    iget-object v4, v4, Ln5;->b:Ljava/lang/Object;

    .line 229
    .line 230
    check-cast v4, Landroid/content/SharedPreferences;

    .line 231
    .line 232
    .line 233
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 234
    .line 235
    .line 236
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 237
    move-result-object v4

    .line 238
    .line 239
    const-string v6, "annotations_sort_pref"

    .line 240
    .line 241
    .line 242
    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 243
    .line 244
    .line 245
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 246
    .line 247
    iget-object v4, v0, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->v:Ljava/util/ArrayList;

    .line 248
    .line 249
    iget-object v2, v2, Lsx3;->b:Ljava/util/Comparator;

    .line 250
    .line 251
    .line 252
    invoke-interface {v4, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v0}, Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;->w()V

    .line 256
    .line 257
    :cond_ff
    iput-boolean v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->r1:Z

    .line 258
    .line 259
    const-string v0, "Reset loading flag on onDestroy() to make document loadable again"

    .line 260
    .line 261
    .line 262
    invoke-static {v3, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->onDestroy()V

    .line 266
    return-void
.end method

.method public final onDestroyView()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->t1:Lvm6;

    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x0

    .line 6
    .line 7
    if-eqz v0, :cond_10

    .line 8
    .line 9
    new-array v4, v2, [Ly7i;

    .line 10
    .line 11
    aput-object v0, v4, v1

    .line 12
    .line 13
    .line 14
    invoke-static {v4}, Lz7i;->c([Ly7i;)V

    .line 15
    .line 16
    iput-object v3, p0, Lcom/scribd/app/viewer/PDFViewFragment;->t1:Lvm6;

    .line 17
    .line 18
    :cond_10
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->I1:Lkf;

    .line 19
    .line 20
    if-eqz v0, :cond_1d

    .line 21
    .line 22
    new-array v2, v2, [Ly7i;

    .line 23
    .line 24
    aput-object v0, v2, v1

    .line 25
    .line 26
    .line 27
    invoke-static {v2}, Lz7i;->c([Ly7i;)V

    .line 28
    .line 29
    iput-object v3, p0, Lcom/scribd/app/viewer/PDFViewFragment;->I1:Lkf;

    .line 30
    .line 31
    :cond_1d
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 32
    .line 33
    if-eqz v0, :cond_3b

    .line 34
    .line 35
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->J1:Lbzc;

    .line 36
    .line 37
    const-string v2, "Scribd-PDF"

    .line 38
    .line 39
    if-eqz v1, :cond_2f

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->removeDocumentListener(Lcom/pspdfkit/listeners/DocumentListener;)V

    .line 43
    .line 44
    const-string v0, "Removed document listener on onDestroyView()"

    .line 45
    .line 46
    .line 47
    invoke-static {v2, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .line 49
    :cond_2f
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 50
    .line 51
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->C1:Ldzc;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, v1}, Lcom/pspdfkit/ui/PdfFragment;->removeOnTextSelectionChangeListener(Lcom/pspdfkit/ui/special_mode/manager/TextSelectionManager$OnTextSelectionChangeListener;)V

    .line 55
    .line 56
    const-string v0, "Removed text selection listener on onDestroyView()"

    .line 57
    .line 58
    .line 59
    invoke-static {v2, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    :cond_3b
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->onDestroyView()V

    .line 63
    return-void
.end method

.method public onEventMainThread(La20;)V
    .registers 3
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 284
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    iget v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    float-to-int v0, v0

    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    invoke-virtual {p1, v0, p0}, Loxb;->m(ILjava/util/List;)V

    return-void
.end method

.method public onEventMainThread(Lbo6;)V
    .registers 10
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 1
    .line 2
    iget-object v0, p1, Lbo6;->a:Lscf;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lscf;->k()I

    .line 6
    move-result v0

    .line 7
    .line 8
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 9
    .line 10
    if-eq v0, v1, :cond_c

    .line 11
    .line 12
    goto/16 :goto_10b

    .line 13
    :cond_c
    const/4 v0, 0x0

    .line 14
    .line 15
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 19
    move-result-object p0

    .line 20
    .line 21
    if-eqz p0, :cond_10b

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 25
    move-result-object v1

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->isStateSaved()Z

    .line 29
    move-result v1

    .line 30
    .line 31
    if-nez v1, :cond_10b

    .line 32
    .line 33
    iget-object v1, p1, Lbo6;->b:Lho6;

    .line 34
    .line 35
    if-nez v1, :cond_25

    .line 36
    .line 37
    goto/16 :goto_10b

    .line 38
    .line 39
    :cond_25
    new-instance v2, Lwx1;

    .line 40
    .line 41
    const/16 v3, 0x16

    .line 42
    .line 43
    .line 44
    invoke-direct {v2, v3}, Lwx1;-><init>(I)V

    .line 45
    .line 46
    iget-object p1, p1, Lbo6;->a:Lscf;

    .line 47
    .line 48
    .line 49
    invoke-static {p1}, Lvd6;->C(Lscf;)Lcom/scribd/api/models/Document;

    .line 50
    move-result-object p1

    .line 51
    .line 52
    new-instance v3, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    const-string v4, " ("

    .line 55
    .line 56
    .line 57
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    iget v4, v1, Lho6;->a:I

    .line 60
    .line 61
    const-string v5, ")"

    .line 62
    .line 63
    .line 64
    invoke-static {v3, v4, v5}, Lhj7;->u(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 65
    move-result-object v3

    .line 66
    .line 67
    iget v5, v1, Lho6;->a:I

    .line 68
    .line 69
    const/16 v6, 0x9

    .line 70
    const/4 v7, 0x1

    .line 71
    .line 72
    if-ne v5, v6, :cond_55

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 76
    move-result-object p1

    .line 77
    .line 78
    .line 79
    const v4, 0x7f130022

    .line 80
    .line 81
    .line 82
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 83
    move-result-object p1

    .line 84
    .line 85
    goto/16 :goto_db

    .line 86
    :cond_55
    const/4 v6, 0x4

    .line 87
    .line 88
    if-ne v4, v6, :cond_65

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 92
    move-result-object p1

    .line 93
    .line 94
    .line 95
    const v4, 0x7f13001c

    .line 96
    .line 97
    .line 98
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 99
    move-result-object p1

    .line 100
    .line 101
    goto/16 :goto_db

    .line 102
    :cond_65
    const/4 v6, 0x5

    .line 103
    .line 104
    if-eq v5, v6, :cond_c1

    .line 105
    const/4 v6, 0x6

    .line 106
    .line 107
    if-ne v5, v6, :cond_6c

    .line 108
    goto :goto_c1

    .line 109
    :cond_6c
    const/4 v6, 0x2

    .line 110
    .line 111
    if-ne v5, v6, :cond_7b

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 115
    move-result-object p1

    .line 116
    .line 117
    .line 118
    const v4, 0x7f130020

    .line 119
    .line 120
    .line 121
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 122
    move-result-object p1

    .line 123
    goto :goto_db

    .line 124
    .line 125
    :cond_7b
    if-eq v4, v7, :cond_a6

    .line 126
    const/4 v5, 0x7

    .line 127
    .line 128
    if-eq v4, v5, :cond_a6

    .line 129
    .line 130
    const/16 v5, 0x8

    .line 131
    .line 132
    if-ne v4, v5, :cond_85

    .line 133
    goto :goto_a6

    .line 134
    .line 135
    :cond_85
    if-eqz p1, :cond_9a

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1}, Lcom/scribd/api/models/Document;->isNonUgc()Z

    .line 139
    move-result p1

    .line 140
    .line 141
    if-eqz p1, :cond_8e

    .line 142
    goto :goto_9a

    .line 143
    .line 144
    .line 145
    :cond_8e
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 146
    move-result-object p1

    .line 147
    .line 148
    .line 149
    const v4, 0x7f130409

    .line 150
    .line 151
    .line 152
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 153
    move-result-object p1

    .line 154
    goto :goto_db

    .line 155
    .line 156
    .line 157
    :cond_9a
    :goto_9a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 158
    move-result-object p1

    .line 159
    .line 160
    .line 161
    const v4, 0x7f13040a

    .line 162
    .line 163
    .line 164
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 165
    move-result-object p1

    .line 166
    goto :goto_db

    .line 167
    .line 168
    :cond_a6
    :goto_a6
    new-instance p1, Ljava/lang/StringBuilder;

    .line 169
    .line 170
    .line 171
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 172
    .line 173
    .line 174
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 175
    move-result-object v4

    .line 176
    .line 177
    .line 178
    const v5, 0x7f13001f

    .line 179
    .line 180
    .line 181
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 182
    move-result-object v4

    .line 183
    .line 184
    .line 185
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 192
    move-result-object p1

    .line 193
    goto :goto_db

    .line 194
    .line 195
    :cond_c1
    :goto_c1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 199
    .line 200
    .line 201
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 202
    move-result-object v4

    .line 203
    .line 204
    .line 205
    const v5, 0x7f130021

    .line 206
    .line 207
    .line 208
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 209
    move-result-object v4

    .line 210
    .line 211
    .line 212
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    .line 214
    .line 215
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 219
    move-result-object p1

    .line 220
    .line 221
    .line 222
    :goto_db
    invoke-static {}, Lcom/scribd/app/build/BuildConfig;->isExternalBuild()Z

    .line 223
    move-result v4

    .line 224
    .line 225
    if-nez v4, :cond_ed

    .line 226
    .line 227
    const-string v4, "\n\n"

    .line 228
    .line 229
    .line 230
    invoke-static {p1, v4}, Lqj1;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    move-result-object p1

    .line 232
    .line 233
    iget-object v1, v1, Lho6;->b:Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    invoke-static {p1, v1, v3}, Lfm;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 237
    move-result-object p1

    .line 238
    .line 239
    .line 240
    :cond_ed
    invoke-virtual {v2, p1}, Lwx1;->O(Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    const p1, 0x7f130035

    .line 244
    .line 245
    .line 246
    invoke-virtual {v2, p1}, Lwx1;->S(I)V

    .line 247
    .line 248
    iget-object p1, v2, Lwx1;->b:Ljava/lang/Object;

    .line 249
    .line 250
    check-cast p1, Landroid/os/Bundle;

    .line 251
    .line 252
    const-string v1, "FINISH_ON_DISMISS"

    .line 253
    .line 254
    .line 255
    invoke-virtual {p1, v1, v7}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v2, v0}, Lwx1;->w(Z)V

    .line 259
    .line 260
    .line 261
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 262
    move-result-object p0

    .line 263
    .line 264
    const-string p1, "DownloadUtils"

    .line 265
    .line 266
    .line 267
    invoke-virtual {v2, p0, p1}, Lwx1;->X(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 268
    :cond_10b
    :goto_10b
    return-void
.end method

.method public onEventMainThread(Lhxc;)V
    .registers 4
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 269
    iget p1, p1, Lhxc;->a:I

    .line 270
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    if-eq p1, v0, :cond_7

    return-void

    :cond_7
    const/4 p1, 0x0

    .line 271
    iput-boolean p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->M1:Z

    .line 272
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f1306a6

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    const v0, 0x7f1306a8

    .line 273
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 274
    new-instance v0, Lwx1;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, Lwx1;-><init>(I)V

    const v1, 0x7f1306a9

    .line 275
    invoke-virtual {v0, v1}, Lwx1;->a0(I)V

    .line 276
    invoke-virtual {v0, p0}, Lwx1;->O(Ljava/lang/String;)V

    const v1, 0x7f1306a7

    .line 277
    invoke-virtual {v0, v1}, Lwx1;->S(I)V

    const v1, 0x7f130009

    .line 278
    invoke-virtual {v0, v1}, Lwx1;->P(I)V

    const-class v1, Lcom/scribd/app/download/OutOfStorageUtils$StorageDialogListener;

    .line 279
    invoke-virtual {v0, v1}, Lwx1;->V(Ljava/lang/Class;)V

    .line 280
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    const-string v1, "OutOfStorageUtils"

    invoke-virtual {v0, p1, v1}, Lwx1;->X(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 281
    invoke-static {p1, p0}, Loz4;->d(ILjava/lang/String;)V

    return-void
.end method

.method public onEventMainThread(Lvfi;)V
    .registers 2
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 282
    sget-object p1, Lbgi;->B:Lbgi;

    .line 283
    invoke-virtual {p1}, Lbgi;->l()Z

    move-result p1

    iput-boolean p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->O1:Z

    return-void
.end method

.method public final onStart()V
    .registers 34

    .line 1
    .line 2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0537()V

    move-object/from16 v0, p0

    .line 3
    .line 4
    .line 5
    invoke-super {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->onStart()V

    .line 6
    .line 7
    iget-object v1, v0, Lcom/scribd/app/viewer/PDFViewFragment;->K1:Lcom/pspdfkit/datastructures/TextSelection;

    .line 8
    const/4 v2, 0x0

    .line 9
    .line 10
    if-eqz v1, :cond_32

    .line 11
    .line 12
    iget-object v1, v0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 13
    .line 14
    const-string v3, "Scribd-PDF"

    .line 15
    .line 16
    if-nez v1, :cond_19

    .line 17
    .line 18
    const-string v1, "Can\'t restore text selection on onStart() because PDF fragment is null"

    .line 19
    .line 20
    .line 21
    invoke-static {v3, v1}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    goto :goto_32

    .line 23
    .line 24
    .line 25
    :cond_19
    invoke-virtual {v1}, Lcom/pspdfkit/ui/PdfFragment;->getDocument()Lcom/pspdfkit/document/PdfDocument;

    .line 26
    move-result-object v1

    .line 27
    .line 28
    if-nez v1, :cond_27

    .line 29
    .line 30
    const-string v1, "Rotation has cleared out the document, can\'t restore selection"

    .line 31
    .line 32
    .line 33
    invoke-static {v3, v1}, Lu2j;->r0(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    .line 35
    iput-object v2, v0, Lcom/scribd/app/viewer/PDFViewFragment;->K1:Lcom/pspdfkit/datastructures/TextSelection;

    .line 36
    goto :goto_32

    .line 37
    .line 38
    :cond_27
    iget-object v1, v0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 39
    .line 40
    iget-object v3, v0, Lcom/scribd/app/viewer/PDFViewFragment;->K1:Lcom/pspdfkit/datastructures/TextSelection;

    .line 41
    .line 42
    iget v4, v3, Lcom/pspdfkit/datastructures/TextSelection;->pageIndex:I

    .line 43
    .line 44
    iget-object v3, v3, Lcom/pspdfkit/datastructures/TextSelection;->textRange:Lcom/pspdfkit/datastructures/Range;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1, v4, v3}, Lcom/pspdfkit/ui/PdfFragment;->enterTextSelectionMode(ILcom/pspdfkit/datastructures/Range;)V

    .line 48
    .line 49
    .line 50
    :cond_32
    :goto_32
    invoke-virtual {v0}, Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;->isRestart()Z

    .line 51
    move-result v1

    .line 52
    const/4 v3, 0x1

    .line 53
    .line 54
    if-nez v1, :cond_48

    .line 55
    .line 56
    iget-object v1, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->o0:Lwi1;

    .line 57
    .line 58
    iput-boolean v3, v1, Lwi1;->c:Z

    .line 59
    .line 60
    iget-boolean v4, v1, Lwi1;->a:Z

    .line 61
    .line 62
    if-eqz v4, :cond_48

    .line 63
    .line 64
    iget-boolean v4, v1, Lwi1;->d:Z

    .line 65
    .line 66
    if-nez v4, :cond_48

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1}, Lwi1;->H()V

    .line 70
    .line 71
    :cond_48
    iget-object v1, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 72
    .line 73
    iget-object v4, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 74
    .line 75
    iput-object v4, v1, Lnm6;->k:Lscf;

    .line 76
    .line 77
    iget-object v6, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->P:Ljava/util/UUID;

    .line 78
    .line 79
    iput-object v6, v1, Lnm6;->j:Ljava/util/UUID;

    .line 80
    .line 81
    iget-object v14, v1, Lnm6;->m:Ljava/lang/String;

    .line 82
    .line 83
    iget-boolean v1, v4, Lscf;->j:Z

    .line 84
    .line 85
    .line 86
    invoke-virtual {v4}, Lscf;->k()I

    .line 87
    move-result v5

    .line 88
    .line 89
    .line 90
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    move-result-object v8

    .line 92
    .line 93
    .line 94
    invoke-virtual {v4}, Lscf;->i()Ljava/lang/String;

    .line 95
    move-result-object v5

    .line 96
    const/4 v7, 0x3

    .line 97
    .line 98
    .line 99
    invoke-static {v7}, Loz4;->C(I)[I

    .line 100
    move-result-object v7

    .line 101
    array-length v9, v7

    .line 102
    const/4 v10, 0x0

    .line 103
    move v11, v10

    .line 104
    .line 105
    :goto_6a
    if-ge v11, v9, :cond_80

    .line 106
    .line 107
    aget v12, v7, v11

    .line 108
    .line 109
    .line 110
    invoke-static {v12}, Lfm;->d(I)Ljava/lang/String;

    .line 111
    move-result-object v13

    .line 112
    .line 113
    .line 114
    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    move-result v13

    .line 116
    .line 117
    if-eqz v13, :cond_7d

    .line 118
    .line 119
    .line 120
    invoke-static {v12}, Lfm;->b(I)Ljava/lang/String;

    .line 121
    move-result-object v5

    .line 122
    goto :goto_80

    .line 123
    .line 124
    :cond_7d
    add-int/lit8 v11, v11, 0x1

    .line 125
    goto :goto_6a

    .line 126
    .line 127
    :cond_80
    :goto_80
    if-eqz v1, :cond_86

    .line 128
    .line 129
    const-string v1, "preview"

    .line 130
    :goto_84
    move-object v12, v1

    .line 131
    goto :goto_89

    .line 132
    .line 133
    :cond_86
    const-string v1, "full"

    .line 134
    goto :goto_84

    .line 135
    .line 136
    :goto_89
    const-string v1, "document_type"

    .line 137
    .line 138
    .line 139
    invoke-virtual {v4, v1}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 140
    move-result-object v16

    .line 141
    .line 142
    .line 143
    invoke-virtual {v4}, Lscf;->f()Ljava/lang/String;

    .line 144
    move-result-object v20

    .line 145
    .line 146
    iget-object v1, v4, Lscf;->C:Lzrd;

    .line 147
    .line 148
    if-eqz v1, :cond_9e

    .line 149
    .line 150
    .line 151
    invoke-virtual {v1}, Lzrd;->getOffsetType()Ljava/lang/String;

    .line 152
    move-result-object v1

    .line 153
    .line 154
    move-object/from16 v22, v1

    .line 155
    goto :goto_a0

    .line 156
    .line 157
    :cond_9e
    move-object/from16 v22, v2

    .line 158
    .line 159
    :goto_a0
    sget-object v1, Lbgi;->B:Lbgi;

    .line 160
    .line 161
    .line 162
    invoke-virtual {v1}, Lbgi;->l()Z

    .line 163
    move-result v1

    .line 164
    .line 165
    .line 166
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 167
    move-result-object v24

    .line 168
    .line 169
    iget-object v1, v4, Lscf;->m:Lnk6;

    .line 170
    .line 171
    if-eqz v1, :cond_b6

    .line 172
    .line 173
    .line 174
    invoke-virtual {v1}, Lnk6;->isPmp()Z

    .line 175
    move-result v1

    .line 176
    .line 177
    if-eqz v1, :cond_b6

    .line 178
    move v1, v3

    .line 179
    goto :goto_b7

    .line 180
    :cond_b6
    move v1, v10

    .line 181
    .line 182
    .line 183
    :goto_b7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 184
    move-result-object v26

    .line 185
    .line 186
    iget-object v1, v4, Lscf;->m:Lnk6;

    .line 187
    .line 188
    if-eqz v1, :cond_d6

    .line 189
    .line 190
    .line 191
    invoke-virtual {v1}, Lnk6;->getAccessLevel()Lb8;

    .line 192
    move-result-object v1

    .line 193
    .line 194
    if-eqz v1, :cond_d6

    .line 195
    .line 196
    iget-object v1, v4, Lscf;->m:Lnk6;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v1}, Lnk6;->getAccessLevel()Lb8;

    .line 200
    move-result-object v1

    .line 201
    .line 202
    .line 203
    invoke-virtual {v1}, Lb8;->getLevel()I

    .line 204
    move-result v1

    .line 205
    .line 206
    .line 207
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 208
    move-result-object v1

    .line 209
    .line 210
    move-object/from16 v28, v1

    .line 211
    goto :goto_d8

    .line 212
    .line 213
    :cond_d6
    move-object/from16 v28, v2

    .line 214
    .line 215
    .line 216
    :goto_d8
    invoke-virtual {v4}, Lscf;->L()Z

    .line 217
    move-result v1

    .line 218
    .line 219
    if-eqz v1, :cond_e1

    .line 220
    .line 221
    move-object/from16 v30, v2

    .line 222
    goto :goto_e5

    .line 223
    .line 224
    :cond_e1
    const-string v1, "1.0"

    .line 225
    .line 226
    move-object/from16 v30, v1

    .line 227
    .line 228
    .line 229
    :goto_e5
    invoke-virtual {v4}, Lscf;->L()Z

    .line 230
    move-result v1

    .line 231
    .line 232
    if-eqz v1, :cond_ef

    .line 233
    .line 234
    .line 235
    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 236
    move-result-object v2

    .line 237
    .line 238
    :cond_ef
    move-object/from16 v32, v2

    .line 239
    move-object v10, v5

    .line 240
    .line 241
    const-string v5, "doc_session"

    .line 242
    .line 243
    const-string v7, "doc_id"

    .line 244
    .line 245
    const-string v9, "format"

    .line 246
    .line 247
    const-string v11, "preview_status"

    .line 248
    .line 249
    const-string v13, "referrer"

    .line 250
    .line 251
    const-string v15, "doc_type"

    .line 252
    .line 253
    const-string v17, "is_autoplay"

    .line 254
    .line 255
    const/16 v18, 0x0

    .line 256
    .line 257
    const-string v19, "format_id"

    .line 258
    .line 259
    const-string v21, "offset_type"

    .line 260
    .line 261
    const-string v23, "is_subscriber"

    .line 262
    .line 263
    const-string v25, "document_pmp_status"

    .line 264
    .line 265
    const-string v27, "access_level"

    .line 266
    .line 267
    const-string v29, "reader_version"

    .line 268
    .line 269
    const-string v31, "drm"

    .line 270
    .line 271
    .line 272
    filled-new-array/range {v5 .. v32}, [Ljava/lang/Object;

    .line 273
    move-result-object v1

    .line 274
    .line 275
    .line 276
    invoke-static {v1}, Ly5b;->u([Ljava/lang/Object;)Ljava/util/HashMap;

    .line 277
    move-result-object v1

    .line 278
    .line 279
    sget-object v2, Lsaf;->d:Lgx8;

    .line 280
    .line 281
    const-string v2, "VIEW_DOC"

    .line 282
    .line 283
    .line 284
    invoke-static {v2, v1, v3}, Lq26;->C(Ljava/lang/String;Ljava/util/HashMap;Z)V

    .line 285
    .line 286
    iget-object v1, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 287
    .line 288
    iget-object v2, v1, Lnm6;->a:Lmm6;

    .line 289
    .line 290
    if-eqz v2, :cond_139

    .line 291
    .line 292
    .line 293
    invoke-static {}, Lorg/joda/time/DateTimeUtils;->currentTimeMillis()J

    .line 294
    move-result-wide v4

    .line 295
    .line 296
    iput-wide v4, v1, Lnm6;->f:J

    .line 297
    .line 298
    .line 299
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 300
    move-result-object v2

    .line 301
    .line 302
    new-instance v4, Ljej;

    .line 303
    .line 304
    const/16 v5, 0x13

    .line 305
    .line 306
    .line 307
    invoke-direct {v4, v5, v0}, Ljej;-><init>(ILjava/lang/Object;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {v1, v2, v4}, Lnm6;->c(Landroidx/fragment/app/FragmentActivity;Ljej;)V

    .line 311
    .line 312
    :cond_139
    iget-object v1, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 313
    .line 314
    iget v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 315
    float-to-int v2, v2

    .line 316
    .line 317
    iget v0, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 318
    .line 319
    iput v2, v1, Lwce;->A:I

    .line 320
    .line 321
    iput v0, v1, Lwce;->B:I

    .line 322
    .line 323
    .line 324
    invoke-virtual {v1}, Lwce;->r()Lhn6;

    .line 325
    move-result-object v4

    .line 326
    .line 327
    .line 328
    invoke-virtual {v4, v2, v0}, Lhn6;->a(II)V

    .line 329
    .line 330
    iget-object v0, v1, Lwce;->D:Lbj0;

    .line 331
    .line 332
    iget-boolean v1, v0, Lbj0;->b:Z

    .line 333
    .line 334
    if-eqz v1, :cond_155

    .line 335
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0538()V

    return-void

    .line 336
    .line 337
    :cond_155
    iput-boolean v3, v0, Lbj0;->b:Z

    .line 338
    .line 339
    sget-object v1, Lcrd;->i:Lcrd;

    .line 340
    .line 341
    iget-object v1, v1, Lcrd;->f:Lnva;

    .line 342
    .line 343
    iget-object v0, v0, Lbj0;->e:Ljava/lang/Object;

    .line 344
    .line 345
    check-cast v0, Lvqd;

    .line 346
    .line 347
    .line 348
    invoke-virtual {v1, v0}, Lnva;->a(Lkva;)V

    .line 349
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0539()V

    return-void
.end method

.method public final onStop()V
    .registers 5

    .line 1
    .line 2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0540()V

    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    const-string v1, "Scribd-PDF"

    .line 5
    .line 6
    if-eqz v0, :cond_15

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/pspdfkit/ui/PdfFragment;->getTextSelection()Lcom/pspdfkit/datastructures/TextSelection;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->K1:Lcom/pspdfkit/datastructures/TextSelection;

    .line 13
    .line 14
    const-string v0, "Saved text selection on onStop()"

    .line 15
    .line 16
    .line 17
    invoke-static {v1, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    goto :goto_1a

    .line 19
    .line 20
    :cond_15
    const-string v0, "Can\'t save text selection on onStop() because PDF fragment is null"

    .line 21
    .line 22
    .line 23
    invoke-static {v1, v0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    :goto_1a
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 27
    move-result-object v0

    .line 28
    .line 29
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 30
    .line 31
    iget v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 32
    float-to-int v2, v2

    .line 33
    .line 34
    iget v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 35
    .line 36
    iput v2, v1, Lwce;->A:I

    .line 37
    .line 38
    iput v3, v1, Lwce;->B:I

    .line 39
    .line 40
    if-eqz v0, :cond_48

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    .line 44
    move-result v0

    .line 45
    .line 46
    if-eqz v0, :cond_48

    .line 47
    .line 48
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 49
    .line 50
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 51
    float-to-int v1, v1

    .line 52
    .line 53
    iget v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 54
    .line 55
    iput v1, v0, Lwce;->A:I

    .line 56
    .line 57
    iput v2, v0, Lwce;->B:I

    .line 58
    .line 59
    iget-object v3, v0, Lwce;->D:Lbj0;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v3}, Lbj0;->C()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0}, Lwce;->r()Lhn6;

    .line 66
    move-result-object v0

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0, v1, v2}, Lhn6;->b(II)V

    .line 70
    .line 71
    .line 72
    :cond_48
    invoke-super {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->onStop()V

    .line 73
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0541()V

    return-void
.end method

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 11

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2}, Lcom/scribd/app/viewer/DocumentViewFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 4
    .line 5
    iget-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 6
    const/4 v3, 0x0

    .line 7
    .line 8
    const-string v6, "Scribd-PDF"

    .line 9
    const/4 v7, 0x1

    .line 10
    .line 11
    if-nez p2, :cond_12

    .line 12
    .line 13
    const-string p1, "applyReaderAccessibilityDescription: scribdDocument is null"

    .line 14
    .line 15
    .line 16
    invoke-static {v6, p1}, Lu2j;->r0(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    goto/16 :goto_87

    .line 19
    .line 20
    :cond_12
    const-string v0, "title"

    .line 21
    .line 22
    .line 23
    invoke-virtual {p2, v0}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    move-result-object p2

    .line 25
    .line 26
    if-eqz p2, :cond_74

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 34
    move-result v0

    .line 35
    .line 36
    if-eqz v0, :cond_25

    .line 37
    goto :goto_74

    .line 38
    .line 39
    .line 40
    :cond_25
    const v0, 0x7f0a08a1

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 44
    move-result-object p1

    .line 45
    .line 46
    if-eqz p1, :cond_4b

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v7}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, v7}, Landroid/view/View;->setFocusable(Z)V

    .line 53
    .line 54
    sget-object v0, Landroidx/core/view/ViewCompat;->a:Ljava/util/WeakHashMap;

    .line 55
    .line 56
    new-instance v0, Lani;

    .line 57
    .line 58
    const/16 v4, 0x1c

    .line 59
    const/4 v5, 0x0

    .line 60
    .line 61
    .line 62
    const v1, 0x7f0a0a33

    .line 63
    .line 64
    const-class v2, Ljava/lang/Boolean;

    .line 65
    .line 66
    .line 67
    invoke-direct/range {v0 .. v5}, Lani;-><init>(ILjava/lang/Class;III)V

    .line 68
    .line 69
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, p1, v1}, Lsab;->f(Landroid/view/View;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 76
    .line 77
    :cond_4b
    new-instance v0, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    const-string v1, "applyReaderAccessibilityDescription: applied for docId="

    .line 80
    .line 81
    .line 82
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    const-string v1, ", title="

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    const-string p2, ", renderFrameFound="

    .line 98
    .line 99
    .line 100
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    if-eqz p1, :cond_68

    .line 103
    move p1, v7

    .line 104
    goto :goto_69

    .line 105
    :cond_68
    move p1, v3

    .line 106
    .line 107
    .line 108
    :goto_69
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    move-result-object p1

    .line 113
    .line 114
    .line 115
    invoke-static {v6, p1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    goto :goto_87

    .line 117
    .line 118
    :cond_74
    :goto_74
    new-instance p1, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    const-string p2, "applyReaderAccessibilityDescription: document title is empty for docId="

    .line 121
    .line 122
    .line 123
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    iget p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 126
    .line 127
    .line 128
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    move-result-object p1

    .line 133
    .line 134
    .line 135
    invoke-static {v6, p1}, Lu2j;->r0(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    :goto_87
    invoke-static {}, Lcom/pspdfkit/Nutrient;->isInitialized()Z

    .line 139
    move-result p1

    .line 140
    .line 141
    if-nez p1, :cond_db

    .line 142
    const/4 p1, 0x0

    .line 143
    .line 144
    .line 145
    :try_start_8e
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 146
    move-result-object p2

    .line 147
    .line 148
    .line 149
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 150
    move-result-object p2

    .line 151
    .line 152
    .line 153
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 154
    move-result-object v0

    .line 155
    .line 156
    .line 157
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 158
    move-result-object v0

    .line 159
    .line 160
    const/16 v1, 0x80

    .line 161
    .line 162
    .line 163
    invoke-virtual {p2, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    .line 164
    move-result-object p2

    .line 165
    .line 166
    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 167
    .line 168
    if-eqz p2, :cond_b2

    .line 169
    .line 170
    const-string v0, "pspdfkit_license_key"

    .line 171
    .line 172
    .line 173
    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    move-result-object p2

    .line 175
    goto :goto_b3

    .line 176
    :catch_af
    move-exception v0

    .line 177
    move-object p2, v0

    .line 178
    goto :goto_bb

    .line 179
    :cond_b2
    move-object p2, p1

    .line 180
    .line 181
    .line 182
    :goto_b3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 183
    move-result-object v0

    .line 184
    .line 185
    .line 186
    invoke-static {v0, p2}, Lcom/pspdfkit/Nutrient;->initialize(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_ba} :catch_af

    .line 187
    return-void

    .line 188
    .line 189
    :goto_bb
    const-string v0, "PSPDFKit retry initialization failed \u2013 PDF reading unavailable"

    .line 190
    .line 191
    .line 192
    invoke-static {p2, v6, v0}, Lu2j;->J(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    .line 194
    iget p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 195
    const/4 v0, 0x4

    .line 196
    .line 197
    .line 198
    invoke-static {p2, v0, p1, p1, p1}, Lvmj;->t(IILjava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    .line 199
    move-result-object p2

    .line 200
    .line 201
    sget-object v0, Lsaf;->d:Lgx8;

    .line 202
    .line 203
    const-string v0, "READER_RENDER_FAILED"

    .line 204
    .line 205
    .line 206
    invoke-static {v0, p2}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    .line 207
    .line 208
    .line 209
    const p2, 0x7f1308fa

    .line 210
    .line 211
    .line 212
    invoke-static {p2, v7}, Lfth;->c(II)V

    .line 213
    .line 214
    .line 215
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 216
    move-result-object p2

    .line 217
    .line 218
    .line 219
    invoke-virtual {p0, v3, p2, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->v(ZLjava/lang/Integer;Landroid/content/Intent;)V

    .line 220
    :cond_db
    return-void
.end method

.method public final p0(Z)V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    const-string v1, "Scribd-PDF"

    .line 5
    .line 6
    if-nez v0, :cond_c

    .line 7
    .line 8
    const-string p0, "Can\'t toggle scroll direction because PDF fragment is null"

    .line 9
    .line 10
    .line 11
    invoke-static {v1, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    .line 14
    .line 15
    :cond_c
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->j0()Z

    .line 16
    move-result v0

    .line 17
    .line 18
    if-ne v0, p1, :cond_13

    .line 19
    return-void

    .line 20
    .line 21
    .line 22
    :cond_13
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->I()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->R()V

    .line 29
    .line 30
    iget-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->H1:Z

    .line 31
    .line 32
    if-eqz v0, :cond_2c

    .line 33
    .line 34
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Lcom/pspdfkit/ui/search/PdfSearchViewModular;->hide()V

    .line 38
    const/4 v0, 0x0

    .line 39
    .line 40
    iput-boolean v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->H1:Z

    .line 41
    const/4 v0, 0x1

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->x0(Z)V

    .line 45
    .line 46
    :cond_2c
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->R:Lbd;

    .line 47
    .line 48
    .line 49
    invoke-static {v0}, Lcom/scribd/app/viewer/PDFViewFragment;->J0(Lbd;)V

    .line 50
    .line 51
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 52
    const/4 v2, 0x0

    .line 53
    .line 54
    if-eqz v0, :cond_3b

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->I0()V

    .line 58
    .line 59
    iput-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 60
    .line 61
    .line 62
    :cond_3b
    invoke-super {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->p0(Z)V

    .line 63
    .line 64
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 65
    .line 66
    if-nez p1, :cond_48

    .line 67
    .line 68
    const-string p0, "Can\'t recreate PDF fragment because it is null"

    .line 69
    .line 70
    .line 71
    invoke-static {v1, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    return-void

    .line 73
    .line 74
    .line 75
    :cond_48
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 76
    move-result-object p1

    .line 77
    .line 78
    const-string v0, "PDFViewFragment"

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 82
    move-result-object p1

    .line 83
    .line 84
    check-cast p1, Lcom/pspdfkit/ui/PdfFragment;

    .line 85
    .line 86
    if-eqz p1, :cond_6d

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 90
    move-result-object v0

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->saveFragmentInstanceState(Landroidx/fragment/app/Fragment;)Lsh8;

    .line 94
    move-result-object v2

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 98
    move-result-object v0

    .line 99
    .line 100
    .line 101
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/z;

    .line 102
    move-result-object v0

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0, p1}, Landroidx/fragment/app/z;->j(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/a;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0}, Landroidx/fragment/app/z;->g()V

    .line 109
    goto :goto_72

    .line 110
    .line 111
    :cond_6d
    const-string p1, "recreatePdfFragment couldn\'t find existing PdfFragment"

    .line 112
    .line 113
    .line 114
    invoke-static {v1, p1}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    :goto_72
    invoke-virtual {p0, v2}, Lcom/scribd/app/viewer/PDFViewFragment;->N0(Lsh8;)V

    .line 118
    return-void
.end method

.method public final r0()V
    .registers 19

    .line 1
    .line 2
    move-object/from16 v0, p0

    .line 3
    .line 4
    iget-object v1, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 5
    .line 6
    iget-object v1, v1, Lsb6;->A:Lay8;

    .line 7
    .line 8
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->P:Ljava/util/UUID;

    .line 9
    .line 10
    iget-object v0, v1, Lay8;->e:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lsb6;

    .line 13
    .line 14
    iget-object v0, v0, Lsb6;->p:Landroid/widget/SeekBar;

    .line 15
    const/4 v2, 0x0

    .line 16
    .line 17
    if-eqz v0, :cond_16

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    .line 21
    move-result v0

    .line 22
    goto :goto_17

    .line 23
    :cond_16
    move v0, v2

    .line 24
    .line 25
    :goto_17
    iget v4, v1, Lay8;->a:I

    .line 26
    .line 27
    iget-object v5, v1, Lay8;->e:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v5, Lsb6;

    .line 30
    .line 31
    iget-object v6, v5, Lsb6;->s:Lxnh;

    .line 32
    .line 33
    check-cast v6, Lznh;

    .line 34
    .line 35
    iget-object v9, v6, Lznh;->a:Ljava/lang/String;

    .line 36
    .line 37
    iget v6, v1, Lay8;->b:I

    .line 38
    .line 39
    iget-object v5, v5, Lsb6;->j:Lcom/scribd/app/ui/DrawableRadioGroup;

    .line 40
    .line 41
    if-eqz v5, :cond_31

    .line 42
    .line 43
    .line 44
    invoke-virtual {v5}, Lcom/scribd/app/ui/DrawableRadioGroup;->getSelectedPosition()I

    .line 45
    move-result v5

    .line 46
    const/4 v7, 0x1

    .line 47
    .line 48
    if-ne v5, v7, :cond_31

    .line 49
    move v2, v7

    .line 50
    .line 51
    :cond_31
    iget v1, v1, Lay8;->c:I

    .line 52
    .line 53
    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    move-result-object v5

    .line 56
    .line 57
    .line 58
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    move-result-object v7

    .line 60
    .line 61
    .line 62
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    move-result-object v11

    .line 64
    .line 65
    if-eqz v2, :cond_45

    .line 66
    .line 67
    const-string v0, "vertical"

    .line 68
    :goto_43
    move-object v13, v0

    .line 69
    goto :goto_48

    .line 70
    .line 71
    :cond_45
    const-string v0, "horizontal"

    .line 72
    goto :goto_43

    .line 73
    .line 74
    .line 75
    :goto_48
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    move-result-object v15

    .line 77
    .line 78
    const-string v16, "reader_version"

    .line 79
    .line 80
    const-string v17, "1.0"

    .line 81
    .line 82
    const-string v2, "doc_session"

    .line 83
    .line 84
    const-string v4, "brightness_scale"

    .line 85
    .line 86
    const-string v6, "brightness_scale_changes_this_session"

    .line 87
    .line 88
    const-string v8, "theme_name"

    .line 89
    .line 90
    const-string v10, "theme_name_changes_this_session"

    .line 91
    .line 92
    const-string v12, "scroll_direction"

    .line 93
    .line 94
    const-string v14, "scroll_direction_changes_this_session"

    .line 95
    .line 96
    .line 97
    filled-new-array/range {v2 .. v17}, [Ljava/lang/Object;

    .line 98
    move-result-object v0

    .line 99
    .line 100
    .line 101
    invoke-static {v0}, Ly5b;->u([Ljava/lang/Object;)Ljava/util/HashMap;

    .line 102
    move-result-object v0

    .line 103
    .line 104
    sget-object v1, Lsaf;->d:Lgx8;

    .line 105
    .line 106
    const-string v1, "READER_DISPLAY_OPTIONS"

    .line 107
    .line 108
    .line 109
    invoke-static {v1, v0}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    .line 110
    return-void
.end method

.method public final s0()V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    if-nez v0, :cond_c

    .line 5
    .line 6
    const-string p0, "Scribd-PDF"

    .line 7
    .line 8
    const-string v0, "Can\'t trigger selection callback because PDF fragment is null"

    .line 9
    .line 10
    .line 11
    invoke-static {p0, v0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    .line 14
    .line 15
    :cond_c
    invoke-virtual {v0}, Lcom/pspdfkit/ui/PdfFragment;->getTextSelection()Lcom/pspdfkit/datastructures/TextSelection;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1}, Lcom/pspdfkit/ui/PdfFragment;->getTextSelection()Lcom/pspdfkit/datastructures/TextSelection;

    .line 22
    move-result-object v1

    .line 23
    .line 24
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->C1:Ldzc;

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v0, v1}, Ldzc;->onBeforeTextSelectionChange(Lcom/pspdfkit/datastructures/TextSelection;Lcom/pspdfkit/datastructures/TextSelection;)Z

    .line 28
    return-void
.end method

.method public final setTheme(Lxnh;)V
    .registers 2

    .line 1
    .line 2
    iput-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->A1:Lxnh;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->G0()V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lcom/pspdfkit/Nutrient;->isInitialized()Z

    .line 9
    move-result p1

    .line 10
    .line 11
    if-eqz p1, :cond_1b

    .line 12
    .line 13
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 14
    .line 15
    if-eqz p1, :cond_1b

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Lcom/pspdfkit/ui/search/AbstractPdfSearchView;->clearSearch()V

    .line 19
    .line 20
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 24
    move-result-object p0

    .line 25
    .line 26
    .line 27
    invoke-static {p1, p0}, Lheb;->f(Lcom/pspdfkit/ui/search/PdfSearchViewModular;Lznh;)V

    .line 28
    :cond_1b
    return-void
.end method

.method public final shouldShowGlobalStatusBar()Z
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final t()V
    .registers 2

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 3
    .line 4
    if-nez p0, :cond_c

    .line 5
    .line 6
    const-string p0, "Scribd-PDF"

    .line 7
    .line 8
    const-string v0, "Can\'t clear text selection because PDF fragment is null"

    .line 9
    .line 10
    .line 11
    invoke-static {p0, v0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    return-void

    .line 13
    .line 14
    .line 15
    :cond_c
    invoke-virtual {p0}, Lcom/pspdfkit/ui/PdfFragment;->exitCurrentlyActiveMode()V

    .line 16
    return-void
.end method

.method public final x()Ljava/util/List;
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    if-nez v0, :cond_6

    .line 6
    return-object v1

    .line 7
    .line 8
    :cond_6
    iget-object v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->D1:Ljava/util/ArrayList;

    .line 9
    .line 10
    if-nez v2, :cond_23

    .line 11
    .line 12
    .line 13
    :try_start_a
    invoke-interface {v0}, Lcom/pspdfkit/document/PdfDocument;->getOutline()Ljava/util/List;

    .line 14
    move-result-object v1
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_e} :catch_f

    .line 15
    goto :goto_17

    .line 16
    :catch_f
    move-exception v0

    .line 17
    .line 18
    const-string v2, "Scribd-PDF"

    .line 19
    .line 20
    const-string v3, "Error while getting PDF chapters"

    .line 21
    .line 22
    .line 23
    invoke-static {v0, v2, v3}, Lu2j;->J(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    :goto_17
    if-eqz v1, :cond_23

    .line 26
    .line 27
    new-instance v0, Ljava/util/ArrayList;

    .line 28
    .line 29
    .line 30
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    .line 32
    iput-object v0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->D1:Ljava/util/ArrayList;

    .line 33
    .line 34
    .line 35
    invoke-static {v0, v1}, Lcom/scribd/app/viewer/PDFViewFragment;->F0(Ljava/util/ArrayList;Ljava/util/List;)V

    .line 36
    .line 37
    :cond_23
    iget-object p0, p0, Lcom/scribd/app/viewer/PDFViewFragment;->D1:Ljava/util/ArrayList;

    .line 38
    return-object p0
.end method

.method public final y0()V
    .registers 6

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->d1:Z

    .line 3
    .line 4
    if-nez v0, :cond_5

    .line 5
    goto :goto_19

    .line 6
    .line 7
    :cond_5
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 8
    const/4 v1, 0x0

    .line 9
    .line 10
    cmpl-float v2, v0, v1

    .line 11
    .line 12
    if-gtz v2, :cond_1a

    .line 13
    .line 14
    iget v2, p0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 15
    .line 16
    cmpl-float v1, v2, v1

    .line 17
    .line 18
    if-nez v1, :cond_19

    .line 19
    .line 20
    iget v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->G1:F

    .line 21
    .line 22
    cmpl-float v1, v2, v1

    .line 23
    .line 24
    if-eqz v1, :cond_19

    .line 25
    goto :goto_1a

    .line 26
    :cond_19
    :goto_19
    return-void

    .line 27
    :cond_1a
    :goto_1a
    float-to-double v1, v0

    .line 28
    .line 29
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 30
    add-double/2addr v1, v3

    .line 31
    .line 32
    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    .line 33
    mul-double/2addr v1, v3

    .line 34
    .line 35
    iget v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 36
    int-to-double v3, v3

    .line 37
    div-double/2addr v1, v3

    .line 38
    .line 39
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->S:Lfde;

    .line 40
    float-to-int v0, v0

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v1, v2, v0}, Lfde;->c(DI)V

    .line 44
    return-void
.end method

.method public final z()Lzrd$a;
    .registers 1

    .line 1
    .line 2
    sget-object p0, Lzrd$a;->page:Lzrd$a;

    .line 3
    return-object p0
.end method
