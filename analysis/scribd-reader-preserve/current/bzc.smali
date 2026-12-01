.class public final Lbzc;
.super Ljava/lang/Object;
.source "Scribd"

# interfaces
.implements Lcom/pspdfkit/listeners/DocumentListener;


# instance fields
.field public final a:Z

.field public final synthetic b:Lcom/scribd/app/viewer/PDFViewFragment;


# direct methods
.method public constructor <init>(Lcom/scribd/app/viewer/PDFViewFragment;Z)V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    iput-object p1, p0, Lbzc;->b:Lcom/scribd/app/viewer/PDFViewFragment;

    .line 6
    .line 7
    iput-boolean p2, p0, Lbzc;->a:Z

    .line 8
    return-void
.end method


# virtual methods
.method public final onDocumentClick()Z
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final onDocumentLoadFailed(Ljava/lang/Throwable;)V
    .registers 5

    .line 1
    .line 2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0018()V

    iget-object p0, p0, Lbzc;->b:Lcom/scribd/app/viewer/PDFViewFragment;

    .line 3
    .line 4
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0019()V

    invoke-static {v0}, Lcom/hitel/scribdlocal/LocalPdfs;->onDocumentError(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0020()V

    .line 5
    const/4 v1, 0x4

    .line 6
    const/4 v2, 0x0

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0021()V

    invoke-static {v0, v1, v2, v2, v2}, Lvmj;->t(IILjava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    .line 10
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0022(Ljava/lang/Object;)V

    .line 11
    .line 12
    sget-object v1, Lsaf;->d:Lgx8;

    .line 13
    .line 14
    const-string v1, "READER_RENDER_FAILED"

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0023()V

    invoke-static {v1, v0}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0024()V

    .line 18
    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v1, "PSPDFKit failed to open doc "

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 27
    .line 28
    .line 29
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0025()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0026()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0027(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0028()V

    invoke-static {v0, p1}, Lu2j;->N(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0029()V

    .line 37
    const/4 p1, 0x0

    .line 38
    .line 39
    .line 40
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0030()V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0031(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0032()V

    invoke-virtual {p0, p1, v0, v2}, Lcom/scribd/app/viewer/DocumentViewFragment;->v(ZLjava/lang/Integer;Landroid/content/Intent;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0033()V

    .line 45
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0034()V

    return-void
.end method

.method public final onDocumentLoaded(Lcom/pspdfkit/document/PdfDocument;)V
    .registers 26

    .line 1
    .line 2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0035()V

    move-object/from16 v0, p0

    .line 3
    .line 4
    move-object/from16 v1, p1

    .line 5
    const/4 v2, 0x1

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0036()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    move-result-object v3

    invoke-static/range {v3 .. v3}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0037(Ljava/lang/Object;)V

    .line 10
    .line 11
    iget-object v4, v0, Lbzc;->b:Lcom/scribd/app/viewer/PDFViewFragment;

    .line 12
    .line 13
    iget-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 14
    .line 15
    const-string v6, "Scribd-PDF"

    .line 16
    .line 17
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0038()V

    if-nez v5, :cond_2f

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0039()V

    .line 18
    .line 19
    const-string v0, "Can\'t setup after loading document because PDF fragment is null"

    .line 20
    .line 21
    .line 22
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0040()V

    invoke-static {v6, v0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0041()V

    .line 23
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0042()V

    return-void

    .line 24
    .line 25
    :cond_2f
    iput-object v1, v4, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0043()V

    invoke-static {v4}, Lcom/hitel/scribdlocal/LocalPdfs;->loaded(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0044()V

    .line 26
    .line 27
    .line 28
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0045()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 29
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0046(Ljava/lang/Object;)V

    .line 30
    .line 31
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0047()V

    if-nez v5, :cond_4e

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0048()V

    .line 32
    .line 33
    goto/16 :goto_7f0

    .line 34
    .line 35
    :cond_4e
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0049()V

    invoke-virtual {v5}, Lscf;->N()Z

    .line 39
    move-result v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0050(Z)V

    .line 40
    const/4 v7, -0x1

    .line 41
    .line 42
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0051()V

    if-eqz v5, :cond_7a

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0052()V

    .line 43
    .line 44
    .line 45
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0053()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 46
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0054(Ljava/lang/Object;)V

    .line 47
    .line 48
    iget-object v5, v5, Lznh;->b:Ltnh;

    .line 49
    .line 50
    .line 51
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0055()V

    invoke-virtual {v5}, Ltnh;->t()I

    .line 52
    move-result v5

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0056()V

    .line 53
    goto :goto_7b

    .line 54
    :cond_7a
    move v5, v7

    .line 55
    .line 56
    :goto_7b
    iget-object v8, v4, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 57
    .line 58
    .line 59
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0057()V

    invoke-virtual {v8, v5}, Lcom/pspdfkit/ui/PdfFragment;->setBackgroundColor(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0058()V

    .line 60
    .line 61
    .line 62
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0059()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 63
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0060(Ljava/lang/Object;)V

    .line 64
    .line 65
    const/16 v8, 0x8

    .line 66
    const/4 v9, 0x0

    .line 67
    .line 68
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0061()V

    if-nez v5, :cond_9d

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0062()V

    .line 69
    .line 70
    goto/16 :goto_267

    .line 71
    .line 72
    .line 73
    :cond_9d
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0063()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 74
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0064(Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    const v10, 0x7f0a05cb

    .line 78
    .line 79
    .line 80
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0065()V

    invoke-virtual {v5, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 81
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0066(Ljava/lang/Object;)V

    .line 82
    .line 83
    check-cast v5, Landroid/view/ViewStub;

    .line 84
    .line 85
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0067()V

    if-eqz v5, :cond_cd

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0068()V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0069()V

    invoke-virtual {v5}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 89
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0070(Ljava/lang/Object;)V

    .line 90
    .line 91
    check-cast v5, Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 92
    .line 93
    iput-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 94
    goto :goto_e8

    .line 95
    .line 96
    .line 97
    :cond_cd
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0071()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    .line 98
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0072(Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    const v10, 0x7f0a05ca

    .line 102
    .line 103
    .line 104
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0073()V

    invoke-virtual {v5, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 105
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0074(Ljava/lang/Object;)V

    .line 106
    .line 107
    check-cast v5, Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 108
    .line 109
    iput-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 110
    .line 111
    :goto_e8
    iget-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 112
    .line 113
    .line 114
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0075()V

    invoke-virtual {v5}, Lcom/pspdfkit/ui/search/PdfSearchViewModular;->hide()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0076()V

    .line 115
    .line 116
    new-instance v5, Ljava/lang/StringBuilder;

    .line 117
    .line 118
    const-string v10, "setUpSearch "

    .line 119
    .line 120
    .line 121
    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    iget-object v10, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 124
    .line 125
    .line 126
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0077()V

    invoke-virtual {v10}, Lscf;->N()Z

    .line 127
    move-result v10

    invoke-static/range {v10 .. v10}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0078(Z)V

    .line 128
    xor-int/2addr v10, v2

    .line 129
    .line 130
    .line 131
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0079()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0080()V

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0081(Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0082()V

    invoke-static {v6, v5}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0083()V

    .line 139
    .line 140
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 141
    .line 142
    .line 143
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0084()V

    invoke-virtual {v5}, Lscf;->N()Z

    .line 144
    move-result v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0085(Z)V

    .line 145
    .line 146
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0086()V

    if-nez v5, :cond_223

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0087()V

    .line 147
    .line 148
    iget-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 149
    .line 150
    .line 151
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0088()V

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 152
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0089(Ljava/lang/Object;)V

    .line 153
    .line 154
    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 155
    .line 156
    .line 157
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0090()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 158
    move-result-object v10

    invoke-static/range {v10 .. v10}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0091(Ljava/lang/Object;)V

    .line 159
    .line 160
    instance-of v11, v10, Landroidx/appcompat/app/AppCompatActivity;

    .line 161
    .line 162
    const/high16 v12, 0x42400000    # 48.0f

    .line 163
    .line 164
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0092()V

    if-eqz v11, :cond_18e

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0093()V

    .line 165
    move-object v11, v10

    .line 166
    .line 167
    check-cast v11, Landroidx/appcompat/app/AppCompatActivity;

    .line 168
    .line 169
    .line 170
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0094()V

    invoke-virtual {v11}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Lhb;

    .line 171
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0095(Ljava/lang/Object;)V

    .line 172
    .line 173
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0096()V

    if-nez v11, :cond_183

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0097()V

    .line 174
    .line 175
    const-string v11, "Action Bar is missing!"

    .line 176
    .line 177
    .line 178
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0098()V

    invoke-static {v11}, Lu2j;->L(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0099()V

    .line 179
    .line 180
    .line 181
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0100()V

    invoke-static {v12, v10}, Ll5b;->g(FLandroid/content/Context;)I

    .line 182
    move-result v10

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0101()V

    .line 183
    goto :goto_1b8

    .line 184
    .line 185
    .line 186
    :cond_183
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0102()V

    invoke-virtual {v11}, Lhb;->e()I

    .line 187
    move-result v10

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0103()V

    .line 188
    goto :goto_1b8

    .line 189
    .line 190
    :cond_18e
    new-instance v11, Ljava/lang/StringBuilder;

    .line 191
    .line 192
    const-string v13, "Activity is not an AppCompatActivity: "

    .line 193
    .line 194
    .line 195
    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0104()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0105()V

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0106(Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0107()V

    invoke-static {v11}, Lu2j;->L(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0108()V

    .line 206
    .line 207
    .line 208
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0109()V

    invoke-static {v12, v10}, Ll5b;->g(FLandroid/content/Context;)I

    .line 209
    move-result v10

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0110()V

    .line 210
    .line 211
    .line 212
    :goto_1b8
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0111()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 213
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0112(Ljava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0113()V

    invoke-static {v11}, Ll5b;->q(Landroid/content/Context;)I

    .line 217
    move-result v11

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0114()V

    .line 218
    add-int/2addr v11, v10

    .line 219
    .line 220
    iput v11, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 221
    .line 222
    iget-object v10, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 223
    .line 224
    .line 225
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0115()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 226
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0116(Ljava/lang/Object;)V

    .line 227
    .line 228
    .line 229
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0117()V

    invoke-static {v10, v11}, Lheb;->f(Lcom/pspdfkit/ui/search/PdfSearchViewModular;Lznh;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0118()V

    .line 230
    .line 231
    iget-object v10, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 232
    .line 233
    .line 234
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0119()V

    invoke-virtual {v10, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0120()V

    .line 235
    .line 236
    iget-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->z1:Lcom/pspdfkit/ui/search/PdfSearchViewModular;

    .line 237
    .line 238
    new-instance v10, Lzyc;

    .line 239
    .line 240
    .line 241
    invoke-direct {v10, v4}, Lzyc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;)V

    .line 242
    .line 243
    .line 244
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0121()V

    invoke-virtual {v5, v10}, Lcom/pspdfkit/ui/search/AbstractPdfSearchView;->setSearchViewListener(Lcom/pspdfkit/ui/search/PdfSearchView$Listener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0122()V

    .line 245
    .line 246
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 247
    .line 248
    new-instance v10, Lyyc;

    .line 249
    .line 250
    .line 251
    invoke-direct {v10, v4, v9}, Lyyc;-><init>(Lcom/scribd/app/viewer/PDFViewFragment;I)V

    .line 252
    .line 253
    iget-object v5, v5, Lfn6;->a:Lik1;

    .line 254
    .line 255
    iget-object v5, v5, Lik1;->f:Landroid/widget/ImageView;

    .line 256
    .line 257
    .line 258
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0123()V

    invoke-virtual {v5, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0124()V

    .line 259
    .line 260
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 261
    .line 262
    iget-object v5, v5, Lfn6;->a:Lik1;

    .line 263
    .line 264
    iget-object v5, v5, Lik1;->f:Landroid/widget/ImageView;

    .line 265
    .line 266
    .line 267
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0125()V

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0126()V

    .line 268
    goto :goto_267

    .line 269
    .line 270
    :cond_223
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 271
    .line 272
    iget-object v10, v5, Lfn6;->a:Lik1;

    .line 273
    .line 274
    iget-object v11, v10, Lik1;->f:Landroid/widget/ImageView;

    .line 275
    .line 276
    .line 277
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0127()V

    invoke-virtual {v11, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0128()V

    .line 278
    .line 279
    iget-object v5, v5, Lfn6;->g:Landroid/content/res/Resources;

    .line 280
    .line 281
    .line 282
    const v11, 0x7f0701c1

    .line 283
    .line 284
    .line 285
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0129()V

    invoke-virtual {v5, v11}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    .line 286
    move-result v5

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0130()V

    .line 287
    .line 288
    iget-object v10, v10, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 289
    .line 290
    .line 291
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0131()V

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 292
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0132(Ljava/lang/Object;)V

    .line 293
    .line 294
    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 295
    .line 296
    iget v12, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 297
    .line 298
    iget v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 299
    .line 300
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 301
    .line 302
    .line 303
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0133()V

    invoke-virtual {v11, v12, v13, v5, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0134()V

    .line 304
    .line 305
    .line 306
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0135()V

    invoke-virtual {v10, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0136()V

    .line 307
    .line 308
    .line 309
    :goto_267
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0137()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/PDFViewFragment;->G0()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0138()V

    .line 310
    .line 311
    iget-object v5, v4, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 312
    .line 313
    .line 314
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0139()V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 315
    .line 316
    .line 317
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0140()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 318
    .line 319
    iput-object v1, v5, Lwyc;->c:Lcom/pspdfkit/document/PdfDocument;

    .line 320
    .line 321
    .line 322
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0141()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/PDFViewFragment;->H0()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0142()V

    .line 323
    .line 324
    iget-boolean v0, v0, Lbzc;->a:Z

    .line 325
    .line 326
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0143()V

    if-eqz v0, :cond_7f4

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0144()V

    .line 327
    .line 328
    iget-object v0, v4, Lcom/scribd/app/viewer/PDFViewFragment;->p1:Lcom/pspdfkit/document/PdfDocument;

    .line 329
    .line 330
    .line 331
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0145()V

    invoke-interface {v0}, Lcom/pspdfkit/document/PdfDocument;->getPageCount()I

    .line 332
    move-result v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0146(I)V

    .line 333
    .line 334
    iput v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 335
    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    .line 337
    .line 338
    const-string v1, "Page count: "

    .line 339
    .line 340
    .line 341
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 342
    .line 343
    iget v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 344
    .line 345
    .line 346
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0147()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 347
    .line 348
    .line 349
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0148()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 350
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0149(Ljava/lang/Object;)V

    .line 351
    .line 352
    .line 353
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0150()V

    invoke-static {v6, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0151()V

    .line 354
    .line 355
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 356
    .line 357
    const-string v1, "page_count_disp"

    .line 358
    .line 359
    .line 360
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0152()V

    invoke-virtual {v0, v1}, Ltdf;->a(Ljava/lang/String;)I

    .line 361
    move-result v0

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0153()V

    .line 362
    .line 363
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 364
    .line 365
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0154()V

    if-le v0, v2, :cond_347

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0155()V

    .line 366
    .line 367
    iget-object v0, v5, Lfn6;->a:Lik1;

    .line 368
    .line 369
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 370
    .line 371
    .line 372
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0156()V

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0157()V

    .line 373
    .line 374
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 375
    .line 376
    iget v3, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 377
    sub-int/2addr v3, v2

    .line 378
    .line 379
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 380
    .line 381
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 382
    .line 383
    .line 384
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0158()V

    invoke-virtual {v0, v3}, Lcom/scribd/app/ui/HistorySeekBar;->setMaxContentProgress(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0159()V

    .line 385
    .line 386
    iget v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 387
    .line 388
    iget-object v3, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 389
    .line 390
    iget-boolean v5, v3, Lscf;->j:Z

    .line 391
    .line 392
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0160()V

    if-eqz v5, :cond_3a4

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0161()V

    .line 393
    .line 394
    iget-object v3, v3, Lscf;->m:Lnk6;

    .line 395
    .line 396
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0162()V

    if-eqz v3, :cond_3a4

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0163()V

    .line 397
    .line 398
    .line 399
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0164()V

    invoke-virtual {v3}, Lnk6;->isFullVersionAvailable()Z

    .line 400
    move-result v3

    invoke-static/range {v3 .. v3}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0165(Z)V

    .line 401
    .line 402
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0166()V

    if-eqz v3, :cond_3a4

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0167()V

    .line 403
    int-to-double v10, v0

    .line 404
    .line 405
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 406
    .line 407
    .line 408
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0168()V

    invoke-virtual {v0, v1}, Ltdf;->a(Ljava/lang/String;)I

    .line 409
    move-result v0

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0169()V

    .line 410
    int-to-double v0, v0

    .line 411
    div-double/2addr v10, v0

    .line 412
    .line 413
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 414
    .line 415
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 416
    .line 417
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 418
    .line 419
    iput-wide v10, v0, Lcom/scribd/app/ui/HistorySeekBar;->k:D

    .line 420
    .line 421
    iput-boolean v2, v0, Lcom/scribd/app/ui/HistorySeekBar;->p:Z

    .line 422
    .line 423
    .line 424
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0170()V

    invoke-virtual {v0}, Lcom/scribd/app/ui/HistorySeekBar;->g()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0171()V

    .line 425
    goto :goto_3a4

    .line 426
    .line 427
    :cond_347
    iget-object v0, v5, Lfn6;->a:Lik1;

    .line 428
    .line 429
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 430
    .line 431
    .line 432
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0172()V

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0173()V

    .line 433
    .line 434
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 435
    .line 436
    iget-object v1, v0, Lfn6;->g:Landroid/content/res/Resources;

    .line 437
    .line 438
    .line 439
    const v5, 0x7f1306ab

    .line 440
    .line 441
    .line 442
    filled-new-array {v3, v3}, [Ljava/lang/Object;

    .line 443
    move-result-object v3

    .line 444
    .line 445
    .line 446
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0174()V

    invoke-virtual {v1, v5, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 447
    move-result-object v1

    invoke-static/range {v1 .. v1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0175(Ljava/lang/Object;)V

    .line 448
    .line 449
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 450
    .line 451
    iget-object v0, v0, Lik1;->h:Landroid/widget/TextView;

    .line 452
    .line 453
    .line 454
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0176()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0177()V

    .line 455
    .line 456
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 457
    .line 458
    iget-object v1, v0, Lfn6;->g:Landroid/content/res/Resources;

    .line 459
    .line 460
    const/16 v3, 0x64

    .line 461
    .line 462
    .line 463
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0178()V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 464
    move-result-object v3

    invoke-static/range {v3 .. v3}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0179(Ljava/lang/Object;)V

    .line 465
    .line 466
    .line 467
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 468
    move-result-object v3

    .line 469
    .line 470
    .line 471
    const v5, 0x7f130b74

    .line 472
    .line 473
    .line 474
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0180()V

    invoke-virtual {v1, v5, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 475
    move-result-object v1

    invoke-static/range {v1 .. v1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0181(Ljava/lang/Object;)V

    .line 476
    .line 477
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 478
    .line 479
    iget-object v0, v0, Lik1;->g:Landroid/widget/TextView;

    .line 480
    .line 481
    .line 482
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0182()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0183()V

    .line 483
    .line 484
    .line 485
    :cond_3a4
    :goto_3a4
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0184()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getArguments()Landroid/os/Bundle;

    .line 486
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0185(Ljava/lang/Object;)V

    .line 487
    .line 488
    const-string v1, "jump_to_page_zerobased"

    .line 489
    .line 490
    .line 491
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0186()V

    invoke-virtual {v0, v1, v7}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 492
    move-result v0

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0187()V

    .line 493
    .line 494
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0188()V

    if-eq v0, v7, :cond_43f

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0189()V

    .line 495
    .line 496
    iget-object v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 497
    .line 498
    .line 499
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0190()V

    invoke-virtual {v1}, Lj8;->y()Z

    .line 500
    move-result v1

    invoke-static/range {v1 .. v1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0191(Z)V

    .line 501
    .line 502
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0192()V

    if-eqz v1, :cond_3ec

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0193()V

    .line 503
    .line 504
    iget v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 505
    sub-int/2addr v1, v2

    .line 506
    .line 507
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0194()V

    if-le v0, v1, :cond_3ec

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0195()V

    .line 508
    const/4 v0, 0x0

    .line 509
    .line 510
    .line 511
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0196()V

    invoke-virtual {v4, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->A0(F)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0197()V

    .line 512
    goto :goto_43b

    .line 513
    .line 514
    :cond_3ec
    :try_start_3ec
    iget-object v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->S:Lfde;

    .line 515
    .line 516
    iget v3, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 517
    sub-int/2addr v3, v2

    .line 518
    .line 519
    .line 520
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0198()V

    invoke-virtual {v1, v3}, Lfde;->a(I)I

    .line 521
    move-result v1

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0199()V

    .line 522
    .line 523
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0200()V

    if-eq v1, v0, :cond_406

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0201()V

    .line 524
    const/4 v3, 0x4

    .line 525
    .line 526
    iput v3, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 527
    :cond_406
    int-to-float v1, v1

    .line 528
    .line 529
    .line 530
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0202()V

    invoke-virtual {v4, v1}, Lcom/scribd/app/viewer/DocumentViewFragment;->A0(F)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0203()V

    .line 531
    .line 532
    iput v1, v4, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 533
    int-to-float v0, v0

    .line 534
    .line 535
    .line 536
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0204()V

    invoke-virtual {v4, v0, v9}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0205()V

    .line 537
    .line 538
    .line 539
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0206()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 540
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0207(Ljava/lang/Object;)V

    .line 541
    .line 542
    .line 543
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0208()V

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->supportInvalidateOptionsMenu()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0209()V
    :try_end_42f
    .catch Lssd; {:try_start_3ec .. :try_end_42f} :catch_430

    .line 544
    goto :goto_43b

    .line 545
    .line 546
    :catch_430
    const-string v0, "Unable to restore reading history"

    .line 547
    .line 548
    .line 549
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0210()V

    invoke-static {v6, v0}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0211()V

    .line 550
    .line 551
    :goto_43b
    iput-boolean v2, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->d1:Z

    .line 552
    .line 553
    goto/16 :goto_783

    .line 554
    .line 555
    :cond_43f
    :try_start_43f
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->S:Lfde;

    .line 556
    .line 557
    iget v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 558
    sub-int/2addr v1, v2

    .line 559
    .line 560
    .line 561
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0212()V

    invoke-virtual {v0, v1}, Lfde;->a(I)I

    .line 562
    move-result v0

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0213()V

    .line 563
    .line 564
    iput v0, v4, Lcom/scribd/app/viewer/PDFViewFragment;->E1:I

    .line 565
    int-to-float v0, v0

    .line 566
    .line 567
    .line 568
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0214()V

    invoke-virtual {v4, v0, v9}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0215()V

    .line 569
    .line 570
    iget v0, v4, Lcom/scribd/app/viewer/PDFViewFragment;->E1:I

    .line 571
    int-to-float v0, v0

    .line 572
    .line 573
    .line 574
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0216()V

    invoke-virtual {v4, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->A0(F)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0217()V

    .line 575
    .line 576
    iput v0, v4, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 577
    .line 578
    iput-boolean v2, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->d1:Z
    :try_end_46a
    .catch Lssd; {:try_start_43f .. :try_end_46a} :catch_46c

    .line 579
    .line 580
    goto/16 :goto_76f

    .line 581
    :catch_46c
    move-exception v0

    .line 582
    .line 583
    new-instance v1, Looa;

    .line 584
    .line 585
    const/16 v3, 0x11

    .line 586
    .line 587
    .line 588
    invoke-direct {v1, v3, v4}, Looa;-><init>(ILjava/lang/Object;)V

    .line 589
    .line 590
    .line 591
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0218()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 592
    move-result-object v3

    invoke-static/range {v3 .. v3}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0219(Ljava/lang/Object;)V

    .line 593
    .line 594
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0220()V

    if-eqz v3, :cond_6ea

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0221()V

    .line 595
    .line 596
    .line 597
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0222()V

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 598
    move-result-object v3

    invoke-static/range {v3 .. v3}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0223(Ljava/lang/Object;)V

    .line 599
    .line 600
    iget-object v5, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 601
    .line 602
    new-instance v6, Lrm6;

    .line 603
    const/4 v7, 0x2

    .line 604
    .line 605
    .line 606
    invoke-direct {v6, v4, v7}, Lrm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 607
    .line 608
    new-instance v7, Lom6;

    .line 609
    const/4 v8, 0x7

    .line 610
    .line 611
    .line 612
    invoke-direct {v7, v4, v8}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 613
    .line 614
    sget-object v8, Lvd6;->a:Ljava/util/HashMap;

    .line 615
    .line 616
    .line 617
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0224()V

    invoke-virtual {v5}, Lscf;->s()Z

    .line 618
    move-result v8

    invoke-static/range {v8 .. v8}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0225(Z)V

    .line 619
    .line 620
    new-instance v10, Lbk;

    .line 621
    .line 622
    .line 623
    const v11, 0x7f140325

    .line 624
    .line 625
    .line 626
    invoke-direct {v10, v3, v11}, Lbk;-><init>(Landroid/content/Context;I)V

    .line 627
    .line 628
    sget-object v11, Lbgi;->B:Lbgi;

    .line 629
    .line 630
    .line 631
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0226()V

    invoke-virtual {v11}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 632
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0227(Ljava/lang/Object;)V

    .line 633
    .line 634
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0228()V

    if-eqz v11, :cond_4d1

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0229()V

    .line 635
    .line 636
    .line 637
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0230()V

    invoke-virtual {v11}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 638
    move-result-object v12

    invoke-static/range {v12 .. v12}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0231(Ljava/lang/Object;)V

    .line 639
    goto :goto_4d2

    .line 640
    :cond_4d1
    const/4 v12, 0x0

    .line 641
    .line 642
    .line 643
    :goto_4d2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0232()V

    invoke-static {v5, v11}, Lvd6;->B(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Z

    .line 644
    move-result v13

    invoke-static/range {v13 .. v13}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0233(Z)V

    .line 645
    .line 646
    iget-object v14, v10, Lbk;->a:Lxj;

    .line 647
    .line 648
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0234()V

    if-eqz v13, :cond_54e

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0235()V

    .line 649
    .line 650
    .line 651
    const v6, 0x7f130949

    .line 652
    .line 653
    .line 654
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0236()V

    invoke-virtual {v10, v6}, Lbk;->d(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0237()V

    .line 655
    .line 656
    .line 657
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0238()V

    invoke-virtual {v11}, Lcom/scribd/api/models/UserAccountInfo;->getCreditNextAccrualDate()I

    .line 658
    move-result v6

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0239()V

    .line 659
    .line 660
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0240()V

    if-lez v6, :cond_52f

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0241()V

    .line 661
    .line 662
    const-string v8, "title"

    .line 663
    .line 664
    .line 665
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0242()V

    invoke-virtual {v5, v8}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 666
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0243(Ljava/lang/Object;)V

    .line 667
    int-to-long v11, v6

    .line 668
    .line 669
    .line 670
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0244()V

    invoke-static {v11, v12}, Ltrh;->e(J)Ljava/lang/String;

    .line 671
    move-result-object v6

    invoke-static/range {v6 .. v6}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0245(Ljava/lang/Object;)V

    .line 672
    .line 673
    .line 674
    filled-new-array {v5, v6}, [Ljava/lang/Object;

    .line 675
    move-result-object v5

    .line 676
    .line 677
    .line 678
    const v6, 0x7f130943

    .line 679
    .line 680
    .line 681
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0246()V

    invoke-virtual {v3, v6, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 682
    move-result-object v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0247(Ljava/lang/Object;)V

    .line 683
    .line 684
    iput-object v5, v14, Lxj;->g:Ljava/lang/CharSequence;

    .line 685
    goto :goto_53b

    .line 686
    .line 687
    .line 688
    :cond_52f
    const v5, 0x7f130942

    .line 689
    .line 690
    .line 691
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0248()V

    invoke-virtual {v10, v5}, Lbk;->a(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0249()V

    .line 692
    .line 693
    :goto_53b
    new-instance v5, Lsd6;

    .line 694
    .line 695
    .line 696
    invoke-direct {v5, v3, v9}, Lsd6;-><init>(Landroid/app/Activity;I)V

    .line 697
    .line 698
    .line 699
    const v3, 0x7f13093d

    .line 700
    .line 701
    .line 702
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0250()V

    invoke-virtual {v10, v3, v5}, Lbk;->b(ILandroid/content/DialogInterface$OnClickListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0251()V

    .line 703
    .line 704
    goto/16 :goto_6d4

    .line 705
    .line 706
    :cond_54e
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0252()V

    if-eqz v8, :cond_55a

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0253()V

    .line 707
    .line 708
    .line 709
    const v13, 0x7f1301f1

    .line 710
    goto :goto_55d

    .line 711
    .line 712
    .line 713
    :cond_55a
    const v13, 0x7f1301f3

    .line 714
    .line 715
    .line 716
    :goto_55d
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0254()V

    invoke-virtual {v10, v13}, Lbk;->d(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0255()V

    .line 717
    .line 718
    iget-object v13, v5, Lscf;->d0:Ljava/lang/String;

    .line 719
    .line 720
    const-string v15, "plus"

    .line 721
    .line 722
    .line 723
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0256()V

    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 724
    move-result v13

    invoke-static/range {v13 .. v13}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0257(Z)V

    .line 725
    .line 726
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0258()V

    if-eqz v13, :cond_67d

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0259()V

    .line 727
    .line 728
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0260()V

    if-eqz v12, :cond_67d

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0261()V

    .line 729
    .line 730
    .line 731
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0262()V

    invoke-virtual {v12}, Lcom/scribd/api/models/MembershipInfo;->getPlanType()Ljava/lang/String;

    .line 732
    move-result-object v13

    invoke-static/range {v13 .. v13}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0263(Ljava/lang/Object;)V

    .line 733
    .line 734
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0264()V

    if-eqz v13, :cond_67d

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0265()V

    .line 735
    .line 736
    .line 737
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0266()V

    invoke-virtual {v12}, Lcom/scribd/api/models/MembershipInfo;->getPlanType()Ljava/lang/String;

    .line 738
    move-result-object v12

    invoke-static/range {v12 .. v12}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0267(Ljava/lang/Object;)V

    .line 739
    .line 740
    .line 741
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0268()V

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 742
    move-result v12

    invoke-static/range {v12 .. v12}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0269(Z)V

    .line 743
    .line 744
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0270()V

    if-eqz v12, :cond_670

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0271()V

    .line 745
    .line 746
    .line 747
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0272()V

    invoke-virtual {v11}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 748
    move-result-object v12

    invoke-static/range {v12 .. v12}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0273(Ljava/lang/Object;)V

    .line 749
    .line 750
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0274()V

    if-eqz v12, :cond_64b

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0275()V

    .line 751
    .line 752
    .line 753
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0276()V

    invoke-virtual {v11}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 754
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0277(Ljava/lang/Object;)V

    .line 755
    .line 756
    .line 757
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0278()V

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 758
    move-result v11

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0279()V

    .line 759
    .line 760
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0280()V

    if-lez v11, :cond_64b

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0281()V

    .line 761
    .line 762
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0282()V

    if-eqz v8, :cond_5ec

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0283()V

    .line 763
    .line 764
    .line 765
    const v11, 0x7f13094a

    .line 766
    goto :goto_5ef

    .line 767
    .line 768
    .line 769
    :cond_5ec
    const v11, 0x7f13094b

    .line 770
    .line 771
    .line 772
    :goto_5ef
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0284()V

    invoke-virtual {v10, v11}, Lbk;->d(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0285()V

    .line 773
    .line 774
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0286()V

    if-eqz v8, :cond_604

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0287()V

    .line 775
    .line 776
    .line 777
    const v8, 0x7f13094f

    .line 778
    goto :goto_607

    .line 779
    .line 780
    .line 781
    :cond_604
    const v8, 0x7f130950

    .line 782
    .line 783
    .line 784
    :goto_607
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0288()V

    invoke-virtual {v10, v8}, Lbk;->a(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0289()V

    .line 785
    .line 786
    .line 787
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0290()V

    invoke-virtual {v5}, Lscf;->s()Z

    .line 788
    move-result v8

    invoke-static/range {v8 .. v8}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0291(Z)V

    .line 789
    .line 790
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0292()V

    if-eqz v8, :cond_626

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0293()V

    .line 791
    .line 792
    .line 793
    const v5, 0x7f13094d

    .line 794
    goto :goto_63f

    .line 795
    .line 796
    .line 797
    :cond_626
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0294()V

    invoke-virtual {v5}, Lscf;->w()Z

    .line 798
    move-result v5

    invoke-static/range {v5 .. v5}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0295(Z)V

    .line 799
    .line 800
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0296()V

    if-eqz v5, :cond_63c

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0297()V

    .line 801
    .line 802
    .line 803
    const v5, 0x7f13094e

    .line 804
    goto :goto_63f

    .line 805
    .line 806
    .line 807
    :cond_63c
    const v5, 0x7f13094c

    .line 808
    .line 809
    :goto_63f
    new-instance v8, Ltd6;

    .line 810
    .line 811
    .line 812
    invoke-direct {v8, v9, v6, v7}, Ltd6;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 813
    .line 814
    .line 815
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0298()V

    invoke-virtual {v10, v5, v8}, Lbk;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lbk;

    .line 816
    goto :goto_6c3

    .line 817
    .line 818
    .line 819
    :cond_64b
    const v5, 0x7f130948

    .line 820
    .line 821
    .line 822
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0299()V

    invoke-virtual {v10, v5}, Lbk;->d(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0300()V

    .line 823
    .line 824
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0301()V

    if-eqz v8, :cond_663

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0302()V

    .line 825
    .line 826
    .line 827
    const v5, 0x7f130944

    .line 828
    goto :goto_666

    .line 829
    .line 830
    .line 831
    :cond_663
    const v5, 0x7f130945

    .line 832
    .line 833
    .line 834
    :goto_666
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0303()V

    invoke-virtual {v10, v5}, Lbk;->a(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0304()V

    .line 835
    goto :goto_6c3

    .line 836
    .line 837
    .line 838
    :cond_670
    const v5, 0x7f130946

    .line 839
    .line 840
    .line 841
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0305()V

    invoke-virtual {v10, v5}, Lbk;->a(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0306()V

    .line 842
    goto :goto_6c3

    .line 843
    .line 844
    :cond_67d
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0307()V

    if-eqz v8, :cond_689

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0308()V

    .line 845
    .line 846
    .line 847
    const v6, 0x7f130940

    .line 848
    goto :goto_68c

    .line 849
    .line 850
    .line 851
    :cond_689
    const v6, 0x7f130941

    .line 852
    .line 853
    .line 854
    :goto_68c
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0309()V

    invoke-virtual {v10, v6}, Lbk;->a(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0310()V

    .line 855
    .line 856
    sget-object v6, Lbgi;->B:Lbgi;

    .line 857
    .line 858
    .line 859
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0311()V

    invoke-virtual {v6}, Lbgi;->l()Z

    .line 860
    move-result v6

    invoke-static/range {v6 .. v6}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0312(Z)V

    .line 861
    .line 862
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0313()V

    if-nez v6, :cond_6c3

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0314()V

    .line 863
    .line 864
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0315()V

    if-eqz v8, :cond_6b5

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0316()V

    .line 865
    .line 866
    .line 867
    const v13, 0x7f1301f1

    .line 868
    goto :goto_6b8

    .line 869
    .line 870
    .line 871
    :cond_6b5
    const v13, 0x7f1301f3

    .line 872
    .line 873
    :goto_6b8
    new-instance v6, Lud6;

    .line 874
    .line 875
    .line 876
    invoke-direct {v6, v7, v3, v8, v5}, Lud6;-><init>(Lom6;Landroidx/fragment/app/FragmentActivity;ZLscf;)V

    .line 877
    .line 878
    .line 879
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0317()V

    invoke-virtual {v10, v13, v6}, Lbk;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lbk;

    .line 880
    .line 881
    :cond_6c3
    :goto_6c3
    new-instance v5, Lsd6;

    .line 882
    .line 883
    .line 884
    invoke-direct {v5, v3, v2}, Lsd6;-><init>(Landroid/app/Activity;I)V

    .line 885
    .line 886
    .line 887
    const v3, 0x7f130025

    .line 888
    .line 889
    .line 890
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0318()V

    invoke-virtual {v10, v3, v5}, Lbk;->b(ILandroid/content/DialogInterface$OnClickListener;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0319()V

    .line 891
    .line 892
    :goto_6d4
    new-instance v3, Ltd6;

    .line 893
    .line 894
    .line 895
    invoke-direct {v3, v2, v1, v7}, Ltd6;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 896
    .line 897
    .line 898
    const v1, 0x7f130947

    .line 899
    .line 900
    .line 901
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0320()V

    invoke-virtual {v10, v1, v3}, Lbk;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lbk;

    .line 902
    .line 903
    iput-boolean v9, v14, Lxj;->n:Z

    .line 904
    .line 905
    .line 906
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0321()V

    invoke-virtual {v10}, Lbk;->e()Lck;

    .line 907
    .line 908
    :cond_6ea
    iget-object v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 909
    .line 910
    iget v2, v0, Lssd;->a:I

    .line 911
    .line 912
    iget v0, v0, Lssd;->b:I

    .line 913
    .line 914
    sget-object v3, Lzrd$a;->page:Lzrd$a;

    .line 915
    .line 916
    .line 917
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0322()V

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 918
    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0323(Ljava/lang/Object;)V

    .line 919
    .line 920
    .line 921
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0324()V

    invoke-virtual {v1}, Lscf;->k()I

    .line 922
    move-result v3

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0325()V

    .line 923
    .line 924
    .line 925
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0326()V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 926
    move-result-object v11

    invoke-static/range {v11 .. v11}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0327(Ljava/lang/Object;)V

    .line 927
    .line 928
    .line 929
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0328()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 930
    move-result-object v13

    invoke-static/range {v13 .. v13}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0329(Ljava/lang/Object;)V

    .line 931
    .line 932
    .line 933
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0330()V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 934
    move-result-object v15

    invoke-static/range {v15 .. v15}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0331(Ljava/lang/Object;)V

    .line 935
    .line 936
    const-string v0, "document_type"

    .line 937
    .line 938
    .line 939
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0332()V

    invoke-virtual {v1, v0}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 940
    move-result-object v19

    invoke-static/range {v19 .. v19}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0333(Ljava/lang/Object;)V

    .line 941
    .line 942
    .line 943
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0334()V

    invoke-virtual {v1}, Lscf;->I()Z

    .line 944
    move-result v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0335(Z)V

    .line 945
    .line 946
    .line 947
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0336()V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 948
    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0337(Ljava/lang/Object;)V

    .line 949
    .line 950
    const-string v22, "reader_version"

    .line 951
    .line 952
    const-string v23, "1.0"

    .line 953
    .line 954
    sget-object v10, Lasd;->a:Lasd;

    .line 955
    .line 956
    sget-object v12, Lasd;->e:Lasd;

    .line 957
    .line 958
    sget-object v14, Lasd;->f:Lasd;

    .line 959
    .line 960
    sget-object v16, Lasd;->c:Lasd;

    .line 961
    .line 962
    sget-object v18, Lasd;->d:Lasd;

    .line 963
    .line 964
    sget-object v20, Lasd;->g:Lasd;

    .line 965
    .line 966
    .line 967
    filled-new-array/range {v10 .. v23}, [Ljava/lang/Object;

    .line 968
    move-result-object v0

    .line 969
    .line 970
    .line 971
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0338()V

    invoke-static {v0}, Ly5b;->u([Ljava/lang/Object;)Ljava/util/HashMap;

    .line 972
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0339(Ljava/lang/Object;)V

    .line 973
    .line 974
    sget-object v1, Lsaf;->d:Lgx8;

    .line 975
    .line 976
    const-string v1, "PROGRESS_OUT_OF_BOUNDS"

    .line 977
    .line 978
    .line 979
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0340()V

    invoke-static {v1, v0}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0341()V

    .line 980
    .line 981
    :goto_76f
    new-instance v0, Lkf;

    .line 982
    .line 983
    const/16 v1, 0xa

    .line 984
    .line 985
    .line 986
    invoke-direct {v0, v1, v4}, Lkf;-><init>(ILjava/lang/Object;)V

    .line 987
    .line 988
    iput-object v0, v4, Lcom/scribd/app/viewer/PDFViewFragment;->I1:Lkf;

    .line 989
    .line 990
    const-wide/16 v1, 0x2710

    .line 991
    .line 992
    .line 993
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0342()V

    invoke-static {v0, v1, v2}, Lz7i;->b(Ly7i;J)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0343()V

    .line 994
    .line 995
    .line 996
    :goto_783
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0344()V

    invoke-virtual {v4, v9}, Lcom/scribd/app/viewer/DocumentViewFragment;->w0(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0345()V

    .line 997
    .line 998
    .line 999
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0346()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 1000
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0347(Ljava/lang/Object;)V

    .line 1001
    .line 1002
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0348()V

    if-eqz v0, :cond_7f0

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0349()V

    .line 1003
    .line 1004
    .line 1005
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0350()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 1006
    move-result-object v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0351(Ljava/lang/Object;)V

    .line 1007
    .line 1008
    check-cast v0, Ljava/util/ArrayList;

    .line 1009
    .line 1010
    .line 1011
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0352()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1012
    move-result v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0353(Z)V

    .line 1013
    .line 1014
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0354()V

    if-nez v0, :cond_7f0

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0355()V

    .line 1015
    .line 1016
    iget-object v0, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 1017
    .line 1018
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->n:Landroid/view/View;

    .line 1019
    .line 1020
    .line 1021
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0356()V

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0357()V

    .line 1022
    .line 1023
    sget-object v0, Lzv7;->c:Lzv7;

    .line 1024
    .line 1025
    .line 1026
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0358()V

    invoke-virtual {v0}, Lzv7;->a()Z

    .line 1027
    move-result v0

    invoke-static/range {v0 .. v0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0359(Z)V

    .line 1028
    .line 1029
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0360()V

    if-nez v0, :cond_7de

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0361()V

    .line 1030
    goto :goto_7f0

    .line 1031
    .line 1032
    .line 1033
    :cond_7de
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0362()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/DocumentViewFragment;->b0()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0363()V

    .line 1034
    .line 1035
    .line 1036
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0364()V

    invoke-virtual {v4}, Lcom/scribd/app/viewer/DocumentViewFragment;->Q()V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0365()V

    .line 1037
    :cond_7f0
    :goto_7f0
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0366()V

    return-void

    .line 1038
    .line 1039
    :cond_7f4
    iget-object v0, v4, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 1040
    .line 1041
    iget v1, v4, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 1042
    float-to-int v1, v1

    .line 1043
    .line 1044
    .line 1045
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0367()V

    invoke-virtual {v0, v1, v9}, Lcom/pspdfkit/ui/PdfFragment;->setPageIndex(IZ)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0368()V

    .line 1046
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0369()V

    return-void
.end method

.method public final onDocumentSave(Lcom/pspdfkit/document/PdfDocument;Lcom/pspdfkit/document/DocumentSaveOptions;)Z
    .registers 3

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final onDocumentSaveCancelled(Lcom/pspdfkit/document/PdfDocument;)V
    .registers 2

    .line 1
    return-void
.end method

.method public final onDocumentSaveFailed(Lcom/pspdfkit/document/PdfDocument;Ljava/lang/Throwable;)V
    .registers 3

    .line 1
    .line 2
    const-string p0, "onDocumentSaveFailed called"

    .line 3
    .line 4
    .line 5
    invoke-static {p0, p2}, Lu2j;->N(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    return-void
.end method

.method public final onDocumentSaved(Lcom/pspdfkit/document/PdfDocument;)V
    .registers 2

    .line 1
    .line 2
    const-string p0, "onDocumentSaved called"

    .line 3
    .line 4
    .line 5
    invoke-static {p0}, Lu2j;->L(Ljava/lang/String;)V

    .line 6
    return-void
.end method

.method public final onDocumentZoomed(Lcom/pspdfkit/document/PdfDocument;IF)V
    .registers 4

    .line 1
    return-void
.end method

.method public final onPageChanged(Lcom/pspdfkit/document/PdfDocument;I)V
    .registers 44

    .line 1
    .line 2
    move-object/from16 v0, p0

    .line 3
    .line 4
    move/from16 v1, p2

    .line 5
    .line 6
    iget-object v0, v0, Lbzc;->b:Lcom/scribd/app/viewer/PDFViewFragment;

    .line 7
    .line 8
    iget-object v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 9
    .line 10
    iget-object v3, v0, Lcom/scribd/app/viewer/PDFViewFragment;->I1:Lkf;

    .line 11
    const/4 v4, 0x0

    .line 12
    const/4 v5, 0x0

    .line 13
    const/4 v6, 0x1

    .line 14
    .line 15
    if-eqz v3, :cond_18

    .line 16
    .line 17
    new-array v7, v6, [Ly7i;

    .line 18
    .line 19
    aput-object v3, v7, v5

    .line 20
    .line 21
    .line 22
    invoke-static {v7}, Lz7i;->c([Ly7i;)V

    .line 23
    .line 24
    iput-object v4, v0, Lcom/scribd/app/viewer/PDFViewFragment;->I1:Lkf;

    .line 25
    .line 26
    :cond_18
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v3, v1, v2}, Loxb;->m(ILjava/util/List;)V

    .line 30
    .line 31
    iget v3, v0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 32
    .line 33
    iput v3, v0, Lcom/scribd/app/viewer/PDFViewFragment;->G1:F

    .line 34
    int-to-float v7, v1

    .line 35
    .line 36
    iput v7, v0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 37
    sub-float/2addr v3, v7

    .line 38
    .line 39
    .line 40
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 41
    move-result v3

    .line 42
    .line 43
    const/high16 v8, 0x3f800000    # 1.0f

    .line 44
    .line 45
    cmpl-float v3, v3, v8

    .line 46
    const/4 v8, 0x2

    .line 47
    const/4 v9, 0x3

    .line 48
    .line 49
    if-lez v3, :cond_104

    .line 50
    .line 51
    iput-boolean v6, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->b1:Z

    .line 52
    .line 53
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 54
    .line 55
    iget-object v10, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v10}, Lscf;->k()I

    .line 59
    move-result v10

    .line 60
    .line 61
    iget-object v11, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 62
    .line 63
    const-string v12, "document_type"

    .line 64
    .line 65
    .line 66
    invoke-virtual {v11, v12}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 67
    move-result-object v16

    .line 68
    .line 69
    iget v11, v0, Lcom/scribd/app/viewer/PDFViewFragment;->G1:F

    .line 70
    .line 71
    .line 72
    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 73
    move-result-object v11

    .line 74
    .line 75
    iget v12, v0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 76
    .line 77
    .line 78
    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 79
    move-result-object v12

    .line 80
    .line 81
    iget-object v13, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v13}, Lscf;->f()Ljava/lang/String;

    .line 85
    move-result-object v30

    .line 86
    .line 87
    sget-object v13, Lzrd$a;->page:Lzrd$a;

    .line 88
    .line 89
    .line 90
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 91
    move-result-object v26

    .line 92
    .line 93
    iget-object v13, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 94
    .line 95
    iget-boolean v14, v13, Lscf;->j:Z

    .line 96
    .line 97
    iget-object v13, v13, Lscf;->m:Lnk6;

    .line 98
    .line 99
    if-eqz v13, :cond_6b

    .line 100
    .line 101
    .line 102
    invoke-virtual {v13}, Lnk6;->isPmp()Z

    .line 103
    move-result v13

    .line 104
    .line 105
    if-eqz v13, :cond_6b

    .line 106
    move v13, v6

    .line 107
    goto :goto_6c

    .line 108
    :cond_6b
    move v13, v5

    .line 109
    .line 110
    :goto_6c
    iget-object v15, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 111
    .line 112
    iget-object v15, v15, Lscf;->m:Lnk6;

    .line 113
    .line 114
    if-eqz v15, :cond_8b

    .line 115
    .line 116
    .line 117
    invoke-virtual {v15}, Lnk6;->getAccessLevel()Lb8;

    .line 118
    move-result-object v15

    .line 119
    .line 120
    if-eqz v15, :cond_8b

    .line 121
    .line 122
    iget-object v15, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 123
    .line 124
    iget-object v15, v15, Lscf;->m:Lnk6;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v15}, Lnk6;->getAccessLevel()Lb8;

    .line 128
    move-result-object v15

    .line 129
    .line 130
    .line 131
    invoke-virtual {v15}, Lb8;->getLevel()I

    .line 132
    move-result v15

    .line 133
    .line 134
    .line 135
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 136
    move-result-object v15

    .line 137
    .line 138
    move-object/from16 v36, v15

    .line 139
    goto :goto_8d

    .line 140
    .line 141
    :cond_8b
    move-object/from16 v36, v4

    .line 142
    .line 143
    :goto_8d
    iget-object v15, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->P:Ljava/util/UUID;

    .line 144
    .line 145
    iget-object v3, v3, Lfn6;->a:Lik1;

    .line 146
    .line 147
    iget-object v3, v3, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 148
    .line 149
    move-object/from16 p0, v4

    .line 150
    .line 151
    iget v4, v3, Lcom/scribd/app/ui/HistorySeekBar;->h:I

    .line 152
    .line 153
    if-eqz v4, :cond_106

    .line 154
    .line 155
    if-eq v4, v6, :cond_a8

    .line 156
    .line 157
    if-eq v4, v8, :cond_a5

    .line 158
    .line 159
    if-ne v4, v9, :cond_a4

    .line 160
    .line 161
    const-string v4, "drag"

    .line 162
    .line 163
    :goto_a1
    move-object/from16 v22, v4

    .line 164
    goto :goto_ab

    .line 165
    :cond_a4
    throw p0

    .line 166
    .line 167
    :cond_a5
    const-string v4, "tap"

    .line 168
    goto :goto_a1

    .line 169
    .line 170
    :cond_a8
    const-string v4, "dot_tap"

    .line 171
    goto :goto_a1

    .line 172
    .line 173
    .line 174
    :goto_ab
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 175
    move-result-object v4

    .line 176
    .line 177
    .line 178
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 179
    move-result-object v18

    .line 180
    .line 181
    .line 182
    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 183
    move-result-object v20

    .line 184
    .line 185
    if-eqz v14, :cond_be

    .line 186
    .line 187
    const-string v10, "preview"

    .line 188
    .line 189
    :goto_bb
    move-object/from16 v28, v10

    .line 190
    goto :goto_c1

    .line 191
    .line 192
    :cond_be
    const-string v10, "full"

    .line 193
    goto :goto_bb

    .line 194
    .line 195
    :goto_c1
    sget-object v10, Lbgi;->B:Lbgi;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v10}, Lbgi;->l()Z

    .line 199
    move-result v10

    .line 200
    .line 201
    .line 202
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 203
    move-result-object v32

    .line 204
    .line 205
    .line 206
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 207
    move-result-object v34

    .line 208
    .line 209
    const-string v39, "reader_version"

    .line 210
    .line 211
    const-string v40, "1.0"

    .line 212
    .line 213
    const-string v13, "doc_id"

    .line 214
    .line 215
    move-object/from16 v38, v15

    .line 216
    .line 217
    const-string v15, "doc_type"

    .line 218
    .line 219
    const-string v17, "source_offset"

    .line 220
    .line 221
    const-string v19, "destination_offset"

    .line 222
    .line 223
    const-string v21, "action"

    .line 224
    .line 225
    const-string v23, "format"

    .line 226
    .line 227
    const-string v24, "pdf"

    .line 228
    .line 229
    const-string v25, "offset_type"

    .line 230
    .line 231
    const-string v27, "preview_status"

    .line 232
    .line 233
    const-string v29, "format_id"

    .line 234
    .line 235
    const-string v31, "is_subscriber"

    .line 236
    .line 237
    const-string v33, "document_pmp_status"

    .line 238
    .line 239
    const-string v35, "access_level"

    .line 240
    .line 241
    const-string v37, "doc_session"

    .line 242
    move-object v14, v4

    .line 243
    .line 244
    .line 245
    filled-new-array/range {v13 .. v40}, [Ljava/lang/Object;

    .line 246
    move-result-object v4

    .line 247
    .line 248
    .line 249
    invoke-static {v4}, Ly5b;->u([Ljava/lang/Object;)Ljava/util/HashMap;

    .line 250
    move-result-object v4

    .line 251
    .line 252
    sget-object v10, Lsaf;->d:Lgx8;

    .line 253
    .line 254
    const-string v10, "READER_SCRUBBER"

    .line 255
    .line 256
    .line 257
    invoke-static {v10, v4}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    .line 258
    .line 259
    iput v5, v3, Lcom/scribd/app/ui/HistorySeekBar;->h:I

    .line 260
    goto :goto_106

    .line 261
    .line 262
    :cond_104
    move-object/from16 p0, v4

    .line 263
    .line 264
    :cond_106
    :goto_106
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v3, v1, v2}, Loxb;->m(ILjava/util/List;)V

    .line 268
    .line 269
    iget v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 270
    .line 271
    const-string v3, "DocumentViewFragment"

    .line 272
    .line 273
    const/16 v4, 0xf

    .line 274
    .line 275
    if-ne v2, v4, :cond_116

    .line 276
    .line 277
    iput v9, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 278
    goto :goto_153

    .line 279
    :cond_116
    const/4 v10, 0x4

    .line 280
    .line 281
    if-eq v2, v10, :cond_125

    .line 282
    .line 283
    const/16 v10, 0xb

    .line 284
    .line 285
    if-eq v2, v10, :cond_125

    .line 286
    .line 287
    const/16 v10, 0xc

    .line 288
    .line 289
    if-eq v2, v10, :cond_125

    .line 290
    .line 291
    const/16 v10, 0xd

    .line 292
    .line 293
    if-ne v2, v10, :cond_153

    .line 294
    .line 295
    :cond_125
    iget v2, v0, Lcom/scribd/app/viewer/PDFViewFragment;->G1:F

    .line 296
    float-to-double v10, v2

    .line 297
    float-to-int v2, v2

    .line 298
    add-int/2addr v2, v6

    .line 299
    .line 300
    new-instance v12, Ljava/lang/StringBuilder;

    .line 301
    .line 302
    const-string v13, "onSwipeOrJump(toOffset="

    .line 303
    .line 304
    .line 305
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 306
    .line 307
    .line 308
    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 309
    .line 310
    const-string v13, ", toReference="

    .line 311
    .line 312
    .line 313
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    .line 315
    .line 316
    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    const-string v13, ")"

    .line 319
    .line 320
    .line 321
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    .line 323
    .line 324
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 325
    move-result-object v12

    .line 326
    .line 327
    .line 328
    invoke-static {v3, v12}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    .line 330
    iget-object v12, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 331
    .line 332
    iget-boolean v12, v12, Lscf;->j:Z

    .line 333
    .line 334
    if-nez v12, :cond_153

    .line 335
    .line 336
    iget-object v12, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->y:Lb2a;

    .line 337
    .line 338
    .line 339
    invoke-virtual {v12, v10, v11, v2}, Lb2a;->s(DI)V

    .line 340
    .line 341
    :cond_153
    :goto_153
    iget v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 342
    .line 343
    iget-object v10, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->y:Lb2a;

    .line 344
    .line 345
    iget v11, v0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 346
    float-to-double v11, v11

    .line 347
    .line 348
    iput-wide v11, v10, Lb2a;->w:D

    .line 349
    .line 350
    .line 351
    invoke-virtual {v10}, Lb2a;->t()V

    .line 352
    .line 353
    .line 354
    invoke-virtual {v0, v1}, Lcom/scribd/app/viewer/DocumentViewFragment;->w0(I)V

    .line 355
    .line 356
    iget-object v10, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 357
    .line 358
    iget-boolean v10, v10, Lscf;->j:Z

    .line 359
    .line 360
    if-nez v10, :cond_199

    .line 361
    .line 362
    iget-object v10, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->A0:Lx1a;

    .line 363
    .line 364
    if-nez v10, :cond_172

    .line 365
    .line 366
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->x:Lu1a;

    .line 367
    .line 368
    .line 369
    invoke-virtual {v3}, Lu1a;->a()V

    .line 370
    goto :goto_199

    .line 371
    .line 372
    :cond_172
    iget-wide v11, v10, Lx1a;->a:D

    .line 373
    .line 374
    iget v13, v0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 375
    float-to-double v14, v13

    .line 376
    .line 377
    cmpg-double v14, v11, v14

    .line 378
    .line 379
    if-gez v14, :cond_185

    .line 380
    .line 381
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->x:Lu1a;

    .line 382
    .line 383
    .line 384
    invoke-virtual {v10}, Lx1a;->a()Ljava/lang/String;

    .line 385
    move-result-object v10

    .line 386
    .line 387
    .line 388
    invoke-virtual {v3, v10}, Lu1a;->e(Ljava/lang/String;)V

    .line 389
    goto :goto_199

    .line 390
    :cond_185
    float-to-double v13, v13

    .line 391
    .line 392
    cmpl-double v11, v11, v13

    .line 393
    .line 394
    if-lez v11, :cond_194

    .line 395
    .line 396
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->x:Lu1a;

    .line 397
    .line 398
    .line 399
    invoke-virtual {v10}, Lx1a;->a()Ljava/lang/String;

    .line 400
    move-result-object v10

    .line 401
    .line 402
    .line 403
    invoke-virtual {v3, v10}, Lu1a;->f(Ljava/lang/String;)V

    .line 404
    goto :goto_199

    .line 405
    .line 406
    :cond_194
    const-string v10, "Tried to jump back to the same place. Something is wrong in your jump back history."

    .line 407
    .line 408
    .line 409
    invoke-static {v3, v10}, Lu2j;->e0(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    .line 411
    :cond_199
    :goto_199
    iput v7, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 412
    .line 413
    new-instance v3, Lvm6;

    .line 414
    .line 415
    .line 416
    invoke-direct {v3, v0, v1, v5}, Lvm6;-><init>(Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;II)V

    .line 417
    .line 418
    .line 419
    invoke-static {v3}, Lz7i;->d(Ly7i;)V

    .line 420
    .line 421
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 422
    .line 423
    iget-object v10, v3, Lnm6;->a:Lmm6;

    .line 424
    .line 425
    if-eqz v10, :cond_1b0

    .line 426
    .line 427
    iget v10, v3, Lnm6;->l:I

    .line 428
    .line 429
    if-eq v10, v8, :cond_1b0

    .line 430
    .line 431
    .line 432
    invoke-virtual {v3}, Lnm6;->b()V

    .line 433
    .line 434
    :cond_1b0
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 435
    .line 436
    iget v8, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 437
    .line 438
    iput v8, v3, Lnm6;->l:I

    .line 439
    .line 440
    .line 441
    invoke-static {}, Lorg/joda/time/DateTimeUtils;->currentTimeMillis()J

    .line 442
    move-result-wide v10

    .line 443
    .line 444
    iput-wide v10, v3, Lnm6;->f:J

    .line 445
    .line 446
    iput v7, v3, Lnm6;->b:F

    .line 447
    .line 448
    const/high16 v7, -0x40800000    # -1.0f

    .line 449
    .line 450
    iput v7, v3, Lnm6;->c:F

    .line 451
    const/4 v7, -0x1

    .line 452
    .line 453
    iput v7, v3, Lnm6;->d:I

    .line 454
    .line 455
    iput v7, v3, Lnm6;->e:I

    .line 456
    .line 457
    .line 458
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 459
    move-result-object v8

    .line 460
    .line 461
    new-instance v10, Ljej;

    .line 462
    .line 463
    const/16 v11, 0x13

    .line 464
    .line 465
    .line 466
    invoke-direct {v10, v11, v0}, Ljej;-><init>(ILjava/lang/Object;)V

    .line 467
    .line 468
    .line 469
    invoke-virtual {v3, v8, v10}, Lnm6;->c(Landroidx/fragment/app/FragmentActivity;Ljej;)V

    .line 470
    .line 471
    .line 472
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->v0()V

    .line 473
    .line 474
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->S:Lfde;

    .line 475
    .line 476
    .line 477
    invoke-virtual {v3}, Lfde;->b()V

    .line 478
    .line 479
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 480
    .line 481
    .line 482
    invoke-virtual {v3}, Lj8;->C()Z

    .line 483
    move-result v3

    .line 484
    .line 485
    if-eqz v3, :cond_213

    .line 486
    .line 487
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->f0:Ljg1;

    .line 488
    .line 489
    .line 490
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 491
    int-to-long v10, v2

    .line 492
    .line 493
    const-wide/16 v12, 0x64

    .line 494
    .line 495
    cmp-long v8, v10, v12

    .line 496
    .line 497
    if-gtz v8, :cond_1f3

    .line 498
    move v8, v6

    .line 499
    goto :goto_1f4

    .line 500
    :cond_1f3
    move v8, v5

    .line 501
    .line 502
    :goto_1f4
    mul-int/lit8 v10, v1, 0x64

    .line 503
    .line 504
    mul-int/lit8 v2, v2, 0x14

    .line 505
    .line 506
    if-le v10, v2, :cond_213

    .line 507
    .line 508
    if-nez v8, :cond_200

    .line 509
    .line 510
    iget-boolean v2, v3, Ljg1;->d:Z

    .line 511
    .line 512
    if-eqz v2, :cond_213

    .line 513
    .line 514
    :cond_200
    iget-object v2, v3, Ljg1;->a:Lscf;

    .line 515
    .line 516
    iput-boolean v6, v2, Lscf;->v:Z

    .line 517
    .line 518
    new-instance v2, Lig1;

    .line 519
    .line 520
    .line 521
    invoke-direct {v2, v5, v3}, Lig1;-><init>(ILjava/lang/Object;)V

    .line 522
    .line 523
    move-object/from16 v6, p0

    .line 524
    .line 525
    .line 526
    invoke-static {v2, v6}, Lkp5;->b(Lip5;Ly7i;)V

    .line 527
    .line 528
    iget-object v2, v3, Ljg1;->b:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 529
    .line 530
    .line 531
    invoke-virtual {v2, v9}, Lcom/scribd/app/viewer/DocumentViewFragment;->a0(I)V

    .line 532
    .line 533
    :cond_213
    iput v4, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 534
    .line 535
    iget v2, v0, Lcom/scribd/app/viewer/PDFViewFragment;->E1:I

    .line 536
    .line 537
    if-lez v2, :cond_226

    .line 538
    .line 539
    if-eq v2, v1, :cond_226

    .line 540
    .line 541
    iget-object v3, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 542
    .line 543
    sget-object v4, Lzrd$a;->page:Lzrd$a;

    .line 544
    .line 545
    .line 546
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 547
    move-result-object v4

    .line 548
    .line 549
    .line 550
    invoke-static {v3, v2, v1, v4}, Locb;->e(Lscf;IILjava/lang/String;)V

    .line 551
    .line 552
    :cond_226
    iput v7, v0, Lcom/scribd/app/viewer/PDFViewFragment;->E1:I

    .line 553
    .line 554
    .line 555
    invoke-virtual {v0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 556
    move-result-object v1

    .line 557
    .line 558
    if-eqz v1, :cond_26b

    .line 559
    .line 560
    .line 561
    invoke-virtual {v0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 562
    move-result-object v1

    .line 563
    .line 564
    check-cast v1, Ljava/util/ArrayList;

    .line 565
    .line 566
    .line 567
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 568
    move-result v1

    .line 569
    .line 570
    if-eqz v1, :cond_23b

    .line 571
    goto :goto_26b

    .line 572
    .line 573
    .line 574
    :cond_23b
    :goto_23b
    invoke-virtual {v0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 575
    move-result-object v1

    .line 576
    .line 577
    check-cast v1, Ljava/util/ArrayList;

    .line 578
    .line 579
    .line 580
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 581
    move-result v1

    .line 582
    .line 583
    if-ge v5, v1, :cond_26b

    .line 584
    .line 585
    .line 586
    invoke-virtual {v0}, Lcom/scribd/app/viewer/PDFViewFragment;->x()Ljava/util/List;

    .line 587
    move-result-object v1

    .line 588
    .line 589
    check-cast v1, Ljava/util/ArrayList;

    .line 590
    .line 591
    .line 592
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 593
    move-result-object v1

    .line 594
    .line 595
    check-cast v1, Ll6d;

    .line 596
    .line 597
    iget-object v1, v1, Ll6d;->a:Lcom/pspdfkit/annotations/actions/Action;

    .line 598
    .line 599
    instance-of v2, v1, Lcom/pspdfkit/annotations/actions/GoToAction;

    .line 600
    .line 601
    if-eqz v2, :cond_268

    .line 602
    .line 603
    check-cast v1, Lcom/pspdfkit/annotations/actions/GoToAction;

    .line 604
    .line 605
    .line 606
    invoke-virtual {v1}, Lcom/pspdfkit/annotations/actions/GoToAction;->getPageIndex()I

    .line 607
    move-result v1

    .line 608
    int-to-float v1, v1

    .line 609
    .line 610
    iget v2, v0, Lcom/scribd/app/viewer/PDFViewFragment;->F1:F

    .line 611
    .line 612
    cmpg-float v1, v1, v2

    .line 613
    .line 614
    if-gtz v1, :cond_26b

    .line 615
    .line 616
    iput v5, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z0:I

    .line 617
    .line 618
    :cond_268
    add-int/lit8 v5, v5, 0x1

    .line 619
    goto :goto_23b

    .line 620
    :cond_26b
    :goto_26b
    return-void
.end method

.method public final onPageClick(Lcom/pspdfkit/document/PdfDocument;ILandroid/view/MotionEvent;Landroid/graphics/PointF;Lcom/pspdfkit/annotations/Annotation;)Z
    .registers 12

    .line 1
    .line 2
    new-instance p1, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    const-string v0, "Click - pageNum: "

    .line 5
    .line 6
    .line 7
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v0, ", a: "

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const-string p5, ", pointF: "

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    move-result-object p1

    .line 31
    .line 32
    const-string p5, "Scribd-PDF"

    .line 33
    .line 34
    .line 35
    invoke-static {p5, p1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    iget-object p0, p0, Lbzc;->b:Lcom/scribd/app/viewer/PDFViewFragment;

    .line 38
    .line 39
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 40
    const/4 v0, 0x0

    .line 41
    .line 42
    if-nez p1, :cond_30

    .line 43
    .line 44
    const-string p0, "Can\'t handle on page click because PDF fragment is null"

    .line 45
    .line 46
    .line 47
    invoke-static {p5, p0}, Lu2j;->H(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    return v0

    .line 49
    .line 50
    :cond_30
    if-nez p3, :cond_38

    .line 51
    .line 52
    const-string p0, "MotionEvent null in PDF viewer onPageClick"

    .line 53
    .line 54
    .line 55
    invoke-static {p0}, Lu2j;->L(Ljava/lang/String;)V

    .line 56
    return v0

    .line 57
    .line 58
    :cond_38
    iget-object p1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->B1:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 62
    move-result p1

    .line 63
    int-to-float p1, p1

    .line 64
    .line 65
    const/high16 p3, 0x3e000000    # 0.125f

    .line 66
    mul-float/2addr p3, p1

    .line 67
    .line 68
    const/high16 p5, 0x3f600000    # 0.875f

    .line 69
    mul-float/2addr p1, p5

    .line 70
    .line 71
    new-instance p5, Landroid/graphics/PointF;

    .line 72
    .line 73
    .line 74
    invoke-direct {p5}, Landroid/graphics/PointF;-><init>()V

    .line 75
    .line 76
    if-eqz p4, :cond_14c

    .line 77
    .line 78
    .line 79
    invoke-virtual {p5, p4}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 80
    .line 81
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1}, Lcom/pspdfkit/ui/PdfFragment;->getViewProjection()Lcom/pspdfkit/projection/ViewProjection;

    .line 85
    move-result-object v1

    .line 86
    .line 87
    .line 88
    invoke-interface {v1, p5, p2}, Lcom/pspdfkit/projection/ViewProjection;->toViewPoint(Landroid/graphics/PointF;I)V

    .line 89
    .line 90
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->u1:Ltyc;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    iget-object v2, v1, Ltyc;->a:Ljava/util/LinkedHashMap;

    .line 96
    .line 97
    .line 98
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 99
    move-result-object v3

    .line 100
    .line 101
    .line 102
    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    move-result-object v2

    .line 104
    .line 105
    check-cast v2, Lryc;

    .line 106
    const/4 v3, 0x0

    .line 107
    .line 108
    if-nez v2, :cond_6e

    .line 109
    move-object v1, v3

    .line 110
    goto :goto_a7

    .line 111
    .line 112
    :cond_6e
    iget v4, p4, Landroid/graphics/PointF;->y:F

    .line 113
    float-to-long v4, v4

    .line 114
    .line 115
    .line 116
    invoke-virtual {v2, v4, v5}, Ltp9;->a(J)Ljava/util/ArrayList;

    .line 117
    move-result-object v2

    .line 118
    .line 119
    .line 120
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 121
    move-result-object v2

    .line 122
    .line 123
    .line 124
    :cond_79
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 125
    move-result v4

    .line 126
    .line 127
    if-eqz v4, :cond_8f

    .line 128
    .line 129
    .line 130
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 131
    move-result-object v4

    .line 132
    move-object v5, v4

    .line 133
    .line 134
    check-cast v5, Lsyc;

    .line 135
    .line 136
    iget-object v5, v5, Lsyc;->d:Landroid/graphics/RectF;

    .line 137
    .line 138
    .line 139
    invoke-static {v5, p4}, Lddb;->g(Landroid/graphics/RectF;Landroid/graphics/PointF;)Z

    .line 140
    move-result v5

    .line 141
    .line 142
    if-eqz v5, :cond_79

    .line 143
    goto :goto_90

    .line 144
    :cond_8f
    move-object v4, v3

    .line 145
    .line 146
    :goto_90
    check-cast v4, Lsyc;

    .line 147
    .line 148
    if-eqz v4, :cond_9f

    .line 149
    .line 150
    iget-object v2, v4, Lsyc;->a:Lg10;

    .line 151
    .line 152
    iget-object v4, v4, Lsyc;->c:Landroid/graphics/RectF;

    .line 153
    .line 154
    .line 155
    invoke-static {v4, p4}, Lddb;->g(Landroid/graphics/RectF;Landroid/graphics/PointF;)Z

    .line 156
    move-result v4

    .line 157
    .line 158
    if-eqz v4, :cond_9f

    .line 159
    goto :goto_a0

    .line 160
    :cond_9f
    move-object v2, v3

    .line 161
    .line 162
    :goto_a0
    iput-object v2, v1, Ltyc;->d:Lg10;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v1}, Lcom/pspdfkit/ui/drawable/PdfDrawableProvider;->notifyDrawablesChanged()V

    .line 166
    .line 167
    iget-object v1, v1, Ltyc;->d:Lg10;

    .line 168
    .line 169
    :goto_a7
    iput-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->N1:Lg10;

    .line 170
    .line 171
    if-eqz v1, :cond_d4

    .line 172
    .line 173
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->R:Lbd;

    .line 174
    .line 175
    if-nez v1, :cond_d4

    .line 176
    .line 177
    new-instance p1, Lczc;

    .line 178
    .line 179
    .line 180
    invoke-direct {p1, v0, p0}, Lczc;-><init>(ILjava/lang/Object;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 184
    move-result-object p2

    .line 185
    .line 186
    check-cast p2, Landroidx/appcompat/app/AppCompatActivity;

    .line 187
    .line 188
    .line 189
    invoke-virtual {p2, p1}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Lad;)Lbd;

    .line 190
    move-result-object p1

    .line 191
    .line 192
    .line 193
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->U()Z

    .line 194
    move-result p2

    .line 195
    .line 196
    if-eqz p2, :cond_c7

    .line 197
    .line 198
    .line 199
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->P()V

    .line 200
    .line 201
    .line 202
    :cond_c7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 203
    move-result-object p2

    .line 204
    .line 205
    .line 206
    invoke-static {p2}, Ll5b;->F(Landroid/app/Activity;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->v0()V

    .line 210
    .line 211
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->R:Lbd;

    .line 212
    return v0

    .line 213
    .line 214
    :cond_d4
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->R:Lbd;

    .line 215
    .line 216
    .line 217
    invoke-static {v1}, Lcom/scribd/app/viewer/PDFViewFragment;->J0(Lbd;)V

    .line 218
    .line 219
    iget-object v1, p0, Lcom/scribd/app/viewer/PDFViewFragment;->v1:Lwyc;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 223
    .line 224
    iget-object v2, v1, Lwyc;->b:Ljava/util/LinkedHashMap;

    .line 225
    .line 226
    .line 227
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 228
    move-result-object v4

    .line 229
    .line 230
    .line 231
    invoke-virtual {v2, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    move-result-object v2

    .line 233
    .line 234
    check-cast v2, Luyc;

    .line 235
    .line 236
    if-nez v2, :cond_ef

    .line 237
    .line 238
    sget-object p2, Lp27;->a:Lp27;

    .line 239
    goto :goto_124

    .line 240
    .line 241
    :cond_ef
    iget-object v1, v1, Lwyc;->c:Lcom/pspdfkit/document/PdfDocument;

    .line 242
    .line 243
    if-eqz v1, :cond_146

    .line 244
    .line 245
    .line 246
    invoke-interface {v1, p2}, Lcom/pspdfkit/document/PdfDocument;->getPageSize(I)Lcom/pspdfkit/utils/Size;

    .line 247
    move-result-object p2

    .line 248
    .line 249
    iget p2, p2, Lcom/pspdfkit/utils/Size;->width:F

    .line 250
    .line 251
    sget v1, Lwyc;->j:I

    .line 252
    int-to-float v1, v1

    .line 253
    sub-float/2addr p2, v1

    .line 254
    .line 255
    sget v1, Lwyc;->k:I

    .line 256
    int-to-float v1, v1

    .line 257
    .line 258
    sub-float v1, p2, v1

    .line 259
    .line 260
    iget v3, p4, Landroid/graphics/PointF;->x:F

    .line 261
    .line 262
    cmpg-float v1, v1, v3

    .line 263
    .line 264
    if-gtz v1, :cond_122

    .line 265
    .line 266
    cmpg-float p2, v3, p2

    .line 267
    .line 268
    if-gtz p2, :cond_122

    .line 269
    .line 270
    iget p2, p4, Landroid/graphics/PointF;->y:F

    .line 271
    float-to-long v3, p2

    .line 272
    .line 273
    .line 274
    invoke-virtual {v2, v3, v4}, Ltp9;->a(J)Ljava/util/ArrayList;

    .line 275
    move-result-object p2

    .line 276
    .line 277
    .line 278
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    .line 279
    move-result-object p2

    .line 280
    .line 281
    check-cast p2, Lvyc;

    .line 282
    .line 283
    if-eqz p2, :cond_11f

    .line 284
    .line 285
    iget-object p2, p2, Lvyc;->a:Ljava/util/ArrayList;

    .line 286
    .line 287
    if-nez p2, :cond_124

    .line 288
    .line 289
    :cond_11f
    sget-object p2, Lp27;->a:Lp27;

    .line 290
    goto :goto_124

    .line 291
    .line 292
    :cond_122
    sget-object p2, Lp27;->a:Lp27;

    .line 293
    .line 294
    .line 295
    :cond_124
    :goto_124
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 296
    move-result p4

    .line 297
    .line 298
    if-nez p4, :cond_155

    .line 299
    .line 300
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 301
    .line 302
    iget-object p3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 303
    .line 304
    const-string p4, "document_type"

    .line 305
    .line 306
    .line 307
    invoke-virtual {p3, p4}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 308
    move-result-object p3

    .line 309
    .line 310
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 311
    .line 312
    .line 313
    invoke-virtual {p0}, Lscf;->i()Ljava/lang/String;

    .line 314
    move-result-object p0

    .line 315
    .line 316
    .line 317
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 318
    .line 319
    new-instance p4, Lqic;

    .line 320
    .line 321
    .line 322
    invoke-direct {p4, p1, p2, p3, p0}, Lqic;-><init>(Loxb;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    invoke-static {p4}, Lz7i;->d(Ly7i;)V

    .line 326
    return v0

    .line 327
    .line 328
    :cond_146
    const-string p0, "pdfDocument"

    .line 329
    .line 330
    .line 331
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 332
    throw v3

    .line 333
    .line 334
    :cond_14c
    iget-object p4, p0, Lcom/scribd/app/viewer/PDFViewFragment;->o1:Lcom/pspdfkit/ui/PdfFragment;

    .line 335
    .line 336
    .line 337
    invoke-virtual {p4}, Lcom/pspdfkit/ui/PdfFragment;->getViewProjection()Lcom/pspdfkit/projection/ViewProjection;

    .line 338
    move-result-object p4

    .line 339
    .line 340
    .line 341
    invoke-interface {p4, p5, p2}, Lcom/pspdfkit/projection/ViewProjection;->toViewPoint(Landroid/graphics/PointF;I)V

    .line 342
    .line 343
    :cond_155
    iget p2, p5, Landroid/graphics/PointF;->x:F

    .line 344
    const/4 p4, 0x0

    .line 345
    .line 346
    cmpl-float p4, p2, p4

    .line 347
    const/4 p5, 0x1

    .line 348
    .line 349
    const/high16 v1, 0x3f800000    # 1.0f

    .line 350
    .line 351
    const/16 v2, 0xa

    .line 352
    .line 353
    if-ltz p4, :cond_171

    .line 354
    .line 355
    cmpg-float p3, p2, p3

    .line 356
    .line 357
    if-gez p3, :cond_171

    .line 358
    .line 359
    iget p3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 360
    float-to-int p4, p3

    .line 361
    .line 362
    if-lez p4, :cond_171

    .line 363
    .line 364
    iput v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 365
    sub-float/2addr p3, v1

    .line 366
    .line 367
    .line 368
    invoke-virtual {p0, p3, p5}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    .line 369
    return v0

    .line 370
    .line 371
    :cond_171
    cmpl-float p1, p2, p1

    .line 372
    .line 373
    if-lez p1, :cond_19d

    .line 374
    .line 375
    .line 376
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->T()Z

    .line 377
    move-result p1

    .line 378
    .line 379
    if-nez p1, :cond_184

    .line 380
    .line 381
    iput v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 382
    .line 383
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 384
    add-float/2addr p1, v1

    .line 385
    .line 386
    .line 387
    invoke-virtual {p0, p1, p5}, Lcom/scribd/app/viewer/PDFViewFragment;->K0(FZ)V

    .line 388
    return v0

    .line 389
    .line 390
    .line 391
    :cond_184
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->U()Z

    .line 392
    move-result p1

    .line 393
    .line 394
    if-eqz p1, :cond_199

    .line 395
    .line 396
    .line 397
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->T()Z

    .line 398
    move-result p1

    .line 399
    .line 400
    if-eqz p1, :cond_199

    .line 401
    .line 402
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 403
    .line 404
    iget-boolean p1, p1, Lscf;->j:Z

    .line 405
    .line 406
    if-nez p1, :cond_199

    .line 407
    .line 408
    .line 409
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->m0()V

    .line 410
    .line 411
    .line 412
    :cond_199
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->W()V

    .line 413
    return v0

    .line 414
    .line 415
    :cond_19d
    const-wide/16 p1, 0x1770

    .line 416
    .line 417
    iput-wide p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->f1:J

    .line 418
    .line 419
    .line 420
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->U()Z

    .line 421
    move-result p1

    .line 422
    .line 423
    if-eqz p1, :cond_1ab

    .line 424
    .line 425
    .line 426
    invoke-virtual {p0}, Lcom/scribd/app/viewer/PDFViewFragment;->O()V

    .line 427
    goto :goto_1ae

    .line 428
    .line 429
    .line 430
    :cond_1ab
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->m0()V

    .line 431
    .line 432
    .line 433
    :goto_1ae
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->v0()V

    .line 434
    return v0
.end method

.method public final onPageUpdated(Lcom/pspdfkit/document/PdfDocument;I)V
    .registers 3

    .line 1
    return-void
.end method
