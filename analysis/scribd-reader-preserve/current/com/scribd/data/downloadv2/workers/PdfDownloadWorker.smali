.class public final Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;
.super Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;
.source "Scribd"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u0013BQ\u0008\u0007\u0012\u0008\u0008\u0001\u0010\u0003\u001a\u00020\u0002\u0012\u0008\u0008\u0001\u0010\u0005\u001a\u00020\u0004\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0008\u0008\u0001\u0010\u000b\u001a\u00020\n\u0012\u0006\u0010\r\u001a\u00020\u000c\u0012\u0006\u0010\u000f\u001a\u00020\u000e\u0012\u0008\u0008\u0001\u0010\u0010\u001a\u00020\n\u00a2\u0006\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;",
        "Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;",
        "Landroid/content/Context;",
        "appContext",
        "Landroidx/work/WorkerParameters;",
        "params",
        "Lg56;",
        "logger",
        "Lnq6;",
        "operations",
        "Lkotlin/coroutines/CoroutineContext;",
        "ioDispatcher",
        "Le40;",
        "apiRepo",
        "Ljn6;",
        "documentsDbAdapter",
        "dbDispatcher",
        "<init>",
        "(Landroid/content/Context;Landroidx/work/WorkerParameters;Lg56;Lnq6;Lkotlin/coroutines/CoroutineContext;Le40;Ljn6;Lkotlin/coroutines/CoroutineContext;)V",
        "o85",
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
.field public final j:Lg56;

.field public final k:Lkotlin/coroutines/CoroutineContext;

.field public final l:Le40;

.field public final m:Ljn6;

.field public final n:Lkotlin/coroutines/CoroutineContext;

.field public final o:Ljava/lang/String;

.field public final p:Lco6;

.field public final q:I

.field public final r:Z

.field public s:Lix1;

.field public t:Lap6;

.field public u:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;Lg56;Lnq6;Lkotlin/coroutines/CoroutineContext;Le40;Ljn6;Lkotlin/coroutines/CoroutineContext;)V
    .registers 9
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/assisted/Assisted;
        .end annotation
    .end param
    .param p2    # Landroidx/work/WorkerParameters;
        .annotation runtime Ldagger/assisted/Assisted;
        .end annotation
    .end param
    .annotation runtime Ldagger/assisted/AssistedInject;
    .end annotation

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
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    invoke-direct {p0, p1, p2, p4}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;Lnq6;)V

    .line 28
    .line 29
    iput-object p3, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->j:Lg56;

    .line 30
    .line 31
    iput-object p5, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->k:Lkotlin/coroutines/CoroutineContext;

    .line 32
    .line 33
    iput-object p6, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->l:Le40;

    .line 34
    .line 35
    iput-object p7, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->m:Ljn6;

    .line 36
    .line 37
    iput-object p8, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->n:Lkotlin/coroutines/CoroutineContext;

    .line 38
    .line 39
    const-string p1, "PdfDownloadWorker"

    .line 40
    .line 41
    iput-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->o:Ljava/lang/String;

    .line 42
    .line 43
    sget-object p1, Lco6;->d:Lco6;

    .line 44
    .line 45
    iput-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->p:Lco6;

    .line 46
    const/4 p1, 0x3

    .line 47
    .line 48
    iput p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->q:I

    .line 49
    const/4 p1, 0x1

    .line 50
    .line 51
    iput-boolean p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->r:Z

    .line 52
    return-void
.end method


# virtual methods
.method public final B(Low4;)Ljava/lang/Object;
    .registers 19

    .line 1
    .line 2
    move-object/from16 v0, p0

    .line 3
    .line 4
    move-object/from16 v1, p1

    .line 5
    .line 6
    instance-of v2, v1, Lo6d;

    .line 7
    .line 8
    if-eqz v2, :cond_17

    .line 9
    move-object v2, v1

    .line 10
    .line 11
    check-cast v2, Lo6d;

    .line 12
    .line 13
    iget v3, v2, Lo6d;->t:I

    .line 14
    .line 15
    const/high16 v4, -0x80000000

    .line 16
    .line 17
    and-int v5, v3, v4

    .line 18
    .line 19
    if-eqz v5, :cond_17

    .line 20
    sub-int/2addr v3, v4

    .line 21
    .line 22
    iput v3, v2, Lo6d;->t:I

    .line 23
    goto :goto_1c

    .line 24
    .line 25
    :cond_17
    new-instance v2, Lo6d;

    .line 26
    .line 27
    .line 28
    invoke-direct {v2, v0, v1}, Lo6d;-><init>(Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Low4;)V

    .line 29
    .line 30
    :goto_1c
    iget-object v1, v2, Lo6d;->r:Ljava/lang/Object;

    .line 31
    .line 32
    sget-object v3, Lh05;->a:Lh05;

    .line 33
    .line 34
    iget v4, v2, Lo6d;->t:I

    .line 35
    .line 36
    iget-object v5, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->n:Lkotlin/coroutines/CoroutineContext;

    .line 37
    .line 38
    iget-object v6, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->l:Le40;

    .line 39
    .line 40
    const-string v7, "fileInfo"

    .line 41
    const/4 v8, 0x4

    .line 42
    const/4 v9, 0x3

    .line 43
    const/4 v10, 0x2

    .line 44
    .line 45
    iget-object v11, v0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 46
    .line 47
    iget-object v12, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->o:Ljava/lang/String;

    .line 48
    .line 49
    iget-object v13, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->j:Lg56;

    .line 50
    const/4 v14, 0x1

    .line 51
    const/4 v15, 0x0

    .line 52
    .line 53
    if-eqz v4, :cond_66

    .line 54
    .line 55
    if-eq v4, v14, :cond_60

    .line 56
    .line 57
    if-eq v4, v10, :cond_5a

    .line 58
    .line 59
    if-eq v4, v9, :cond_4c

    .line 60
    .line 61
    if-ne v4, v8, :cond_46

    .line 62
    .line 63
    iget-object v0, v2, Lo6d;->p:Ls7e;

    .line 64
    .line 65
    iget-object v2, v2, Lo6d;->o:Ljava/io/File;

    .line 66
    .line 67
    .line 68
    invoke-static {v1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 69
    .line 70
    goto/16 :goto_158

    .line 71
    .line 72
    :cond_46
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 73
    .line 74
    .line 75
    invoke-static {v0}, Lzr;->j(Ljava/lang/String;)V

    .line 76
    return-object v15

    .line 77
    .line 78
    :cond_4c
    iget-object v4, v2, Lo6d;->q:Lap6;

    .line 79
    .line 80
    iget-object v6, v2, Lo6d;->p:Ls7e;

    .line 81
    .line 82
    iget-object v9, v2, Lo6d;->o:Ljava/io/File;

    .line 83
    .line 84
    .line 85
    invoke-static {v1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 86
    move-object v1, v6

    .line 87
    move-object v6, v4

    .line 88
    move-object v4, v9

    .line 89
    .line 90
    goto/16 :goto_139

    .line 91
    .line 92
    :cond_5a
    iget-object v4, v2, Lo6d;->o:Ljava/io/File;

    .line 93
    .line 94
    .line 95
    invoke-static {v1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 96
    goto :goto_b5

    .line 97
    .line 98
    :cond_60
    iget-object v4, v2, Lo6d;->o:Ljava/io/File;

    .line 99
    .line 100
    .line 101
    invoke-static {v1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 102
    goto :goto_93

    .line 103
    .line 104
    .line 105
    :cond_66
    invoke-static {v1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 106
    .line 107
    iget-object v1, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 108
    .line 109
    if-eqz v1, :cond_1d6

    .line 110
    .line 111
    iget-object v1, v1, Lix1;->a:Ljava/io/File;

    .line 112
    .line 113
    iget v4, v11, Lto6;->a:I

    .line 114
    .line 115
    const-string v8, "start downloading document with docId "

    .line 116
    .line 117
    .line 118
    invoke-static {v4, v8}, Lsrf;->m(ILjava/lang/String;)Ljava/lang/String;

    .line 119
    move-result-object v4

    .line 120
    move-object v8, v13

    .line 121
    .line 122
    check-cast v8, Lndf;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v8, v12, v4}, Lndf;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    .line 127
    iget v4, v11, Lto6;->a:I

    .line 128
    .line 129
    iput-object v1, v2, Lo6d;->o:Ljava/io/File;

    .line 130
    .line 131
    iput v14, v2, Lo6d;->t:I

    .line 132
    move-object v8, v6

    .line 133
    .line 134
    check-cast v8, Lyxd;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v8, v4, v2}, Lyxd;->I(ILow4;)Ljava/lang/Object;

    .line 138
    move-result-object v4

    .line 139
    .line 140
    if-ne v4, v3, :cond_8e

    .line 141
    .line 142
    goto/16 :goto_155

    .line 143
    .line 144
    :cond_8e
    move-object/from16 v16, v4

    .line 145
    move-object v4, v1

    .line 146
    .line 147
    move-object/from16 v1, v16

    .line 148
    .line 149
    :goto_93
    check-cast v1, Lwf6;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1}, Lwf6;->getToken()Ljava/lang/String;

    .line 153
    move-result-object v8

    .line 154
    .line 155
    if-eqz v8, :cond_1c5

    .line 156
    .line 157
    .line 158
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 159
    move-result v8

    .line 160
    .line 161
    if-eqz v8, :cond_1c5

    .line 162
    .line 163
    iget v8, v11, Lto6;->a:I

    .line 164
    .line 165
    .line 166
    invoke-virtual {v1}, Lwf6;->getToken()Ljava/lang/String;

    .line 167
    move-result-object v1

    .line 168
    .line 169
    iput-object v4, v2, Lo6d;->o:Ljava/io/File;

    .line 170
    .line 171
    iput v10, v2, Lo6d;->t:I

    .line 172
    .line 173
    check-cast v6, Lyxd;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v6, v8, v1, v2}, Lyxd;->H(ILjava/lang/String;Low4;)Ljava/lang/Object;

    .line 177
    move-result-object v1

    .line 178
    .line 179
    if-ne v1, v3, :cond_b5

    .line 180
    .line 181
    goto/16 :goto_155

    .line 182
    .line 183
    :cond_b5
    :goto_b5
    check-cast v1, Ls7e;

    .line 184
    .line 185
    iget v6, v11, Lto6;->a:I

    .line 186
    .line 187
    const-string v8, "receiving data for document docId "

    .line 188
    .line 189
    .line 190
    invoke-static {v6, v8}, Lsrf;->m(ILjava/lang/String;)Ljava/lang/String;

    .line 191
    move-result-object v6

    .line 192
    move-object v8, v13

    .line 193
    .line 194
    check-cast v8, Lndf;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v8, v12, v6}, Lndf;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    .line 199
    new-instance v6, Lap6;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v1}, Ls7e;->getCookies()Ljava/util/Map;

    .line 203
    move-result-object v8

    .line 204
    .line 205
    const-string v10, "format"

    .line 206
    .line 207
    .line 208
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    move-result-object v8

    .line 210
    .line 211
    check-cast v8, Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    invoke-direct {v6, v8}, Lap6;-><init>(Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {v1}, Ls7e;->getCookies()Ljava/util/Map;

    .line 218
    move-result-object v8

    .line 219
    .line 220
    const-string v10, "filesize"

    .line 221
    .line 222
    .line 223
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    move-result-object v8

    .line 225
    .line 226
    check-cast v8, Ljava/lang/String;

    .line 227
    .line 228
    if-eqz v8, :cond_f1

    .line 229
    .line 230
    const/16 v10, 0xa

    .line 231
    .line 232
    .line 233
    invoke-static {v10, v8}, Lkotlin/text/StringsKt;->f0(ILjava/lang/String;)Ljava/lang/Long;

    .line 234
    move-result-object v8

    .line 235
    .line 236
    if-eqz v8, :cond_f1

    .line 237
    .line 238
    .line 239
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 240
    move-result-wide v10

    .line 241
    goto :goto_f3

    .line 242
    .line 243
    :cond_f1
    const-wide/16 v10, 0x0

    .line 244
    .line 245
    :goto_f3
    iput-wide v10, v6, Lap6;->b:J

    .line 246
    .line 247
    .line 248
    invoke-virtual {v1}, Ls7e;->getCookies()Ljava/util/Map;

    .line 249
    move-result-object v8

    .line 250
    .line 251
    const-string v10, "drm"

    .line 252
    .line 253
    .line 254
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    move-result-object v8

    .line 256
    const/4 v10, 0x0

    .line 257
    .line 258
    if-eqz v8, :cond_104

    .line 259
    move v8, v14

    .line 260
    goto :goto_105

    .line 261
    :cond_104
    move v8, v10

    .line 262
    .line 263
    :goto_105
    iput v8, v6, Lap6;->c:I

    .line 264
    .line 265
    .line 266
    invoke-virtual {v1}, Ls7e;->getCookies()Ljava/util/Map;

    .line 267
    move-result-object v8

    .line 268
    .line 269
    const-string v11, "preview"

    .line 270
    .line 271
    .line 272
    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    move-result-object v8

    .line 274
    .line 275
    if-eqz v8, :cond_114

    .line 276
    goto :goto_115

    .line 277
    :cond_114
    move v14, v10

    .line 278
    .line 279
    :goto_115
    iput-boolean v14, v6, Lap6;->a:Z

    .line 280
    .line 281
    .line 282
    invoke-virtual {v1}, Ls7e;->getCookies()Ljava/util/Map;

    .line 283
    move-result-object v8

    .line 284
    .line 285
    const-string v10, "gap"

    .line 286
    .line 287
    .line 288
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    move-result-object v8

    .line 290
    .line 291
    check-cast v8, Ljava/lang/String;

    .line 292
    .line 293
    iput-object v8, v6, Lap6;->e:Ljava/lang/Object;

    .line 294
    .line 295
    new-instance v8, Lp6d;

    .line 296
    .line 297
    .line 298
    invoke-direct {v8, v0, v6, v15}, Lp6d;-><init>(Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Lap6;Lmw4;)V

    .line 299
    .line 300
    iput-object v4, v2, Lo6d;->o:Ljava/io/File;

    .line 301
    .line 302
    iput-object v1, v2, Lo6d;->p:Ls7e;

    .line 303
    .line 304
    iput-object v6, v2, Lo6d;->q:Lap6;

    .line 305
    .line 306
    iput v9, v2, Lo6d;->t:I

    .line 307
    .line 308
    .line 309
    invoke-static {v5, v8, v2}, Lr1k;->P(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lmw4;)Ljava/lang/Object;

    .line 310
    move-result-object v8

    .line 311
    .line 312
    if-ne v8, v3, :cond_139

    .line 313
    goto :goto_155

    .line 314
    .line 315
    :cond_139
    :goto_139
    iput-object v6, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->t:Lap6;

    .line 316
    .line 317
    iget-object v8, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 318
    .line 319
    if-eqz v8, :cond_1c1

    .line 320
    .line 321
    iget-object v7, v6, Lap6;->d:Ljava/lang/Object;

    .line 322
    .line 323
    new-instance v7, Lp6d;

    .line 324
    .line 325
    .line 326
    invoke-direct {v7, v6, v0, v15}, Lp6d;-><init>(Lap6;Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Lmw4;)V

    .line 327
    .line 328
    iput-object v4, v2, Lo6d;->o:Ljava/io/File;

    .line 329
    .line 330
    iput-object v1, v2, Lo6d;->p:Ls7e;

    .line 331
    .line 332
    iput-object v15, v2, Lo6d;->q:Lap6;

    .line 333
    const/4 v0, 0x4

    .line 334
    .line 335
    iput v0, v2, Lo6d;->t:I

    .line 336
    .line 337
    .line 338
    invoke-static {v5, v7, v2}, Lr1k;->P(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lmw4;)Ljava/lang/Object;

    .line 339
    move-result-object v0

    .line 340
    .line 341
    if-ne v0, v3, :cond_156

    .line 342
    :goto_155
    return-object v3

    .line 343
    :cond_156
    move-object v0, v1

    .line 344
    move-object v2, v4

    .line 345
    .line 346
    .line 347
    :goto_158
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 348
    move-result v1

    .line 349
    .line 350
    if-nez v1, :cond_181

    .line 351
    .line 352
    const-string v1, "directory didn\'t exist -> make dirs"

    .line 353
    move-object v3, v13

    .line 354
    .line 355
    check-cast v3, Lndf;

    .line 356
    .line 357
    .line 358
    invoke-virtual {v3, v12, v1}, Lndf;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 362
    move-result v1

    .line 363
    .line 364
    if-nez v1, :cond_181

    .line 365
    .line 366
    .line 367
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 368
    move-result-object v1

    .line 369
    .line 370
    new-instance v3, Ljava/lang/StringBuilder;

    .line 371
    .line 372
    const-string v4, "failed to make directory: "

    .line 373
    .line 374
    .line 375
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 376
    .line 377
    .line 378
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    .line 380
    .line 381
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 382
    move-result-object v1

    .line 383
    .line 384
    .line 385
    invoke-static {v13, v12, v1}, Lg56;->a(Lg56;Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    .line 387
    :cond_181
    new-instance v1, Ljava/io/File;

    .line 388
    .line 389
    const-string v3, "meta"

    .line 390
    .line 391
    .line 392
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 393
    .line 394
    new-instance v2, Ljava/util/Properties;

    .line 395
    .line 396
    .line 397
    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v0}, Ls7e;->getCookies()Ljava/util/Map;

    .line 401
    move-result-object v3

    .line 402
    .line 403
    .line 404
    invoke-virtual {v2, v3}, Ljava/util/Properties;->putAll(Ljava/util/Map;)V

    .line 405
    .line 406
    .line 407
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    .line 408
    move-result v3

    .line 409
    .line 410
    if-eqz v3, :cond_1a4

    .line 411
    .line 412
    const-string v3, "delete existing meta file"

    .line 413
    .line 414
    check-cast v13, Lndf;

    .line 415
    .line 416
    .line 417
    invoke-virtual {v13, v12, v3}, Lndf;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    .line 419
    .line 420
    invoke-static {v1}, Lwdb;->H(Ljava/io/File;)V

    .line 421
    .line 422
    :cond_1a4
    new-instance v3, Ljava/io/FileOutputStream;

    .line 423
    .line 424
    .line 425
    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 426
    .line 427
    :try_start_1a9
    const-string v1, "don\'t touch"

    .line 428
    .line 429
    .line 430
    invoke-virtual {v2, v3, v1}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1ae
    .catchall {:try_start_1a9 .. :try_end_1ae} :catchall_1b9

    .line 431
    .line 432
    .line 433
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 434
    .line 435
    .line 436
    invoke-virtual {v0}, Ls7e;->getInputStream()Ljava/io/InputStream;

    .line 437
    move-result-object v0

    .line 438
    .line 439
    .line 440
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 441
    return-object v0

    .line 442
    :catchall_1b9
    move-exception v0

    .line 443
    move-object v1, v0

    .line 444
    :try_start_1bb
    throw v1
    :try_end_1bc
    .catchall {:try_start_1bb .. :try_end_1bc} :catchall_1bc

    .line 445
    :catchall_1bc
    move-exception v0

    .line 446
    .line 447
    .line 448
    invoke-static {v3, v1}, Leq9;->j(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 449
    throw v0

    .line 450
    .line 451
    .line 452
    :cond_1c1
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 453
    throw v15

    .line 454
    .line 455
    :cond_1c5
    new-instance v0, Lho6;

    .line 456
    .line 457
    .line 458
    invoke-virtual {v1}, Lwf6;->getToken()Ljava/lang/String;

    .line 459
    move-result-object v1

    .line 460
    .line 461
    const-string v2, "Invalid token for download: "

    .line 462
    .line 463
    .line 464
    invoke-static {v2, v1}, Lqj1;->h(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 465
    move-result-object v1

    .line 466
    const/4 v2, 0x5

    .line 467
    .line 468
    .line 469
    invoke-direct {v0, v2, v1}, Lho6;-><init>(ILjava/lang/String;)V

    .line 470
    throw v0

    .line 471
    .line 472
    .line 473
    :cond_1d6
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 474
    throw v15
.end method

.method public final C(Low4;)Ljava/lang/Object;
    .registers 12

    .line 1
    .line 2
    instance-of v0, p1, Lq6d;

    .line 3
    .line 4
    if-eqz v0, :cond_13

    .line 5
    move-object v0, p1

    .line 6
    .line 7
    check-cast v0, Lq6d;

    .line 8
    .line 9
    iget v1, v0, Lq6d;->r:I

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
    iput v1, v0, Lq6d;->r:I

    .line 19
    goto :goto_18

    .line 20
    .line 21
    :cond_13
    new-instance v0, Lq6d;

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, p0, p1}, Lq6d;-><init>(Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Low4;)V

    .line 25
    .line 26
    :goto_18
    iget-object p1, v0, Lq6d;->p:Ljava/lang/Object;

    .line 27
    .line 28
    sget-object v1, Lh05;->a:Lh05;

    .line 29
    .line 30
    iget v2, v0, Lq6d;->r:I

    .line 31
    const/4 v3, 0x4

    .line 32
    const/4 v4, 0x3

    .line 33
    const/4 v5, 0x2

    .line 34
    const/4 v6, 0x1

    .line 35
    const/4 v7, 0x0

    .line 36
    .line 37
    if-eqz v2, :cond_4d

    .line 38
    .line 39
    if-eq v2, v6, :cond_49

    .line 40
    .line 41
    if-eq v2, v5, :cond_40

    .line 42
    .line 43
    if-eq v2, v4, :cond_3c

    .line 44
    .line 45
    if-ne v2, v3, :cond_36

    .line 46
    .line 47
    iget-object p0, v0, Lq6d;->o:Ljava/io/Closeable;

    .line 48
    .line 49
    check-cast p0, Lscf;

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 53
    .line 54
    goto/16 :goto_b2

    .line 55
    .line 56
    :cond_36
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 57
    .line 58
    .line 59
    invoke-static {p0}, Lzr;->j(Ljava/lang/String;)V

    .line 60
    return-object v7

    .line 61
    .line 62
    .line 63
    :cond_3c
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 64
    goto :goto_8a

    .line 65
    .line 66
    :cond_40
    iget-object v2, v0, Lq6d;->o:Ljava/io/Closeable;

    .line 67
    .line 68
    .line 69
    :try_start_42
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 70
    goto :goto_76

    .line 71
    :catchall_46
    move-exception p0

    .line 72
    .line 73
    goto/16 :goto_b5

    .line 74
    .line 75
    .line 76
    :cond_49
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 77
    goto :goto_65

    .line 78
    .line 79
    .line 80
    :cond_4d
    invoke-static {p1}, Lp6b;->w(Ljava/lang/Object;)V

    .line 81
    .line 82
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 83
    .line 84
    if-eqz p1, :cond_de

    .line 85
    .line 86
    iget-object p1, p1, Lix1;->a:Ljava/io/File;

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 90
    move-result v2

    .line 91
    .line 92
    if-eqz v2, :cond_bb

    .line 93
    .line 94
    iput v6, v0, Lq6d;->r:I

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, v0}, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->B(Low4;)Ljava/lang/Object;

    .line 98
    move-result-object p1

    .line 99
    .line 100
    if-ne p1, v1, :cond_65

    .line 101
    goto :goto_b1

    .line 102
    :cond_65
    :goto_65
    move-object v2, p1

    .line 103
    .line 104
    check-cast v2, Ljava/io/Closeable;

    .line 105
    :try_start_68
    move-object p1, v2

    .line 106
    .line 107
    check-cast p1, Ljava/io/InputStream;

    .line 108
    .line 109
    iput-object v2, v0, Lq6d;->o:Ljava/io/Closeable;

    .line 110
    .line 111
    iput v5, v0, Lq6d;->r:I

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0, p1, v0}, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->D(Ljava/io/InputStream;Low4;)Ljava/lang/Object;

    .line 115
    move-result-object p1
    :try_end_73
    .catchall {:try_start_68 .. :try_end_73} :catchall_46

    .line 116
    .line 117
    if-ne p1, v1, :cond_76

    .line 118
    goto :goto_b1

    .line 119
    .line 120
    .line 121
    :cond_76
    :goto_76
    invoke-static {v2, v7}, Leq9;->j(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 122
    .line 123
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 124
    .line 125
    iget p1, p1, Lto6;->a:I

    .line 126
    .line 127
    iput-object v7, v0, Lq6d;->o:Ljava/io/Closeable;

    .line 128
    .line 129
    iput v4, v0, Lq6d;->r:I

    .line 130
    .line 131
    iget-object v2, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 132
    .line 133
    .line 134
    invoke-interface {v2, p1, v0}, Lnq6;->d(ILow4;)Ljava/lang/Object;

    .line 135
    move-result-object p1

    .line 136
    .line 137
    if-ne p1, v1, :cond_8a

    .line 138
    goto :goto_b1

    .line 139
    .line 140
    :cond_8a
    :goto_8a
    check-cast p1, Lscf;

    .line 141
    .line 142
    iget-object v2, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->t:Lap6;

    .line 143
    .line 144
    if-eqz v2, :cond_9e

    .line 145
    .line 146
    if-eqz p1, :cond_9b

    .line 147
    .line 148
    iget-wide v4, p1, Lscf;->d:J

    .line 149
    .line 150
    const-wide/16 v8, 0x0

    .line 151
    .line 152
    cmp-long p1, v4, v8

    .line 153
    .line 154
    if-nez p1, :cond_9b

    .line 155
    goto :goto_9e

    .line 156
    .line 157
    :cond_9b
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 158
    return-object p0

    .line 159
    .line 160
    :cond_9e
    :goto_9e
    iput-object v7, v0, Lq6d;->o:Ljava/io/Closeable;

    .line 161
    .line 162
    iput v3, v0, Lq6d;->r:I

    .line 163
    .line 164
    new-instance p1, Ll40;

    .line 165
    .line 166
    const/16 v2, 0x18

    .line 167
    .line 168
    .line 169
    invoke-direct {p1, p0, v7, v2}, Ll40;-><init>(Ljava/lang/Object;Lmw4;I)V

    .line 170
    .line 171
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->n:Lkotlin/coroutines/CoroutineContext;

    .line 172
    .line 173
    .line 174
    invoke-static {p0, p1, v0}, Lr1k;->P(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lmw4;)Ljava/lang/Object;

    .line 175
    move-result-object p0

    .line 176
    .line 177
    if-ne p0, v1, :cond_b2

    .line 178
    :goto_b1
    return-object v1

    .line 179
    .line 180
    :cond_b2
    :goto_b2
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 181
    return-object p0

    .line 182
    :goto_b5
    :try_start_b5
    throw p0
    :try_end_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_b6

    .line 183
    :catchall_b6
    move-exception p1

    .line 184
    .line 185
    .line 186
    invoke-static {v2, p0}, Leq9;->j(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 187
    throw p1

    .line 188
    .line 189
    .line 190
    :cond_bb
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 191
    move-result-object p1

    .line 192
    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    .line 194
    .line 195
    const-string v1, "failed to make directory: "

    .line 196
    .line 197
    .line 198
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 205
    move-result-object p1

    .line 206
    .line 207
    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->j:Lg56;

    .line 208
    .line 209
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->o:Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    invoke-static {v0, p0, p1}, Lg56;->a(Lg56;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .line 214
    new-instance p0, Lho6;

    .line 215
    .line 216
    const/16 p1, 0x2717

    .line 217
    .line 218
    const-string v0, "failed to make directory"

    .line 219
    .line 220
    .line 221
    invoke-direct {p0, p1, v0}, Lho6;-><init>(ILjava/lang/String;)V

    .line 222
    throw p0

    .line 223
    .line 224
    :cond_de
    const-string p0, "fileInfo"

    .line 225
    .line 226
    .line 227
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 228
    throw v7
.end method

.method public final D(Ljava/io/InputStream;Low4;)Ljava/lang/Object;
    .registers 25

    .line 1
    .line 2
    move-object/from16 v0, p0

    .line 3
    .line 4
    move-object/from16 v1, p2

    .line 5
    .line 6
    instance-of v2, v1, Lr6d;

    .line 7
    .line 8
    if-eqz v2, :cond_17

    .line 9
    move-object v2, v1

    .line 10
    .line 11
    check-cast v2, Lr6d;

    .line 12
    .line 13
    iget v3, v2, Lr6d;->B:I

    .line 14
    .line 15
    const/high16 v4, -0x80000000

    .line 16
    .line 17
    and-int v5, v3, v4

    .line 18
    .line 19
    if-eqz v5, :cond_17

    .line 20
    sub-int/2addr v3, v4

    .line 21
    .line 22
    iput v3, v2, Lr6d;->B:I

    .line 23
    goto :goto_1c

    .line 24
    .line 25
    :cond_17
    new-instance v2, Lr6d;

    .line 26
    .line 27
    .line 28
    invoke-direct {v2, v0, v1}, Lr6d;-><init>(Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Low4;)V

    .line 29
    .line 30
    :goto_1c
    iget-object v1, v2, Lr6d;->z:Ljava/lang/Object;

    .line 31
    .line 32
    sget-object v3, Lh05;->a:Lh05;

    .line 33
    .line 34
    iget v4, v2, Lr6d;->B:I

    .line 35
    .line 36
    iget-object v5, v0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 37
    const/4 v6, 0x2

    .line 38
    const/4 v7, 0x1

    .line 39
    .line 40
    if-eqz v4, :cond_97

    .line 41
    .line 42
    if-eq v4, v7, :cond_5d

    .line 43
    .line 44
    if-ne v4, v6, :cond_55

    .line 45
    .line 46
    iget-wide v10, v2, Lr6d;->x:J

    .line 47
    .line 48
    iget v4, v2, Lr6d;->w:I

    .line 49
    .line 50
    iget v12, v2, Lr6d;->v:I

    .line 51
    .line 52
    iget v13, v2, Lr6d;->u:I

    .line 53
    .line 54
    iget v14, v2, Lr6d;->t:I

    .line 55
    .line 56
    iget-object v15, v2, Lr6d;->s:[B

    .line 57
    .line 58
    const/16 p2, 0x0

    .line 59
    .line 60
    iget-object v9, v2, Lr6d;->r:[B

    .line 61
    .line 62
    iget-object v6, v2, Lr6d;->q:Ljava/io/Closeable;

    .line 63
    .line 64
    move/from16 v16, v7

    .line 65
    .line 66
    iget-object v7, v2, Lr6d;->p:Lr05;

    .line 67
    .line 68
    iget-object v8, v2, Lr6d;->o:Ljava/io/InputStream;

    .line 69
    .line 70
    .line 71
    :try_start_44
    invoke-static {v1}, Lp6b;->w(Ljava/lang/Object;)V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_51

    .line 72
    .line 73
    move-object/from16 v17, v5

    .line 74
    move-object v1, v15

    .line 75
    const/4 v5, 0x2

    .line 76
    move-object v15, v0

    .line 77
    move-object v0, v8

    .line 78
    move v8, v4

    .line 79
    move-object v4, v3

    .line 80
    .line 81
    goto/16 :goto_195

    .line 82
    :catchall_51
    move-exception v0

    .line 83
    move-object v1, v0

    .line 84
    .line 85
    goto/16 :goto_1e9

    .line 86
    .line 87
    :cond_55
    const/16 p2, 0x0

    .line 88
    .line 89
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 90
    .line 91
    .line 92
    invoke-static {v0}, Lzr;->j(Ljava/lang/String;)V

    .line 93
    return-object p2

    .line 94
    .line 95
    :cond_5d
    move/from16 v16, v7

    .line 96
    .line 97
    const/16 p2, 0x0

    .line 98
    .line 99
    iget v4, v2, Lr6d;->y:F

    .line 100
    .line 101
    iget-wide v6, v2, Lr6d;->x:J

    .line 102
    .line 103
    iget v8, v2, Lr6d;->w:I

    .line 104
    .line 105
    iget v9, v2, Lr6d;->v:I

    .line 106
    .line 107
    iget v10, v2, Lr6d;->u:I

    .line 108
    .line 109
    iget v11, v2, Lr6d;->t:I

    .line 110
    .line 111
    iget-object v12, v2, Lr6d;->s:[B

    .line 112
    .line 113
    iget-object v13, v2, Lr6d;->r:[B

    .line 114
    .line 115
    iget-object v14, v2, Lr6d;->q:Ljava/io/Closeable;

    .line 116
    .line 117
    iget-object v15, v2, Lr6d;->p:Lr05;

    .line 118
    .line 119
    move-object/from16 v17, v1

    .line 120
    .line 121
    iget-object v1, v2, Lr6d;->o:Ljava/io/InputStream;

    .line 122
    .line 123
    .line 124
    :try_start_79
    invoke-static/range {v17 .. v17}, Lp6b;->w(Ljava/lang/Object;)V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_92

    .line 125
    .line 126
    move-object/from16 p1, v17

    .line 127
    .line 128
    move-object/from16 v20, v15

    .line 129
    move-object v15, v0

    .line 130
    move-object v0, v1

    .line 131
    move-object v1, v12

    .line 132
    move v12, v9

    .line 133
    move-object v9, v13

    .line 134
    move v13, v10

    .line 135
    .line 136
    move-object/from16 v21, v14

    .line 137
    move v14, v11

    .line 138
    move-wide v10, v6

    .line 139
    .line 140
    move-object/from16 v6, v21

    .line 141
    .line 142
    move-object/from16 v7, v20

    .line 143
    .line 144
    :goto_8e
    move-object/from16 v17, v5

    .line 145
    .line 146
    goto/16 :goto_160

    .line 147
    :catchall_92
    move-exception v0

    .line 148
    move-object v1, v0

    .line 149
    move-object v6, v14

    .line 150
    .line 151
    goto/16 :goto_1e9

    .line 152
    .line 153
    :cond_97
    move-object/from16 v17, v1

    .line 154
    .line 155
    move/from16 v16, v7

    .line 156
    .line 157
    const/16 p2, 0x0

    .line 158
    .line 159
    .line 160
    invoke-static/range {v17 .. v17}, Lp6b;->w(Ljava/lang/Object;)V

    .line 161
    .line 162
    iget-object v1, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 163
    .line 164
    if-eqz v1, :cond_1f4

    .line 165
    .line 166
    iget-object v1, v1, Lix1;->a:Ljava/io/File;

    .line 167
    .line 168
    new-instance v4, Ljava/io/File;

    .line 169
    .line 170
    const-string v6, "content"

    .line 171
    .line 172
    .line 173
    invoke-direct {v4, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 174
    .line 175
    iget-object v1, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->t:Lap6;

    .line 176
    .line 177
    const-string v6, "meta"

    .line 178
    .line 179
    if-eqz v1, :cond_1ef

    .line 180
    .line 181
    iget v1, v1, Lap6;->c:I

    .line 182
    .line 183
    if-lez v1, :cond_c2

    .line 184
    .line 185
    new-instance v7, Lr05;

    .line 186
    .line 187
    new-instance v8, Ljava/io/FileOutputStream;

    .line 188
    .line 189
    .line 190
    invoke-direct {v8, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 191
    .line 192
    .line 193
    invoke-direct {v7, v8}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 194
    goto :goto_d1

    .line 195
    .line 196
    :cond_c2
    new-instance v7, Lr05;

    .line 197
    .line 198
    new-instance v8, Ljava/io/BufferedOutputStream;

    .line 199
    .line 200
    new-instance v9, Ljava/io/FileOutputStream;

    .line 201
    .line 202
    .line 203
    invoke-direct {v9, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 204
    .line 205
    .line 206
    invoke-direct {v8, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 207
    .line 208
    .line 209
    invoke-direct {v7, v8}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 210
    .line 211
    :goto_d1
    const/16 v4, 0x1000

    .line 212
    .line 213
    :try_start_d3
    new-array v8, v4, [B

    .line 214
    const/4 v9, 0x0

    .line 215
    .line 216
    iput v9, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->u:I

    .line 217
    .line 218
    if-lez v1, :cond_ea

    .line 219
    .line 220
    iget v9, v5, Lto6;->a:I

    .line 221
    .line 222
    .line 223
    invoke-static {v9}, Lkak;->p(I)Ljavax/crypto/SecretKey;

    .line 224
    move-result-object v9

    .line 225
    .line 226
    .line 227
    invoke-interface {v9}, Ljava/security/Key;->getEncoded()[B

    .line 228
    move-result-object v9

    .line 229
    goto :goto_ec

    .line 230
    :catchall_e5
    move-exception v0

    .line 231
    move-object v1, v0

    .line 232
    move-object v6, v7

    .line 233
    .line 234
    goto/16 :goto_1e9

    .line 235
    .line 236
    :cond_ea
    move-object/from16 v9, p2

    .line 237
    .line 238
    :goto_ec
    iget-object v10, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->t:Lap6;

    .line 239
    .line 240
    if-eqz v10, :cond_1e3

    .line 241
    .line 242
    iget-wide v10, v10, Lap6;->b:J

    .line 243
    .line 244
    move-object/from16 v6, p1

    .line 245
    const/4 v12, 0x0

    .line 246
    .line 247
    .line 248
    invoke-static {v6, v8, v12, v4}, Lw99;->e(Ljava/io/InputStream;[BII)I

    .line 249
    move-result v4

    .line 250
    move-wide v13, v10

    .line 251
    const/4 v10, 0x0

    .line 252
    const/4 v12, 0x0

    .line 253
    move-object v11, v9

    .line 254
    move-object v9, v8

    .line 255
    move-object v8, v7

    .line 256
    .line 257
    :goto_ff
    if-lez v4, :cond_1db

    .line 258
    .line 259
    iget v15, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->u:I

    .line 260
    add-int/2addr v15, v4

    .line 261
    .line 262
    iput v15, v0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->u:I

    .line 263
    .line 264
    add-int/lit8 v10, v10, 0x1

    .line 265
    .line 266
    move-object/from16 v17, v3

    .line 267
    .line 268
    rem-int/lit8 v3, v10, 0xa

    .line 269
    const/4 v0, 0x5

    .line 270
    .line 271
    if-ne v3, v0, :cond_1a5

    .line 272
    .line 273
    iget-boolean v0, v5, Lto6;->b:Z

    .line 274
    .line 275
    if-eqz v0, :cond_1a5

    .line 276
    .line 277
    const-wide/16 v18, 0x0

    .line 278
    .line 279
    cmp-long v0, v13, v18

    .line 280
    .line 281
    if-lez v0, :cond_1a5

    .line 282
    int-to-float v0, v15

    .line 283
    long-to-float v3, v13

    .line 284
    div-float/2addr v0, v3

    .line 285
    .line 286
    const/high16 v3, 0x42c80000    # 100.0f

    .line 287
    mul-float/2addr v0, v3

    .line 288
    .line 289
    iget v3, v5, Lto6;->a:I

    .line 290
    .line 291
    iput-object v6, v2, Lr6d;->o:Ljava/io/InputStream;

    .line 292
    .line 293
    iput-object v8, v2, Lr6d;->p:Lr05;

    .line 294
    .line 295
    iput-object v7, v2, Lr6d;->q:Ljava/io/Closeable;

    .line 296
    .line 297
    iput-object v9, v2, Lr6d;->r:[B

    .line 298
    .line 299
    iput-object v11, v2, Lr6d;->s:[B

    .line 300
    .line 301
    iput v1, v2, Lr6d;->t:I

    .line 302
    .line 303
    iput v12, v2, Lr6d;->u:I

    .line 304
    .line 305
    iput v10, v2, Lr6d;->v:I

    .line 306
    .line 307
    iput v4, v2, Lr6d;->w:I

    .line 308
    .line 309
    iput-wide v13, v2, Lr6d;->x:J

    .line 310
    .line 311
    iput v0, v2, Lr6d;->y:F

    .line 312
    .line 313
    move/from16 v15, v16

    .line 314
    .line 315
    iput v15, v2, Lr6d;->B:I

    .line 316
    .line 317
    move-object/from16 v15, p0

    .line 318
    .line 319
    move/from16 p1, v0

    .line 320
    .line 321
    iget-object v0, v15, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->g:Lnq6;

    .line 322
    .line 323
    .line 324
    invoke-interface {v0, v3, v2}, Lnq6;->d(ILow4;)Ljava/lang/Object;

    .line 325
    move-result-object v0
    :try_end_145
    .catchall {:try_start_d3 .. :try_end_145} :catchall_e5

    .line 326
    .line 327
    move-object/from16 v3, v17

    .line 328
    .line 329
    if-ne v0, v3, :cond_14b

    .line 330
    move-object v4, v3

    .line 331
    goto :goto_194

    .line 332
    .line 333
    :cond_14b
    move/from16 v17, v4

    .line 334
    .line 335
    move/from16 v4, p1

    .line 336
    .line 337
    move-object/from16 p1, v0

    .line 338
    move-object v0, v6

    .line 339
    move-object v6, v7

    .line 340
    move-object v7, v8

    .line 341
    .line 342
    move/from16 v8, v17

    .line 343
    .line 344
    move-wide/from16 v20, v13

    .line 345
    move v14, v1

    .line 346
    move-object v1, v11

    .line 347
    move v13, v12

    .line 348
    move v12, v10

    .line 349
    .line 350
    move-wide/from16 v10, v20

    .line 351
    .line 352
    goto/16 :goto_8e

    .line 353
    .line 354
    :goto_160
    :try_start_160
    move-object/from16 v5, p1

    .line 355
    .line 356
    check-cast v5, Lscf;

    .line 357
    .line 358
    if-eqz v5, :cond_1a3

    .line 359
    .line 360
    move-object/from16 v18, v3

    .line 361
    float-to-int v3, v4

    .line 362
    .line 363
    move/from16 v19, v3

    .line 364
    .line 365
    const-string v3, "title"

    .line 366
    .line 367
    .line 368
    invoke-virtual {v5, v3}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 369
    move-result-object v3

    .line 370
    .line 371
    iput-object v0, v2, Lr6d;->o:Ljava/io/InputStream;

    .line 372
    .line 373
    iput-object v7, v2, Lr6d;->p:Lr05;

    .line 374
    .line 375
    iput-object v6, v2, Lr6d;->q:Ljava/io/Closeable;

    .line 376
    .line 377
    iput-object v9, v2, Lr6d;->r:[B

    .line 378
    .line 379
    iput-object v1, v2, Lr6d;->s:[B

    .line 380
    .line 381
    iput v14, v2, Lr6d;->t:I

    .line 382
    .line 383
    iput v13, v2, Lr6d;->u:I

    .line 384
    .line 385
    iput v12, v2, Lr6d;->v:I

    .line 386
    .line 387
    iput v8, v2, Lr6d;->w:I

    .line 388
    .line 389
    iput-wide v10, v2, Lr6d;->x:J

    .line 390
    .line 391
    iput v4, v2, Lr6d;->y:F

    .line 392
    const/4 v5, 0x2

    .line 393
    .line 394
    iput v5, v2, Lr6d;->B:I

    .line 395
    .line 396
    move/from16 v4, v19

    .line 397
    .line 398
    .line 399
    invoke-virtual {v15, v4, v3, v2}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->z(ILjava/lang/String;Low4;)Ljava/lang/Object;

    .line 400
    move-result-object v3
    :try_end_190
    .catchall {:try_start_160 .. :try_end_190} :catchall_51

    .line 401
    .line 402
    move-object/from16 v4, v18

    .line 403
    .line 404
    if-ne v3, v4, :cond_195

    .line 405
    :goto_194
    return-object v4

    .line 406
    :cond_195
    :goto_195
    move-object v3, v4

    .line 407
    :goto_196
    move v4, v8

    .line 408
    move-object v8, v7

    .line 409
    move-object v7, v6

    .line 410
    move-object v6, v0

    .line 411
    .line 412
    move-wide/from16 v20, v10

    .line 413
    move-object v11, v1

    .line 414
    move v10, v12

    .line 415
    move v12, v13

    .line 416
    move v1, v14

    .line 417
    .line 418
    move-wide/from16 v13, v20

    .line 419
    goto :goto_1ac

    .line 420
    :cond_1a3
    const/4 v5, 0x2

    .line 421
    goto :goto_196

    .line 422
    .line 423
    :cond_1a5
    move-object/from16 v15, p0

    .line 424
    .line 425
    move-object/from16 v3, v17

    .line 426
    .line 427
    move-object/from16 v17, v5

    .line 428
    const/4 v5, 0x2

    .line 429
    .line 430
    :goto_1ac
    if-eqz v11, :cond_1c9

    .line 431
    .line 432
    :try_start_1ae
    iget v0, v15, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->u:I

    .line 433
    sub-int/2addr v0, v4

    .line 434
    const/4 v5, 0x0

    .line 435
    .line 436
    :goto_1b2
    if-ge v5, v4, :cond_1c9

    .line 437
    .line 438
    aget-byte v18, v9, v5

    .line 439
    .line 440
    add-int v19, v0, v5

    .line 441
    .line 442
    move/from16 p1, v0

    .line 443
    array-length v0, v11

    .line 444
    .line 445
    rem-int v19, v19, v0

    .line 446
    .line 447
    aget-byte v0, v11, v19

    .line 448
    .line 449
    xor-int v0, v18, v0

    .line 450
    int-to-byte v0, v0

    .line 451
    .line 452
    aput-byte v0, v9, v5

    .line 453
    .line 454
    add-int/lit8 v5, v5, 0x1

    .line 455
    .line 456
    move/from16 v0, p1

    .line 457
    goto :goto_1b2

    .line 458
    :cond_1c9
    const/4 v0, 0x0

    .line 459
    .line 460
    .line 461
    invoke-virtual {v8, v9, v0, v4}, Lr05;->write([BII)V

    .line 462
    .line 463
    sget-object v4, Lw99;->a:[B

    .line 464
    array-length v4, v9

    .line 465
    .line 466
    .line 467
    invoke-static {v6, v9, v0, v4}, Lw99;->e(Ljava/io/InputStream;[BII)I

    .line 468
    move-result v4
    :try_end_1d4
    .catchall {:try_start_1ae .. :try_end_1d4} :catchall_e5

    .line 469
    move-object v0, v15

    .line 470
    .line 471
    move-object/from16 v5, v17

    .line 472
    .line 473
    const/16 v16, 0x1

    .line 474
    .line 475
    goto/16 :goto_ff

    .line 476
    .line 477
    :cond_1db
    move-object/from16 v0, p2

    .line 478
    .line 479
    .line 480
    invoke-static {v7, v0}, Leq9;->j(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 481
    .line 482
    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 483
    return-object v0

    .line 484
    .line 485
    :cond_1e3
    move-object/from16 v0, p2

    .line 486
    .line 487
    .line 488
    :try_start_1e5
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 489
    throw v0
    :try_end_1e9
    .catchall {:try_start_1e5 .. :try_end_1e9} :catchall_e5

    .line 490
    :goto_1e9
    :try_start_1e9
    throw v1
    :try_end_1ea
    .catchall {:try_start_1e9 .. :try_end_1ea} :catchall_1ea

    .line 491
    :catchall_1ea
    move-exception v0

    .line 492
    .line 493
    .line 494
    invoke-static {v6, v1}, Leq9;->j(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 495
    throw v0

    .line 496
    .line 497
    .line 498
    :cond_1ef
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 499
    const/4 v0, 0x0

    .line 500
    throw v0

    .line 501
    .line 502
    :cond_1f4
    move-object/from16 v0, p2

    .line 503
    .line 504
    const-string v1, "fileInfo"

    .line 505
    .line 506
    .line 507
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 508
    throw v0
.end method

.method public final l()Lg56;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->j:Lg56;

    .line 3
    return-object p0
.end method

.method public final m()Ljava/lang/String;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->o:Ljava/lang/String;

    .line 3
    return-object p0
.end method

.method public final p()Lco6;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->p:Lco6;

    .line 3
    return-object p0
.end method

.method public final q()I
    .registers 8

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->t:Lap6;

    .line 3
    .line 4
    if-eqz v0, :cond_26

    .line 5
    const/4 v1, 0x0

    .line 6
    .line 7
    const-string v2, "meta"

    .line 8
    .line 9
    if-eqz v0, :cond_22

    .line 10
    .line 11
    iget-wide v3, v0, Lap6;->b:J

    .line 12
    .line 13
    const-wide/16 v5, 0x0

    .line 14
    .line 15
    cmp-long v5, v3, v5

    .line 16
    .line 17
    if-gtz v5, :cond_12

    .line 18
    goto :goto_26

    .line 19
    .line 20
    :cond_12
    iget p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->u:I

    .line 21
    int-to-float p0, p0

    .line 22
    .line 23
    if-eqz v0, :cond_1e

    .line 24
    long-to-float v0, v3

    .line 25
    div-float/2addr p0, v0

    .line 26
    .line 27
    const/high16 v0, 0x42c80000    # 100.0f

    .line 28
    mul-float/2addr p0, v0

    .line 29
    float-to-int p0, p0

    .line 30
    return p0

    .line 31
    .line 32
    .line 33
    :cond_1e
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 34
    throw v1

    .line 35
    .line 36
    .line 37
    :cond_22
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 38
    throw v1

    .line 39
    :cond_26
    :goto_26
    const/4 p0, 0x0

    .line 40
    return p0
.end method

.method public final s()Lkotlin/coroutines/CoroutineContext;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->k:Lkotlin/coroutines/CoroutineContext;

    .line 3
    return-object p0
.end method

.method public final t()I
    .registers 1

    .line 1
    .line 2
    iget p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->q:I

    .line 3
    return p0
.end method

.method public final v()Z
    .registers 1

    .line 1
    .line 2
    iget-boolean p0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->r:Z

    .line 3
    return p0
.end method

.method public final w(ZLmw4;)Ljava/lang/Object;
    .registers 5

    .line 1
    .line 2
    if-nez p1, :cond_2f

    .line 3
    .line 4
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 5
    .line 6
    if-eqz p1, :cond_2f

    .line 7
    .line 8
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 9
    .line 10
    iget p2, p1, Lto6;->a:I

    .line 11
    .line 12
    const-string v0, "Cleaning up partial download for docId="

    .line 13
    .line 14
    .line 15
    invoke-static {p2, v0}, Lsrf;->m(ILjava/lang/String;)Ljava/lang/String;

    .line 16
    move-result-object p2

    .line 17
    .line 18
    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->j:Lg56;

    .line 19
    .line 20
    check-cast v0, Lndf;

    .line 21
    .line 22
    iget-object v1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->o:Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1, p2}, Lndf;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    iget p1, p1, Lto6;->a:I

    .line 28
    .line 29
    iget-object p2, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 30
    .line 31
    if-eqz p2, :cond_28

    .line 32
    .line 33
    iget-object p2, p2, Lix1;->a:Ljava/io/File;

    .line 34
    const/4 v0, 0x0

    .line 35
    .line 36
    iget-object p0, p0, Lgza;->a:Landroid/content/Context;

    .line 37
    .line 38
    .line 39
    invoke-static {p0, p1, p2, v0}, Lwdb;->g(Landroid/content/Context;ILjava/io/File;Z)V

    .line 40
    goto :goto_2f

    .line 41
    .line 42
    :cond_28
    const-string p0, "fileInfo"

    .line 43
    .line 44
    .line 45
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 46
    const/4 p0, 0x0

    .line 47
    throw p0

    .line 48
    .line 49
    :cond_2f
    :goto_2f
    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;

    .line 50
    return-object p0
.end method

.method public final y(Lscf;Low4;)Ljava/lang/Object;
    .registers 12

    .line 1
    .line 2
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0556()V

    instance-of v0, p2, Ls6d;

    .line 3
    .line 4
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0557()V

    if-eqz v0, :cond_22

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0558()V

    .line 5
    move-object v0, p2

    .line 6
    .line 7
    check-cast v0, Ls6d;

    .line 8
    .line 9
    iget v1, v0, Ls6d;->s:I

    .line 10
    .line 11
    const/high16 v2, -0x80000000

    .line 12
    .line 13
    and-int v3, v1, v2

    .line 14
    .line 15
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0559()V

    if-eqz v3, :cond_22

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0560()V

    .line 16
    sub-int/2addr v1, v2

    .line 17
    .line 18
    iput v1, v0, Ls6d;->s:I

    .line 19
    goto :goto_27

    .line 20
    .line 21
    :cond_22
    new-instance v0, Ls6d;

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, p0, p2}, Ls6d;-><init>(Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;Low4;)V

    .line 25
    .line 26
    :goto_27
    iget-object p2, v0, Ls6d;->q:Ljava/lang/Object;

    .line 27
    .line 28
    sget-object v1, Lh05;->a:Lh05;

    .line 29
    .line 30
    iget v2, v0, Ls6d;->s:I

    .line 31
    const/4 v3, 0x0

    .line 32
    const/4 v4, 0x1

    .line 33
    .line 34
    const-string v5, "fileInfo"

    .line 35
    .line 36
    iget-object v6, p0, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->i:Lto6;

    .line 37
    .line 38
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0561()V

    if-eqz v2, :cond_61

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0562()V

    .line 39
    .line 40
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0563()V

    if-ne v2, v4, :cond_52

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0564()V

    .line 41
    .line 42
    iget-wide v1, v0, Ls6d;->p:J

    .line 43
    .line 44
    iget-object p1, v0, Ls6d;->o:Lscf;

    .line 45
    .line 46
    .line 47
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0565()V

    invoke-static {p2}, Lp6b;->w(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0566()V

    .line 48
    goto/16 :goto_f5

    .line 49
    .line 50
    :cond_52
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 51
    .line 52
    .line 53
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0567()V

    invoke-static {p0}, Lzr;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0568()V

    .line 54
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0569()V

    return-object v3

    .line 55
    .line 56
    .line 57
    :cond_61
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0570()V

    invoke-static {p2}, Lp6b;->w(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0571()V

    .line 58
    .line 59
    iget p2, v6, Lto6;->a:I

    .line 60
    .line 61
    iget-object v2, p0, Lgza;->a:Landroid/content/Context;

    .line 62
    .line 63
    .line 64
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0572()V

    invoke-static {p2, v2}, Lwdb;->t(ILandroid/content/Context;)Lix1;

    .line 65
    move-result-object p2

    invoke-static/range {p2 .. p2}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0573(Ljava/lang/Object;)V

    .line 66
    .line 67
    iput-object p2, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 68
    .line 69
    .line 70
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0574()V

    invoke-virtual {p2}, Lix1;->a()Z

    .line 71
    move-result p2

    invoke-static/range {p2 .. p2}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0575(Z)V

    .line 72
    .line 73
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0576()V

    if-eqz p2, :cond_b2

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0577()V

    .line 74
    .line 75
    iget p2, v6, Lto6;->a:I

    .line 76
    .line 77
    iget-object v7, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 78
    .line 79
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0578()V

    if-eqz v7, :cond_a5

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0579()V

    .line 80
    .line 81
    iget-object v7, v7, Lix1;->a:Ljava/io/File;

    .line 82
    const/4 v8, 0x0

    .line 83
    .line 84
    .line 85
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0580()V

    invoke-static {v2, p2, v7, v8}, Lwdb;->g(Landroid/content/Context;ILjava/io/File;Z)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0581()V

    .line 86
    goto :goto_b2

    .line 87
    .line 88
    .line 89
    :cond_a5
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0582()V

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0583()V

    .line 90
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0584()V

    throw v3

    .line 91
    .line 92
    :cond_b2
    :goto_b2
    iget-object p2, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 93
    .line 94
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0585()V

    if-eqz p2, :cond_18d

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0586()V

    .line 95
    .line 96
    .line 97
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0587()V

    invoke-virtual {p2}, Lix1;->a()Z

    .line 98
    move-result p2

    invoke-static/range {p2 .. p2}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0588(Z)V

    .line 99
    .line 100
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0589()V

    if-nez p2, :cond_126

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0590()V

    .line 101
    .line 102
    .line 103
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0591()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 104
    move-result-wide v7

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0592()V

    .line 105
    .line 106
    iput-object p1, v0, Ls6d;->o:Lscf;

    .line 107
    .line 108
    iput-wide v7, v0, Ls6d;->p:J

    .line 109
    .line 110
    iput v4, v0, Ls6d;->s:I

    .line 111
    .line 112
    .line 113
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0593()V

    invoke-virtual {p0, v0}, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->C(Low4;)Ljava/lang/Object;

    .line 114
    move-result-object p2

    invoke-static/range {p2 .. p2}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0594(Ljava/lang/Object;)V

    .line 115
    .line 116
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0595()V

    if-ne p2, v1, :cond_f4

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0596()V

    .line 117
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0597()V

    return-object v1

    .line 118
    :cond_f4
    move-wide v1, v7

    .line 119
    .line 120
    :goto_f5
    iget p2, v6, Lto6;->a:I

    .line 121
    .line 122
    iget-object v0, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->t:Lap6;

    .line 123
    .line 124
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0598()V

    if-eqz v0, :cond_117

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0599()V

    .line 125
    .line 126
    const-string v4, "document_type"

    .line 127
    .line 128
    .line 129
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0600()V

    invoke-virtual {p1, v4}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 130
    move-result-object p1

    invoke-static/range {p1 .. p1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0601(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0602()V

    invoke-static {p2, v0, v1, v2, p1}, Lbcj;->z(ILap6;JLjava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0603()V

    .line 134
    goto :goto_126

    .line 135
    .line 136
    :cond_117
    const-string p0, "meta"

    .line 137
    .line 138
    .line 139
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0604()V

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0605()V

    .line 140
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0606()V

    throw v3

    .line 141
    .line 142
    :cond_126
    :goto_126
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 143
    .line 144
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0607()V

    if-eqz p1, :cond_180

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0608()V

    .line 145
    .line 146
    .line 147
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0609()V

    invoke-virtual {p1}, Lix1;->a()Z

    .line 148
    move-result p1

    invoke-static/range {p1 .. p1}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0610(Z)V

    .line 149
    .line 150
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0611()V

    if-eqz p1, :cond_167

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0612()V

    .line 151
    .line 152
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->s:Lix1;

    .line 153
    .line 154
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0613()V

    if-eqz p1, :cond_15a

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0614()V

    .line 155
    .line 156
    iget-object p1, p0, Lcom/scribd/data/downloadv2/workers/PdfDownloadWorker;->m:Ljn6;

    .line 157
    .line 158
    iget p2, v6, Lto6;->a:I

    .line 159
    .line 160
    .line 161
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0615()V

    invoke-virtual {p1, p2}, Ljn6;->y0(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0616()V

    .line 162
    goto :goto_167

    .line 163
    .line 164
    .line 165
    :cond_15a
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0617()V

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0618()V

    .line 166
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0619()V

    throw v3

    .line 167
    .line 168
    .line 169
    :cond_167
    :goto_167
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0620()V

    invoke-static {p0}, Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;->A(Lcom/scribd/data/downloadv2/workers/BaseDownloadWorker;)Lfza;

    .line 170
    move-result-object p0

    invoke-static/range {p0 .. p0}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0621(Ljava/lang/Object;)V

    iget p1, v6, Lto6;->a:I

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0622()V

    invoke-static {p1}, Lcom/hitel/scribdlocal/LocalPdfs;->onCacheCompleted(I)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0623()V

    .line 171
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0624()V

    return-object p0

    .line 172
    .line 173
    .line 174
    :cond_180
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0625()V

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0626()V

    .line 175
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0627()V

    throw v3

    .line 176
    .line 177
    .line 178
    :cond_18d
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0628()V

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0629()V

    .line 179
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0630()V

    throw v3
.end method
