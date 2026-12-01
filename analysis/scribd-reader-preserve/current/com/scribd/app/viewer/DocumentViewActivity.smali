.class public Lcom/scribd/app/viewer/DocumentViewActivity;
.super Lcom/scribd/app/ui/ScribdActionBarActivity;
.source "Scribd"

# interfaces
.implements Lv9c;


# static fields
.field public static final q:Ljava/util/List;

.field public static final r:Ljava/util/List;


# instance fields
.field public b:Lcf6;

.field public c:Liqi;

.field public d:Ltd;

.field public e:Ltne;

.field public f:Lp97;

.field public g:Landroid/view/View;

.field public h:I

.field public i:Ljava/lang/String;

.field public j:Lcom/scribd/app/viewer/DocumentViewFragment;

.field public k:Z

.field public l:J

.field public m:Lscf;

.field public n:Z

.field public final o:Landroid/os/Handler;

.field public final p:Lzs5;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    .line 2
    const/16 v0, 0x5c

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    const/16 v1, 0x15

    .line 9
    .line 10
    .line 11
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    move-result-object v1

    .line 13
    .line 14
    const/16 v2, 0x13

    .line 15
    .line 16
    .line 17
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 18
    move-result-object v2

    .line 19
    .line 20
    const/16 v3, 0x58

    .line 21
    .line 22
    .line 23
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    move-result-object v3

    .line 25
    .line 26
    .line 27
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Integer;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    .line 31
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 32
    move-result-object v0

    .line 33
    .line 34
    sput-object v0, Lcom/scribd/app/viewer/DocumentViewActivity;->q:Ljava/util/List;

    .line 35
    .line 36
    const/16 v0, 0x5d

    .line 37
    .line 38
    .line 39
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    const/16 v1, 0x16

    .line 43
    .line 44
    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    move-result-object v1

    .line 47
    .line 48
    const/16 v2, 0x14

    .line 49
    .line 50
    .line 51
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    move-result-object v2

    .line 53
    .line 54
    const/16 v3, 0x57

    .line 55
    .line 56
    .line 57
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    move-result-object v3

    .line 59
    .line 60
    .line 61
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Integer;

    .line 62
    move-result-object v0

    .line 63
    .line 64
    .line 65
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 66
    move-result-object v0

    .line 67
    .line 68
    sput-object v0, Lcom/scribd/app/viewer/DocumentViewActivity;->r:Ljava/util/List;

    .line 69
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 7
    move-result-wide v0

    .line 8
    .line 9
    iput-wide v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->l:J

    .line 10
    const/4 v0, 0x0

    .line 11
    .line 12
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->n:Z

    .line 13
    .line 14
    new-instance v0, Lvk7;

    .line 15
    .line 16
    .line 17
    invoke-direct {v0}, Lvk7;-><init>()V

    .line 18
    .line 19
    new-instance v0, Landroid/os/Handler;

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 23
    move-result-object v1

    .line 24
    .line 25
    .line 26
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 27
    .line 28
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->o:Landroid/os/Handler;

    .line 29
    .line 30
    new-instance v0, Lzs5;

    .line 31
    .line 32
    const/16 v1, 0x9

    .line 33
    .line 34
    .line 35
    invoke-direct {v0, v1, p0}, Lzs5;-><init>(ILjava/lang/Object;)V

    .line 36
    .line 37
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->p:Lzs5;

    .line 38
    return-void
.end method


# virtual methods
.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    .line 7
    if-ne v0, v1, :cond_12

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 11
    move-result v0

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v0, p1}, Lcom/scribd/app/viewer/DocumentViewActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 15
    move-result v0

    .line 16
    .line 17
    if-eqz v0, :cond_12

    .line 18
    return v1

    .line 19
    .line 20
    .line 21
    :cond_12
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 22
    move-result p0

    .line 23
    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 4
    move-result p1

    .line 5
    .line 6
    iget-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->k:Z

    .line 7
    .line 8
    if-eqz v0, :cond_28

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    move-result-wide v0

    .line 13
    .line 14
    iget-wide v2, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->l:J

    .line 15
    sub-long/2addr v0, v2

    .line 16
    .line 17
    const-wide/16 v2, 0x4e20

    .line 18
    .line 19
    cmp-long v0, v0, v2

    .line 20
    .line 21
    if-lez v0, :cond_28

    .line 22
    .line 23
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->o:Landroid/os/Handler;

    .line 24
    .line 25
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->p:Lzs5;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 29
    .line 30
    .line 31
    const-wide/32 v2, 0x927c0

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 35
    .line 36
    .line 37
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 38
    move-result-wide v0

    .line 39
    .line 40
    iput-wide v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->l:J

    .line 41
    :cond_28
    return p1
.end method

.method public final finish()V
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->finish()V

    .line 4
    const/4 v0, 0x0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, Ly5b;->w()V

    .line 11
    return-void
.end method

.method public final getNavigationGraph()Lg9c;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->b:Lcf6;

    .line 3
    return-object p0
.end method

.method public final getWrapperLayoutResId()I
    .registers 1

    .line 1
    .line 2
    .line 3
    const p0, 0x7f0d02fe

    .line 4
    return p0
.end method

.method public final handleRequestedOrientation()V
    .registers 2

    .line 1
    const/4 v0, 0x2

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 5
    return-void
.end method

.method public final k()V
    .registers 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->finish()V

    .line 4
    return-void
.end method

.method public final l()V
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    .line 8
    move-result v0

    .line 9
    .line 10
    if-lez v0, :cond_12

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 14
    move-result-object p0

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    .line 18
    return-void

    .line 19
    .line 20
    :cond_12
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->j:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 21
    .line 22
    if-eqz v0, :cond_22

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    .line 26
    move-result v0

    .line 27
    .line 28
    if-eqz v0, :cond_22

    .line 29
    .line 30
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->j:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->G()V

    .line 34
    return-void

    .line 35
    .line 36
    .line 37
    :cond_22
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->finish()V

    .line 38
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 4
    .line 5
    const/16 p3, 0x22

    .line 6
    .line 7
    if-ne p1, p3, :cond_c

    .line 8
    .line 9
    if-nez p2, :cond_c

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->finish()V

    .line 13
    :cond_c
    return-void
.end method

.method public final onAttachedToWindow()V
    .registers 3

    .line 1
    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 3
    .line 4
    const/16 v1, 0x1c

    .line 5
    .line 6
    if-lt v0, v1, :cond_21

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    if-eqz v0, :cond_21

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    .line 28
    move-result v0

    .line 29
    .line 30
    if-lez v0, :cond_21

    .line 31
    const/4 v0, 0x1

    .line 32
    .line 33
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->n:Z

    .line 34
    :cond_21
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 16

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0384()V

    invoke-super {p0, p1}, Lcom/scribd/app/ui/ScribdActionBarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 4
    const/4 p1, 0x0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1, p1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 8
    .line 9
    sget-object v0, Lcr1;->k:Lv85;

    .line 10
    .line 11
    new-instance v1, Lcf6;

    .line 12
    .line 13
    new-instance v2, Ldf6;

    .line 14
    .line 15
    iget-object v3, v0, Lv85;->d:Lx80;

    .line 16
    .line 17
    .line 18
    invoke-static {v3}, Ly80;->d(Lx80;)Lkotlin/coroutines/CoroutineContext;

    .line 19
    move-result-object v3

    .line 20
    .line 21
    iget-object v4, v0, Lv85;->J0:Ldagger/internal/Provider;

    .line 22
    .line 23
    .line 24
    invoke-interface {v4}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 25
    move-result-object v4

    .line 26
    .line 27
    check-cast v4, Ltd;

    .line 28
    .line 29
    .line 30
    invoke-direct {v2, v3, v4}, Ldf6;-><init>(Lkotlin/coroutines/CoroutineContext;Ltd;)V

    .line 31
    .line 32
    .line 33
    invoke-direct {v1, v2}, Lcf6;-><init>(Ldf6;)V

    .line 34
    .line 35
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->b:Lcf6;

    .line 36
    .line 37
    iget-object v1, v0, Lv85;->x2:Ldagger/internal/Provider;

    .line 38
    .line 39
    .line 40
    invoke-interface {v1}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 41
    move-result-object v1

    .line 42
    .line 43
    check-cast v1, Liqi;

    .line 44
    .line 45
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->c:Liqi;

    .line 46
    .line 47
    iget-object v0, v0, Lv85;->J0:Ldagger/internal/Provider;

    .line 48
    .line 49
    .line 50
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 51
    move-result-object v0

    .line 52
    .line 53
    check-cast v0, Ltd;

    .line 54
    .line 55
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->d:Ltd;

    .line 56
    .line 57
    .line 58
    invoke-interface {p0}, Lrqi;->getViewModelStore()Lqqi;

    .line 59
    move-result-object v0

    .line 60
    .line 61
    .line 62
    invoke-interface {p0}, Lhz8;->getDefaultViewModelProviderFactory()Loqi;

    .line 63
    move-result-object v1

    .line 64
    .line 65
    .line 66
    invoke-interface {p0}, Lhz8;->getDefaultViewModelCreationExtras()La35;

    .line 67
    move-result-object v2

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    new-instance v3, Lebf;

    .line 79
    .line 80
    .line 81
    invoke-direct {v3, v0, v1, v2}, Lebf;-><init>(Lqqi;Loqi;La35;)V

    .line 82
    .line 83
    sget-object v0, Lije;->a:Ljje;

    .line 84
    .line 85
    const-class v1, Lp97;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0, v1}, Ljje;->b(Ljava/lang/Class;)Lx4a;

    .line 89
    move-result-object v1

    .line 90
    .line 91
    .line 92
    invoke-interface {v1}, Lx4a;->r()Ljava/lang/String;

    .line 93
    move-result-object v2

    .line 94
    .line 95
    const-string v4, "Local and anonymous classes can not be ViewModels"

    .line 96
    .line 97
    if-eqz v2, :cond_1a9

    .line 98
    .line 99
    const-string v5, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    .line 100
    .line 101
    .line 102
    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    move-result-object v2

    .line 104
    .line 105
    .line 106
    invoke-virtual {v3, v1, v2}, Lebf;->k(Lx4a;Ljava/lang/String;)Lfqi;

    .line 107
    move-result-object v1

    .line 108
    .line 109
    check-cast v1, Lp97;

    .line 110
    .line 111
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->f:Lp97;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 115
    move-result-object v1

    .line 116
    .line 117
    const-string v2, "doc_id"

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 121
    move-result p1

    .line 122
    .line 123
    iput p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->h:I

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 127
    move-result-object p1

    .line 128
    .line 129
    const-string v1, "title"

    .line 130
    .line 131
    .line 132
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 133
    move-result-object p1

    .line 134
    .line 135
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->i:Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    invoke-virtual {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->getSupportActionBar()Lhb;

    .line 139
    move-result-object p1

    .line 140
    .line 141
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->i:Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    invoke-virtual {p1, v1}, Lhb;->C(Ljava/lang/CharSequence;)V

    .line 145
    .line 146
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->h:I

    .line 147
    .line 148
    if-nez p1, :cond_ad

    .line 149
    .line 150
    const-string p1, "documentId is 0"

    .line 151
    .line 152
    .line 153
    invoke-static {p1}, Lu2j;->L(Ljava/lang/String;)V

    .line 154
    .line 155
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->h:I

    .line 156
    const/4 v1, 0x2

    .line 157
    .line 158
    .line 159
    invoke-static {p1, v1}, Lvmj;->s(II)Ljava/util/HashMap;

    .line 160
    move-result-object p1

    .line 161
    .line 162
    sget-object v1, Lsaf;->d:Lgx8;

    .line 163
    .line 164
    const-string v1, "READER_RENDER_FAILED"

    .line 165
    .line 166
    .line 167
    invoke-static {v1, p1}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->finish()V

    .line 171
    .line 172
    :cond_ad
    iget-object v6, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->f:Lp97;

    .line 173
    .line 174
    .line 175
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 176
    .line 177
    new-instance v12, Lj86;

    .line 178
    const/4 p1, 0x0

    .line 179
    .line 180
    const/16 v1, 0xd

    .line 181
    .line 182
    .line 183
    invoke-direct {v12, v6, p1, v1}, Lj86;-><init>(Ljava/lang/Object;Lmw4;I)V

    .line 184
    .line 185
    const/16 v13, 0x1f

    .line 186
    const/4 v7, 0x0

    .line 187
    const/4 v8, 0x0

    .line 188
    const/4 v9, 0x0

    .line 189
    const/4 v10, 0x0

    .line 190
    const/4 v11, 0x0

    .line 191
    .line 192
    .line 193
    invoke-static/range {v6 .. v13}, Lg5b;->A(Lfqi;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;I)Laog;

    .line 194
    .line 195
    .line 196
    const p1, 0x7f0d0092

    .line 197
    .line 198
    .line 199
    invoke-virtual {p0, p1}, Lcom/scribd/app/ui/ScribdActionBarActivity;->setContentView(I)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->getSupportActionBar()Lhb;

    .line 203
    move-result-object p1

    .line 204
    const/4 v1, 0x1

    .line 205
    .line 206
    .line 207
    invoke-virtual {p1, v1}, Lhb;->s(Z)V

    .line 208
    .line 209
    .line 210
    const p1, 0x7f0a036a

    .line 211
    .line 212
    .line 213
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    .line 214
    move-result-object p1

    .line 215
    .line 216
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->g:Landroid/view/View;

    .line 217
    .line 218
    .line 219
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 220
    move-result-object p1

    .line 221
    .line 222
    const-string v3, "DOC_VIEW"

    .line 223
    .line 224
    .line 225
    invoke-virtual {p1, v3}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 226
    move-result-object p1

    .line 227
    .line 228
    check-cast p1, Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 229
    .line 230
    if-nez p1, :cond_119

    .line 231
    .line 232
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->h:I

    .line 233
    .line 234
    new-instance v1, Landroid/os/Bundle;

    .line 235
    .line 236
    .line 237
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 238
    .line 239
    .line 240
    invoke-virtual {v1, v2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 241
    .line 242
    new-instance p1, Lcom/scribd/app/viewer/LoadingFragment;

    .line 243
    .line 244
    .line 245
    invoke-direct {p1}, Lcom/scribd/app/viewer/LoadingFragment;-><init>()V

    .line 246
    .line 247
    .line 248
    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 252
    move-result-object v1

    .line 253
    .line 254
    .line 255
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/z;

    .line 256
    move-result-object v1

    .line 257
    .line 258
    .line 259
    const v2, 0x7f0a0480

    .line 260
    .line 261
    const-string v3, "LoadingFragment"

    .line 262
    .line 263
    .line 264
    invoke-virtual {v1, v2, p1, v3}, Landroidx/fragment/app/z;->k(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v1}, Landroidx/fragment/app/z;->e()I

    .line 268
    .line 269
    new-instance p1, Lmbc;

    .line 270
    .line 271
    const/16 v1, 0xe

    .line 272
    .line 273
    .line 274
    invoke-direct {p1, v1, p0}, Lmbc;-><init>(ILjava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    invoke-static {p1}, Lkp5;->c(Ljp5;)V

    .line 278
    goto :goto_138

    .line 279
    .line 280
    :cond_119
    sget-object v2, Lcom/scribd/app/reader0/BuildConfig;->IS_PREMIUM:Ljava/lang/Boolean;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 284
    move-result v2

    .line 285
    .line 286
    if-eqz v2, :cond_136

    .line 287
    .line 288
    instance-of v2, p1, Lcom/scribd/app/viewer/PDFViewFragment;

    .line 289
    .line 290
    if-eqz v2, :cond_136

    .line 291
    .line 292
    .line 293
    const p1, 0x7f1302d4

    .line 294
    .line 295
    .line 296
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    .line 297
    move-result-object p1

    .line 298
    .line 299
    .line 300
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 301
    .line 302
    .line 303
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->finish()V

    .line 304
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0385()V

    return-void

    .line 305
    .line 306
    :cond_136
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->j:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 307
    .line 308
    :goto_138
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->c:Liqi;

    .line 309
    .line 310
    .line 311
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 312
    move-result-object v1

    .line 313
    .line 314
    .line 315
    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 316
    move-result-object v1

    .line 317
    .line 318
    .line 319
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 320
    .line 321
    new-instance v2, Lhqi;

    .line 322
    .line 323
    .line 324
    invoke-direct {v2, v1, p1}, Lhqi;-><init>(Landroid/os/Bundle;Liqi;)V

    .line 325
    .line 326
    .line 327
    invoke-interface {p0}, Lrqi;->getViewModelStore()Lqqi;

    .line 328
    move-result-object p1

    .line 329
    .line 330
    .line 331
    invoke-interface {p0}, Lhz8;->getDefaultViewModelCreationExtras()La35;

    .line 332
    move-result-object v1

    .line 333
    .line 334
    .line 335
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 336
    .line 337
    .line 338
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 339
    .line 340
    new-instance v3, Lebf;

    .line 341
    .line 342
    .line 343
    invoke-direct {v3, p1, v2, v1}, Lebf;-><init>(Lqqi;Loqi;La35;)V

    .line 344
    .line 345
    const-class p1, Ltne;

    .line 346
    .line 347
    .line 348
    invoke-virtual {v0, p1}, Ljje;->b(Ljava/lang/Class;)Lx4a;

    .line 349
    move-result-object p1

    .line 350
    .line 351
    .line 352
    invoke-interface {p1}, Lx4a;->r()Ljava/lang/String;

    .line 353
    move-result-object v0

    .line 354
    .line 355
    if-eqz v0, :cond_1a2

    .line 356
    .line 357
    .line 358
    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 359
    move-result-object v0

    .line 360
    .line 361
    .line 362
    invoke-virtual {v3, p1, v0}, Lebf;->k(Lx4a;Ljava/lang/String;)Lfqi;

    .line 363
    move-result-object p1

    .line 364
    .line 365
    check-cast p1, Ltne;

    .line 366
    .line 367
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->e:Ltne;

    .line 368
    .line 369
    new-instance p1, Ltm5;

    .line 370
    .line 371
    const/16 v0, 0xf

    .line 372
    .line 373
    .line 374
    invoke-direct {p1, v0, p0}, Ltm5;-><init>(ILjava/lang/Object;)V

    .line 375
    .line 376
    new-instance v0, Lce;

    .line 377
    const/4 v1, 0x3

    .line 378
    .line 379
    .line 380
    invoke-direct {v0, v1}, Lce;-><init>(I)V

    .line 381
    .line 382
    new-instance v1, Lo8d;

    .line 383
    const/4 v2, 0x7

    .line 384
    .line 385
    .line 386
    invoke-direct {v1, v2, p0, p1}, Lo8d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 387
    .line 388
    .line 389
    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Lbe;Lzd;)Lfe;

    .line 390
    move-result-object p1

    .line 391
    .line 392
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->d:Ltd;

    .line 393
    .line 394
    .line 395
    invoke-virtual {v0, p0, p1}, Ltd;->c(Landroidx/appcompat/app/AppCompatActivity;Lfe;)V

    .line 396
    .line 397
    .line 398
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Lqqc;

    .line 399
    move-result-object p1

    .line 400
    .line 401
    new-instance v0, Lv9;

    .line 402
    const/4 v1, 0x5

    .line 403
    .line 404
    .line 405
    invoke-direct {v0, v1, p0}, Lv9;-><init>(ILjava/lang/Object;)V

    .line 406
    .line 407
    .line 408
    invoke-virtual {p1, p0, v0}, Lqqc;->a(Llva;Llqc;)V

    .line 409
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0386()V

    return-void

    .line 410
    .line 411
    .line 412
    :cond_1a2
    invoke-static {v4}, Lcp1;->j(Ljava/lang/String;)V

    .line 413
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0387()V

    return-void

    .line 414
    .line 415
    .line 416
    :cond_1a9
    invoke-static {v4}, Lcp1;->j(Ljava/lang/String;)V

    .line 417
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0388()V

    return-void
.end method

.method public final onDestroy()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->onDestroy()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->o:Landroid/os/Handler;

    .line 6
    .line 7
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->p:Lzs5;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 14
    move-result-object p0

    .line 15
    .line 16
    const/16 v0, 0x80

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 20
    return-void
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 7

    .line 1
    .line 2
    const/16 v0, 0x52

    .line 3
    const/4 v1, 0x1

    .line 4
    .line 5
    if-ne p1, v0, :cond_1e

    .line 6
    .line 7
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->j:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 8
    .line 9
    if-eqz v0, :cond_4c

    .line 10
    .line 11
    const-wide/16 p0, 0x1770

    .line 12
    .line 13
    iput-wide p0, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->f1:J

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->U()Z

    .line 17
    move-result p0

    .line 18
    .line 19
    if-eqz p0, :cond_17

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->O()V

    .line 23
    goto :goto_1a

    .line 24
    .line 25
    .line 26
    :cond_17
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->m0()V

    .line 27
    .line 28
    .line 29
    :goto_1a
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->v0()V

    .line 30
    return v1

    .line 31
    .line 32
    :cond_1e
    sget-object v0, Lcom/scribd/app/viewer/DocumentViewActivity;->q:Ljava/util/List;

    .line 33
    .line 34
    .line 35
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 36
    move-result-object v2

    .line 37
    .line 38
    .line 39
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 40
    move-result v0

    .line 41
    .line 42
    const/16 v2, 0xe

    .line 43
    .line 44
    if-eqz v0, :cond_36

    .line 45
    .line 46
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->j:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 47
    .line 48
    if-eqz v0, :cond_4c

    .line 49
    .line 50
    iput v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->B()V

    .line 54
    return v1

    .line 55
    .line 56
    :cond_36
    sget-object v0, Lcom/scribd/app/viewer/DocumentViewActivity;->r:Ljava/util/List;

    .line 57
    .line 58
    .line 59
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 60
    move-result-object v3

    .line 61
    .line 62
    .line 63
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 64
    move-result v0

    .line 65
    .line 66
    if-eqz v0, :cond_4c

    .line 67
    .line 68
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->j:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 69
    .line 70
    if-eqz v0, :cond_4c

    .line 71
    .line 72
    iput v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D()V

    .line 76
    return v1

    .line 77
    .line 78
    .line 79
    :cond_4c
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 80
    move-result p0

    .line 81
    return p0
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    .line 4
    move-result p1

    .line 5
    .line 6
    .line 7
    const v0, 0x102002c

    .line 8
    .line 9
    if-ne p1, v0, :cond_e

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->l()V

    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public final onPostResume()V
    .registers 1

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPostResume()V

    .line 4
    .line 5
    .line 6
    invoke-static {p0}, Lcom/scribd/app/rating_playstore/RatingDialogFragmentActivity;->k(Landroidx/fragment/app/FragmentActivity;)V

    .line 7
    return-void
.end method

.method public final onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->getSupportActionBar()Lhb;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->i:Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lhb;->C(Ljava/lang/CharSequence;)V

    .line 10
    .line 11
    .line 12
    invoke-super {p0, p1}, Lcom/scribd/app/ui/ScribdActionBarActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public final onResume()V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0389()V

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    const/16 v1, 0x80

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 13
    .line 14
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->o:Landroid/os/Handler;

    .line 15
    .line 16
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewActivity;->p:Lzs5;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 20
    .line 21
    .line 22
    const-wide/32 v2, 0x927c0

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 26
    .line 27
    sget-object v0, Lbgi;->B:Lbgi;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lbgi;->i()Z

    .line 31
    move-result v0

    .line 32
    .line 33
    if-eqz v0, :cond_39

    .line 34
    .line 35
    new-instance v0, Landroid/content/Intent;

    .line 36
    .line 37
    const-class v1, Lcom/scribd/app/account/UpdatePaymentDialogActivity;

    .line 38
    .line 39
    .line 40
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 41
    .line 42
    const/16 v1, 0x22

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 46
    .line 47
    .line 48
    const v0, 0x7f01001e

    .line 49
    .line 50
    .line 51
    const v1, 0x7f010021

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 55
    :cond_39
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0390()V

    return-void
.end method

.method public final shouldShowGlobalStatusBar()Z
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
