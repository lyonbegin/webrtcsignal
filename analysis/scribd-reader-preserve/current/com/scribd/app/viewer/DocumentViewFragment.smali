.class public abstract Lcom/scribd/app/viewer/DocumentViewFragment;
.super Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;
.source "Scribd"

# interfaces
.implements Lu66;
.implements Lwoc;


# instance fields
.field public A:Landroid/graphics/drawable/LayerDrawable;

.field public A0:Lx1a;

.field public B:Landroid/graphics/drawable/Drawable;

.field public C:Landroid/graphics/drawable/Drawable;

.field public D:Landroid/graphics/drawable/Drawable;

.field public E:Landroid/graphics/drawable/Drawable;

.field public F:Lukc;

.field public G:Z

.field public H:I

.field public I:Lscf;

.field public J:Lng6;

.field public K:Ljava/lang/String;

.field public L:I

.field public M:Lscf;

.field public N:Lg10;

.field public O:Ljn6;

.field public P:Ljava/util/UUID;

.field public Q:Landroid/widget/ImageView;

.field public R:Lbd;

.field public S:Lfde;

.field public T:Loxb;

.field public U:Z

.field public V:Z

.field public W:Landroid/view/View;

.field public X:Landroid/view/MenuItem;

.field public final X0:Ljava/util/HashSet;

.field public Y:Landroid/view/MenuItem;

.field public Y0:Lzr1;

.field public Z:Lsb6;

.field public Z0:I

.field public a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

.field public final a1:Ljava/util/ArrayList;

.field public b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

.field public b1:Z

.field public c0:Landroid/view/animation/Animation;

.field public c1:F

.field public d0:Landroid/view/animation/Animation;

.field public d1:Z

.field public e0:Lxz3;

.field public e1:Z

.field public f0:Ljg1;

.field public f1:J

.field public g0:Z

.field public g1:Lfn6;

.field public h0:Z

.field public final h1:Landroid/os/Handler;

.field public i0:Z

.field public final i1:Lrm6;

.field public j0:Lv77;

.field public j1:Landroid/content/SharedPreferences;

.field public k0:Loxb;

.field public k1:Landroid/view/View;

.field public l0:Lj8;

.field public l1:Lx66;

.field public m0:Landroid/content/SharedPreferences;

.field public m1:I

.field public n0:Lwm6;

.field public o0:Lwi1;

.field public p0:Lwce;

.field public q0:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

.field public r0:Landroid/view/View;

.field public s:Lycf;

.field public s0:Landroid/view/View;

.field public t:Lsnh;

.field public t0:Lnm6;

.field public u:La10;

.field public v:Lgk6;

.field public w:Lcom/scribd/app/viewer/JumpBackTab;

.field public x:Lu1a;

.field public y:Lb2a;

.field public z:Lcom/scribd/app/ui/HistorySeekBar;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;-><init>()V

    .line 4
    const/4 v0, 0x0

    .line 5
    .line 6
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->F:Lukc;

    .line 7
    const/4 v1, 0x0

    .line 8
    .line 9
    iput v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 10
    .line 11
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->R:Lbd;

    .line 12
    .line 13
    iput-boolean v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->V:Z

    .line 14
    .line 15
    iput-boolean v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g0:Z

    .line 16
    .line 17
    new-instance v0, Ljava/util/HashSet;

    .line 18
    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 21
    .line 22
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 23
    .line 24
    iput v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z0:I

    .line 25
    .line 26
    new-instance v0, Ljava/util/ArrayList;

    .line 27
    .line 28
    .line 29
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .line 31
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 32
    .line 33
    new-instance v1, Lbu5;

    .line 34
    const/4 v2, 0x2

    .line 35
    .line 36
    .line 37
    invoke-direct {v1, v2}, Lbu5;-><init>(I)V

    .line 38
    .line 39
    .line 40
    invoke-static {v0, v1}, Lzxd;->u(Ljava/util/List;Lind;)Ld94;

    .line 41
    const/4 v0, 0x0

    .line 42
    .line 43
    iput v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 44
    const/4 v0, 0x1

    .line 45
    .line 46
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->e1:Z

    .line 47
    .line 48
    new-instance v0, Landroid/os/Handler;

    .line 49
    .line 50
    .line 51
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 52
    .line 53
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->h1:Landroid/os/Handler;

    .line 54
    .line 55
    new-instance v0, Lrm6;

    .line 56
    const/4 v1, 0x3

    .line 57
    .line 58
    .line 59
    invoke-direct {v0, p0, v1}, Lrm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 60
    .line 61
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->i1:Lrm6;

    .line 62
    return-void
.end method


# virtual methods
.method public abstract A(I)V
.end method

.method public final A0(F)V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    if-nez v0, :cond_7

    .line 7
    return-void

    .line 8
    :cond_7
    const/4 v0, 0x0

    .line 9
    .line 10
    cmpg-float v1, p1, v0

    .line 11
    .line 12
    if-gez v1, :cond_d

    .line 13
    move p1, v0

    .line 14
    .line 15
    :cond_d
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 16
    float-to-int p1, p1

    .line 17
    .line 18
    iget-boolean v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b1:Z

    .line 19
    .line 20
    iget-object v0, v0, Lfn6;->a:Lik1;

    .line 21
    .line 22
    iget-object v0, v0, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, p1, v1}, Lcom/scribd/app/ui/HistorySeekBar;->setProgress(IZ)V

    .line 26
    const/4 p1, 0x0

    .line 27
    .line 28
    iput-boolean p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b1:Z

    .line 29
    return-void
.end method

.method public abstract B()V
.end method

.method public final B0()V
    .registers 8

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    if-eqz v0, :cond_71

    .line 5
    .line 6
    const-string v1, "is_private"

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ltdf;->a(Ljava/lang/String;)I

    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x1

    .line 12
    .line 13
    if-ne v0, v1, :cond_e

    .line 14
    goto :goto_68

    .line 15
    .line 16
    :cond_e
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 17
    .line 18
    iget-object v1, v0, Lscf;->m:Lnk6;

    .line 19
    .line 20
    if-eqz v1, :cond_68

    .line 21
    .line 22
    sget-object v2, Lvd6;->a:Ljava/util/HashMap;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1}, Lnk6;->getAccessLevel()Lb8;

    .line 26
    move-result-object v2

    .line 27
    .line 28
    const-wide/16 v3, 0x0

    .line 29
    .line 30
    if-eqz v2, :cond_29

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1}, Lnk6;->getAccessLevel()Lb8;

    .line 34
    move-result-object v2

    .line 35
    .line 36
    .line 37
    invoke-virtual {v2}, Lb8;->getLevel()I

    .line 38
    move-result v2

    .line 39
    .line 40
    if-nez v2, :cond_29

    .line 41
    goto :goto_53

    .line 42
    .line 43
    .line 44
    :cond_29
    invoke-virtual {v1}, Lnk6;->getUserExpirationDate()J

    .line 45
    move-result-wide v5

    .line 46
    .line 47
    cmp-long v2, v5, v3

    .line 48
    .line 49
    if-lez v2, :cond_32

    .line 50
    goto :goto_53

    .line 51
    .line 52
    .line 53
    :cond_32
    invoke-virtual {v1}, Lnk6;->isExcerpt()Z

    .line 54
    move-result v2

    .line 55
    .line 56
    if-eqz v2, :cond_39

    .line 57
    goto :goto_53

    .line 58
    .line 59
    .line 60
    :cond_39
    invoke-virtual {v1}, Lnk6;->getCatalogTierTransitionDateSeconds()Ljava/lang/Long;

    .line 61
    move-result-object v2

    .line 62
    .line 63
    if-eqz v2, :cond_46

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1}, Lnk6;->getCatalogTierTransitionType()Lnk6$a;

    .line 67
    move-result-object v1

    .line 68
    .line 69
    if-eqz v1, :cond_46

    .line 70
    goto :goto_53

    .line 71
    .line 72
    :cond_46
    sget-object v1, Lbgi;->B:Lbgi;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 76
    move-result-object v1

    .line 77
    .line 78
    .line 79
    invoke-static {v0, v1}, Lvd6;->B(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Z

    .line 80
    move-result v0

    .line 81
    .line 82
    if-eqz v0, :cond_53

    .line 83
    goto :goto_68

    .line 84
    .line 85
    :cond_53
    :goto_53
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 86
    .line 87
    iget-object v0, v0, Lscf;->m:Lnk6;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0}, Lnk6;->getUserExpirationDate()J

    .line 91
    move-result-wide v0

    .line 92
    .line 93
    cmp-long v0, v0, v3

    .line 94
    .line 95
    if-nez v0, :cond_68

    .line 96
    .line 97
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 98
    .line 99
    iget-object p0, p0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->p:Landroid/view/View;

    .line 100
    const/4 v0, 0x0

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 104
    return-void

    .line 105
    .line 106
    :cond_68
    :goto_68
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 107
    .line 108
    iget-object p0, p0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->p:Landroid/view/View;

    .line 109
    .line 110
    const/16 v0, 0x8

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 114
    :cond_71
    return-void
.end method

.method public abstract C(I)V
.end method

.method public final C0()V
    .registers 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 3
    .line 4
    if-eqz v0, :cond_c

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->p(Landroid/view/View;)V

    .line 8
    .line 9
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->p(Landroid/view/View;)V

    .line 13
    :cond_c
    return-void
.end method

.method public abstract D()V
.end method

.method public final D0()Z
    .registers 20

    .line 1
    .line 2
    move-object/from16 v0, p0

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 6
    move-result-object v1

    .line 7
    .line 8
    check-cast v1, Lcom/scribd/app/viewer/DocumentViewActivity;

    .line 9
    .line 10
    iget-object v2, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 11
    const/4 v3, 0x0

    .line 12
    .line 13
    if-eqz v2, :cond_694

    .line 14
    .line 15
    if-eqz v1, :cond_694

    .line 16
    .line 17
    iget-object v4, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 18
    .line 19
    iget-object v5, v0, Lcom/scribd/app/viewer/DocumentViewFragment;->J:Lng6;

    .line 20
    .line 21
    new-instance v6, Lu5;

    .line 22
    .line 23
    const/16 v7, 0x19

    .line 24
    .line 25
    .line 26
    invoke-direct {v6, v7, v0, v1}, Lu5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    iget-object v0, v2, Lscf;->m:Lnk6;

    .line 32
    const/4 v7, 0x1

    .line 33
    .line 34
    if-eqz v0, :cond_4c

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Lnk6;->isFullVersionAvailable()Z

    .line 38
    move-result v0

    .line 39
    .line 40
    if-nez v0, :cond_4c

    .line 41
    .line 42
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 43
    .line 44
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 48
    .line 49
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 50
    .line 51
    iget-object v1, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 52
    .line 53
    .line 54
    const v2, 0x7f130024

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 58
    move-result-object v2

    .line 59
    .line 60
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    .line 65
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 66
    .line 67
    .line 68
    const v2, 0x7f13003b

    .line 69
    .line 70
    .line 71
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 72
    move-result-object v1

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0, v1}, Lkei;->a2(Ljava/lang/CharSequence;)V

    .line 76
    return v7

    .line 77
    .line 78
    :cond_4c
    iget-object v0, v4, Lfn6;->d:Lbgi;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 82
    move-result-object v0

    .line 83
    .line 84
    sget-object v8, Lcom/scribd/api/models/UserAccountInfo$a;->NONE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 85
    .line 86
    if-eqz v0, :cond_64

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getSubscriptionPromoState()Lcom/scribd/api/models/UserAccountInfo$a;

    .line 90
    move-result-object v8

    .line 91
    .line 92
    iget-object v9, v4, Lfn6;->d:Lbgi;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    invoke-static {v0}, Lbgi;->d(Lcom/scribd/api/models/UserAccountInfo;)I

    .line 99
    move-result v9

    .line 100
    goto :goto_65

    .line 101
    :cond_64
    move v9, v3

    .line 102
    .line 103
    :goto_65
    if-eqz v0, :cond_af

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 107
    move-result-object v10

    .line 108
    .line 109
    if-eqz v10, :cond_af

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 113
    move-result-object v10

    .line 114
    .line 115
    .line 116
    invoke-virtual {v10}, Lcom/scribd/api/models/MembershipInfo;->getCurrentPlan()Lcom/scribd/api/models/PaymentPlan;

    .line 117
    move-result-object v10

    .line 118
    .line 119
    if-eqz v10, :cond_af

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 123
    move-result-object v10

    .line 124
    .line 125
    .line 126
    invoke-virtual {v10}, Lcom/scribd/api/models/MembershipInfo;->getCurrentPlan()Lcom/scribd/api/models/PaymentPlan;

    .line 127
    move-result-object v10

    .line 128
    .line 129
    .line 130
    invoke-virtual {v10}, Lcom/scribd/api/models/PaymentPlan;->getPlanType()Ljava/lang/String;

    .line 131
    move-result-object v10

    .line 132
    .line 133
    if-eqz v10, :cond_af

    .line 134
    .line 135
    .line 136
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 137
    move-result-object v10

    .line 138
    .line 139
    .line 140
    invoke-virtual {v10}, Lcom/scribd/api/models/MembershipInfo;->getCurrentPlan()Lcom/scribd/api/models/PaymentPlan;

    .line 141
    move-result-object v10

    .line 142
    .line 143
    .line 144
    invoke-virtual {v10}, Lcom/scribd/api/models/PaymentPlan;->getPlanType()Ljava/lang/String;

    .line 145
    move-result-object v10

    .line 146
    .line 147
    const-string v11, "plus_v2"

    .line 148
    .line 149
    .line 150
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 151
    move-result v10

    .line 152
    .line 153
    if-nez v10, :cond_ad

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 157
    move-result-object v10

    .line 158
    .line 159
    .line 160
    invoke-virtual {v10}, Lcom/scribd/api/models/MembershipInfo;->getCurrentPlan()Lcom/scribd/api/models/PaymentPlan;

    .line 161
    move-result-object v10

    .line 162
    .line 163
    .line 164
    invoke-virtual {v10}, Lcom/scribd/api/models/PaymentPlan;->getPlanType()Ljava/lang/String;

    .line 165
    move-result-object v10

    .line 166
    .line 167
    const-string v11, "standard_v2"

    .line 168
    .line 169
    .line 170
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 171
    move-result v10

    .line 172
    .line 173
    if-eqz v10, :cond_af

    .line 174
    :cond_ad
    move v10, v7

    .line 175
    goto :goto_b0

    .line 176
    :cond_af
    move v10, v3

    .line 177
    .line 178
    :goto_b0
    const-string v13, "plus"

    .line 179
    .line 180
    move/from16 v16, v3

    .line 181
    .line 182
    .line 183
    const v7, 0x7f1303e1

    .line 184
    .line 185
    .line 186
    const v3, 0x7f13070f

    .line 187
    .line 188
    .line 189
    const v12, 0x7f13070b

    .line 190
    .line 191
    .line 192
    const v14, 0x7f130710

    .line 193
    .line 194
    const/16 v18, 0x0

    .line 195
    .line 196
    if-eqz v5, :cond_2ef

    .line 197
    .line 198
    iget-object v11, v5, Lng6;->c:Ldsj;

    .line 199
    .line 200
    instance-of v15, v11, Lmg6;

    .line 201
    .line 202
    if-eqz v15, :cond_14b

    .line 203
    .line 204
    check-cast v11, Lmg6;

    .line 205
    .line 206
    iget-object v7, v11, Lmg6;->k:Ljava/util/Set;

    .line 207
    .line 208
    sget-object v11, Ljg6;->b:Ljg6;

    .line 209
    .line 210
    .line 211
    invoke-interface {v7, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 212
    move-result v11

    .line 213
    .line 214
    if-eqz v11, :cond_115

    .line 215
    .line 216
    sget-object v11, Ljg6;->a:Ljg6;

    .line 217
    .line 218
    .line 219
    invoke-interface {v7, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 220
    move-result v11

    .line 221
    .line 222
    if-eqz v11, :cond_ed

    .line 223
    .line 224
    if-nez v10, :cond_ed

    .line 225
    .line 226
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 227
    .line 228
    .line 229
    const v7, 0x7f130705

    .line 230
    .line 231
    .line 232
    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 233
    move-result-object v18

    .line 234
    .line 235
    :cond_e9
    :goto_e9
    move-object/from16 v3, v18

    .line 236
    .line 237
    goto/16 :goto_411

    .line 238
    .line 239
    :cond_ed
    sget-object v11, Lcom/scribd/api/models/UserAccountInfo$a;->RESUBSCRIBE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 240
    .line 241
    if-eq v8, v11, :cond_10e

    .line 242
    .line 243
    sget-object v11, Ljg6;->c:Ljg6;

    .line 244
    .line 245
    .line 246
    invoke-interface {v7, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 247
    move-result v7

    .line 248
    .line 249
    if-eqz v7, :cond_fa

    .line 250
    goto :goto_10e

    .line 251
    .line 252
    :cond_fa
    iget-object v3, v4, Lfn6;->d:Lbgi;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v3}, Lbgi;->l()Z

    .line 256
    move-result v3

    .line 257
    .line 258
    iget-object v7, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 259
    .line 260
    if-eqz v3, :cond_109

    .line 261
    .line 262
    .line 263
    invoke-virtual {v7, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 264
    move-result-object v18

    .line 265
    goto :goto_e9

    .line 266
    .line 267
    .line 268
    :cond_109
    invoke-virtual {v7, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 269
    move-result-object v18

    .line 270
    goto :goto_e9

    .line 271
    .line 272
    :cond_10e
    :goto_10e
    iget-object v7, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 273
    .line 274
    .line 275
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 276
    move-result-object v18

    .line 277
    goto :goto_e9

    .line 278
    .line 279
    :cond_115
    sget-object v3, Ljg6;->e:Ljg6;

    .line 280
    .line 281
    .line 282
    invoke-interface {v7, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 283
    move-result v3

    .line 284
    .line 285
    if-eqz v3, :cond_137

    .line 286
    .line 287
    sget-object v3, Ljg6;->a:Ljg6;

    .line 288
    .line 289
    .line 290
    invoke-interface {v7, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 291
    move-result v3

    .line 292
    .line 293
    iget-object v7, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 294
    .line 295
    if-eqz v3, :cond_12f

    .line 296
    .line 297
    .line 298
    const v3, 0x7f130702

    .line 299
    .line 300
    .line 301
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 302
    move-result-object v18

    .line 303
    goto :goto_e9

    .line 304
    .line 305
    .line 306
    :cond_12f
    const v3, 0x7f130708

    .line 307
    .line 308
    .line 309
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 310
    move-result-object v18

    .line 311
    goto :goto_e9

    .line 312
    .line 313
    :cond_137
    iget-object v3, v4, Lfn6;->d:Lbgi;

    .line 314
    .line 315
    .line 316
    invoke-virtual {v3}, Lbgi;->l()Z

    .line 317
    move-result v3

    .line 318
    .line 319
    iget-object v7, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 320
    .line 321
    if-nez v3, :cond_146

    .line 322
    .line 323
    .line 324
    invoke-virtual {v7, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 325
    move-result-object v18

    .line 326
    goto :goto_e9

    .line 327
    .line 328
    .line 329
    :cond_146
    invoke-virtual {v7, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 330
    move-result-object v18

    .line 331
    goto :goto_e9

    .line 332
    .line 333
    :cond_14b
    iget-object v3, v4, Lfn6;->d:Lbgi;

    .line 334
    .line 335
    .line 336
    invoke-virtual {v3}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 337
    move-result-object v3

    .line 338
    .line 339
    if-eqz v3, :cond_158

    .line 340
    .line 341
    .line 342
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getCreditNextAccrualDate()I

    .line 343
    move-result v11

    .line 344
    goto :goto_15a

    .line 345
    .line 346
    :cond_158
    move/from16 v11, v16

    .line 347
    .line 348
    :goto_15a
    iget-object v12, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 349
    .line 350
    .line 351
    invoke-virtual {v12, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 352
    move-result-object v7

    .line 353
    .line 354
    iget-object v12, v5, Lng6;->c:Ldsj;

    .line 355
    .line 356
    instance-of v14, v12, Lkg6;

    .line 357
    .line 358
    if-eqz v14, :cond_1bb

    .line 359
    .line 360
    if-eqz v3, :cond_173

    .line 361
    .line 362
    .line 363
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 364
    move-result-object v11

    .line 365
    .line 366
    if-eqz v11, :cond_173

    .line 367
    .line 368
    .line 369
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 370
    move-result-object v3

    .line 371
    goto :goto_177

    .line 372
    .line 373
    .line 374
    :cond_173
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 375
    move-result-object v3

    .line 376
    .line 377
    :goto_177
    iget-object v11, v5, Lng6;->b:Lvmj;

    .line 378
    .line 379
    check-cast v11, Leg6;

    .line 380
    .line 381
    iget-object v11, v11, Leg6;->h:Ljg6;

    .line 382
    .line 383
    sget-object v12, Ljg6;->a:Ljg6;

    .line 384
    .line 385
    if-ne v11, v12, :cond_18d

    .line 386
    .line 387
    if-nez v10, :cond_18d

    .line 388
    .line 389
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 390
    .line 391
    .line 392
    const v11, 0x7f130703

    .line 393
    .line 394
    .line 395
    invoke-virtual {v3, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 396
    move-result-object v3

    .line 397
    goto :goto_19e

    .line 398
    .line 399
    :cond_18d
    iget-object v11, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 400
    .line 401
    .line 402
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 403
    move-result v12

    .line 404
    .line 405
    .line 406
    filled-new-array {v3, v7}, [Ljava/lang/Object;

    .line 407
    move-result-object v3

    .line 408
    .line 409
    .line 410
    const v14, 0x7f110050

    .line 411
    .line 412
    .line 413
    invoke-virtual {v11, v14, v12, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 414
    move-result-object v3

    .line 415
    .line 416
    .line 417
    :goto_19e
    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 418
    move-result v11

    .line 419
    .line 420
    if-ltz v11, :cond_411

    .line 421
    .line 422
    new-instance v12, Landroid/text/SpannableString;

    .line 423
    .line 424
    .line 425
    invoke-direct {v12, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 426
    .line 427
    new-instance v3, Landroid/text/style/UnderlineSpan;

    .line 428
    .line 429
    .line 430
    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    .line 431
    .line 432
    .line 433
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 434
    move-result v7

    .line 435
    add-int/2addr v7, v11

    .line 436
    .line 437
    const/16 v14, 0x21

    .line 438
    .line 439
    .line 440
    invoke-virtual {v12, v3, v11, v7, v14}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 441
    :goto_1b8
    move-object v3, v12

    .line 442
    .line 443
    goto/16 :goto_411

    .line 444
    .line 445
    :cond_1bb
    instance-of v12, v12, Llg6;

    .line 446
    .line 447
    if-eqz v12, :cond_289

    .line 448
    .line 449
    iget-boolean v12, v5, Lng6;->i:Z

    .line 450
    .line 451
    if-eqz v12, :cond_232

    .line 452
    .line 453
    if-lez v11, :cond_e9

    .line 454
    int-to-long v11, v11

    .line 455
    .line 456
    .line 457
    invoke-static {v11, v12}, Ljava/lang/Math;->toIntExact(J)I

    .line 458
    move-result v11

    .line 459
    .line 460
    .line 461
    invoke-static {v11}, Ltrh;->f(I)Ljava/lang/String;

    .line 462
    move-result-object v11

    .line 463
    .line 464
    .line 465
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 466
    move-result-object v12

    .line 467
    .line 468
    if-eqz v12, :cond_1ea

    .line 469
    .line 470
    .line 471
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 472
    move-result-object v12

    .line 473
    .line 474
    .line 475
    invoke-virtual {v12}, Lcom/scribd/api/models/MembershipInfo;->getCurrentPlan()Lcom/scribd/api/models/PaymentPlan;

    .line 476
    move-result-object v12

    .line 477
    .line 478
    if-eqz v12, :cond_1ea

    .line 479
    .line 480
    .line 481
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 482
    move-result-object v3

    .line 483
    .line 484
    .line 485
    invoke-virtual {v3}, Lcom/scribd/api/models/MembershipInfo;->getCurrentPlan()Lcom/scribd/api/models/PaymentPlan;

    .line 486
    move-result-object v3

    .line 487
    .line 488
    .line 489
    invoke-virtual {v3}, Lcom/scribd/api/models/PaymentPlan;->getCheckoutStore()Ljava/lang/String;

    .line 490
    move-result-object v18

    .line 491
    .line 492
    :cond_1ea
    move-object/from16 v3, v18

    .line 493
    .line 494
    sget-object v12, Lrz3;->b:Lrz3;

    .line 495
    .line 496
    const-string v12, "google_play"

    .line 497
    .line 498
    .line 499
    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 500
    move-result v12

    .line 501
    .line 502
    .line 503
    const v14, 0x7f130701

    .line 504
    .line 505
    .line 506
    const v15, 0x7f130700

    .line 507
    .line 508
    if-eqz v12, :cond_216

    .line 509
    .line 510
    .line 511
    invoke-static {}, Lcom/scribd/app/build/BuildConfig;->canUseGooglePlayBilling()Z

    .line 512
    move-result v3

    .line 513
    .line 514
    iget-object v12, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 515
    .line 516
    if-eqz v3, :cond_20d

    .line 517
    .line 518
    .line 519
    filled-new-array {v11}, [Ljava/lang/Object;

    .line 520
    move-result-object v3

    .line 521
    .line 522
    .line 523
    invoke-virtual {v12, v15, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 524
    move-result-object v3

    .line 525
    goto :goto_26d

    .line 526
    .line 527
    .line 528
    :cond_20d
    filled-new-array {v11}, [Ljava/lang/Object;

    .line 529
    move-result-object v3

    .line 530
    .line 531
    .line 532
    invoke-virtual {v12, v14, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 533
    move-result-object v3

    .line 534
    goto :goto_26d

    .line 535
    .line 536
    :cond_216
    const-string v12, "apple"

    .line 537
    .line 538
    .line 539
    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 540
    move-result v3

    .line 541
    .line 542
    iget-object v12, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 543
    .line 544
    if-eqz v3, :cond_229

    .line 545
    .line 546
    .line 547
    filled-new-array {v11}, [Ljava/lang/Object;

    .line 548
    move-result-object v3

    .line 549
    .line 550
    .line 551
    invoke-virtual {v12, v15, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 552
    move-result-object v3

    .line 553
    goto :goto_26d

    .line 554
    .line 555
    .line 556
    :cond_229
    filled-new-array {v11}, [Ljava/lang/Object;

    .line 557
    move-result-object v3

    .line 558
    .line 559
    .line 560
    invoke-virtual {v12, v14, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 561
    move-result-object v3

    .line 562
    goto :goto_26d

    .line 563
    .line 564
    :cond_232
    iget-object v3, v5, Lng6;->b:Lvmj;

    .line 565
    .line 566
    check-cast v3, Leg6;

    .line 567
    .line 568
    iget-object v3, v3, Leg6;->h:Ljg6;

    .line 569
    .line 570
    sget-object v12, Ljg6;->a:Ljg6;

    .line 571
    .line 572
    if-ne v3, v12, :cond_255

    .line 573
    .line 574
    if-lez v11, :cond_e9

    .line 575
    int-to-long v11, v11

    .line 576
    .line 577
    .line 578
    invoke-static {v11, v12}, Ljava/lang/Math;->toIntExact(J)I

    .line 579
    move-result v3

    .line 580
    .line 581
    .line 582
    invoke-static {v3}, Ltrh;->f(I)Ljava/lang/String;

    .line 583
    move-result-object v3

    .line 584
    .line 585
    iget-object v11, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 586
    .line 587
    .line 588
    const v12, 0x7f130704

    .line 589
    .line 590
    .line 591
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 592
    move-result-object v3

    .line 593
    .line 594
    .line 595
    invoke-virtual {v11, v12, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 596
    move-result-object v3

    .line 597
    goto :goto_26d

    .line 598
    .line 599
    :cond_255
    if-lez v11, :cond_e9

    .line 600
    int-to-long v11, v11

    .line 601
    .line 602
    .line 603
    invoke-static {v11, v12}, Ljava/lang/Math;->toIntExact(J)I

    .line 604
    move-result v3

    .line 605
    .line 606
    .line 607
    invoke-static {v3}, Ltrh;->f(I)Ljava/lang/String;

    .line 608
    move-result-object v3

    .line 609
    .line 610
    iget-object v11, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 611
    .line 612
    .line 613
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 614
    move-result-object v3

    .line 615
    .line 616
    .line 617
    const v12, 0x7f130713

    .line 618
    .line 619
    .line 620
    invoke-virtual {v11, v12, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 621
    move-result-object v3

    .line 622
    .line 623
    .line 624
    :goto_26d
    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 625
    move-result v11

    .line 626
    .line 627
    if-ltz v11, :cond_411

    .line 628
    .line 629
    new-instance v12, Landroid/text/SpannableString;

    .line 630
    .line 631
    .line 632
    invoke-direct {v12, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 633
    .line 634
    new-instance v3, Landroid/text/style/UnderlineSpan;

    .line 635
    .line 636
    .line 637
    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    .line 638
    .line 639
    .line 640
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 641
    move-result v7

    .line 642
    add-int/2addr v7, v11

    .line 643
    .line 644
    const/16 v14, 0x21

    .line 645
    .line 646
    .line 647
    invoke-virtual {v12, v3, v11, v7, v14}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 648
    .line 649
    goto/16 :goto_1b8

    .line 650
    .line 651
    :cond_289
    iget-object v3, v5, Lng6;->b:Lvmj;

    .line 652
    .line 653
    instance-of v7, v3, Leg6;

    .line 654
    .line 655
    if-eqz v7, :cond_2e4

    .line 656
    .line 657
    check-cast v3, Leg6;

    .line 658
    .line 659
    iget-object v3, v3, Leg6;->h:Ljg6;

    .line 660
    .line 661
    sget-object v7, Ljg6;->a:Ljg6;

    .line 662
    .line 663
    if-ne v3, v7, :cond_2a4

    .line 664
    .line 665
    if-nez v10, :cond_2a4

    .line 666
    .line 667
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 668
    .line 669
    .line 670
    const v7, 0x7f130b0e

    .line 671
    .line 672
    .line 673
    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 674
    move-result-object v18

    .line 675
    .line 676
    goto/16 :goto_e9

    .line 677
    .line 678
    :cond_2a4
    sget-object v7, Ljg6;->b:Ljg6;

    .line 679
    .line 680
    if-ne v3, v7, :cond_2c6

    .line 681
    .line 682
    sget-object v3, Lcom/scribd/api/models/UserAccountInfo$a;->RESUBSCRIBE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 683
    .line 684
    if-eq v8, v3, :cond_2b0

    .line 685
    .line 686
    iget-boolean v3, v5, Lng6;->i:Z

    .line 687
    .line 688
    if-eqz v3, :cond_2c6

    .line 689
    .line 690
    :cond_2b0
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 691
    .line 692
    .line 693
    const v11, 0x7f130994

    .line 694
    .line 695
    .line 696
    invoke-virtual {v3, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 697
    move-result-object v7

    .line 698
    .line 699
    .line 700
    filled-new-array {v7}, [Ljava/lang/Object;

    .line 701
    move-result-object v7

    .line 702
    .line 703
    .line 704
    const v11, 0x7f130709

    .line 705
    .line 706
    .line 707
    invoke-virtual {v3, v11, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 708
    move-result-object v18

    .line 709
    .line 710
    goto/16 :goto_e9

    .line 711
    .line 712
    :cond_2c6
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 713
    .line 714
    if-lez v9, :cond_2db

    .line 715
    .line 716
    .line 717
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 718
    move-result-object v7

    .line 719
    .line 720
    .line 721
    filled-new-array {v7}, [Ljava/lang/Object;

    .line 722
    move-result-object v7

    .line 723
    .line 724
    .line 725
    const v11, 0x7f110076

    .line 726
    .line 727
    .line 728
    invoke-virtual {v3, v11, v9, v7}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 729
    move-result-object v18

    .line 730
    .line 731
    goto/16 :goto_e9

    .line 732
    .line 733
    .line 734
    :cond_2db
    const v7, 0x7f1303c0

    .line 735
    .line 736
    .line 737
    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 738
    move-result-object v18

    .line 739
    .line 740
    goto/16 :goto_e9

    .line 741
    .line 742
    :cond_2e4
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 743
    .line 744
    .line 745
    const v7, 0x7f13070d

    .line 746
    .line 747
    .line 748
    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 749
    move-result-object v18

    .line 750
    .line 751
    goto/16 :goto_e9

    .line 752
    .line 753
    .line 754
    :cond_2ef
    const v11, 0x7f130994

    .line 755
    .line 756
    iget v15, v4, Lfn6;->e:I

    .line 757
    const/4 v11, 0x3

    .line 758
    .line 759
    if-ne v15, v11, :cond_326

    .line 760
    .line 761
    iget-object v3, v4, Lfn6;->d:Lbgi;

    .line 762
    .line 763
    .line 764
    invoke-virtual {v3}, Lbgi;->h()Z

    .line 765
    move-result v3

    .line 766
    .line 767
    iget-object v7, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 768
    .line 769
    if-eqz v3, :cond_30a

    .line 770
    .line 771
    .line 772
    const v3, 0x7f130b0e

    .line 773
    .line 774
    .line 775
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 776
    move-result-object v18

    .line 777
    .line 778
    goto/16 :goto_e9

    .line 779
    .line 780
    :cond_30a
    if-lez v9, :cond_31d

    .line 781
    .line 782
    .line 783
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 784
    move-result-object v3

    .line 785
    .line 786
    .line 787
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 788
    move-result-object v3

    .line 789
    .line 790
    .line 791
    const v11, 0x7f110076

    .line 792
    .line 793
    .line 794
    invoke-virtual {v7, v11, v9, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 795
    move-result-object v18

    .line 796
    .line 797
    goto/16 :goto_e9

    .line 798
    .line 799
    .line 800
    :cond_31d
    const v3, 0x7f1303c0

    .line 801
    .line 802
    .line 803
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 804
    move-result-object v18

    .line 805
    .line 806
    goto/16 :goto_e9

    .line 807
    .line 808
    :cond_326
    iget-object v11, v2, Lscf;->d0:Ljava/lang/String;

    .line 809
    .line 810
    .line 811
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 812
    move-result v11

    .line 813
    .line 814
    if-eqz v11, :cond_3db

    .line 815
    .line 816
    iget-object v11, v4, Lfn6;->d:Lbgi;

    .line 817
    .line 818
    .line 819
    invoke-virtual {v11}, Lbgi;->l()Z

    .line 820
    move-result v11

    .line 821
    .line 822
    iget-object v15, v4, Lfn6;->d:Lbgi;

    .line 823
    .line 824
    if-nez v11, :cond_34e

    .line 825
    .line 826
    .line 827
    invoke-virtual {v15}, Lbgi;->g()Lcom/scribd/api/models/UserAccountInfo$a;

    .line 828
    move-result-object v7

    .line 829
    .line 830
    sget-object v11, Lcom/scribd/api/models/UserAccountInfo$a;->RESUBSCRIBE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 831
    .line 832
    iget-object v14, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 833
    .line 834
    if-ne v7, v11, :cond_348

    .line 835
    .line 836
    .line 837
    invoke-virtual {v14, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 838
    move-result-object v18

    .line 839
    .line 840
    goto/16 :goto_e9

    .line 841
    .line 842
    .line 843
    :cond_348
    invoke-virtual {v14, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 844
    move-result-object v18

    .line 845
    .line 846
    goto/16 :goto_e9

    .line 847
    .line 848
    .line 849
    :cond_34e
    invoke-virtual {v15}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 850
    move-result-object v3

    .line 851
    .line 852
    if-eqz v3, :cond_3d4

    .line 853
    .line 854
    .line 855
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 856
    move-result-object v11

    .line 857
    .line 858
    if-eqz v11, :cond_3d4

    .line 859
    .line 860
    .line 861
    invoke-virtual {v11}, Lcom/scribd/api/models/MembershipInfo;->getPlanType()Ljava/lang/String;

    .line 862
    move-result-object v12

    .line 863
    .line 864
    .line 865
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 866
    move-result v12

    .line 867
    .line 868
    if-eqz v12, :cond_3c0

    .line 869
    .line 870
    .line 871
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 872
    move-result-object v11

    .line 873
    .line 874
    .line 875
    invoke-virtual {v3}, Lcom/scribd/api/models/UserAccountInfo;->getCreditNextAccrualDate()I

    .line 876
    move-result v3

    .line 877
    .line 878
    iget-object v12, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 879
    .line 880
    .line 881
    invoke-virtual {v12, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 882
    move-result-object v7

    .line 883
    .line 884
    if-eqz v11, :cond_38c

    .line 885
    .line 886
    .line 887
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 888
    move-result v12

    .line 889
    .line 890
    if-lez v12, :cond_38c

    .line 891
    .line 892
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 893
    .line 894
    .line 895
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 896
    move-result v12

    .line 897
    .line 898
    .line 899
    filled-new-array {v11, v7}, [Ljava/lang/Object;

    .line 900
    move-result-object v11

    .line 901
    .line 902
    .line 903
    const v14, 0x7f110050

    .line 904
    .line 905
    .line 906
    invoke-virtual {v3, v14, v12, v11}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 907
    move-result-object v3

    .line 908
    goto :goto_3a4

    .line 909
    .line 910
    :cond_38c
    if-lez v3, :cond_e9

    .line 911
    int-to-long v11, v3

    .line 912
    .line 913
    .line 914
    invoke-static {v11, v12}, Ljava/lang/Math;->toIntExact(J)I

    .line 915
    move-result v3

    .line 916
    .line 917
    .line 918
    invoke-static {v3}, Ltrh;->f(I)Ljava/lang/String;

    .line 919
    move-result-object v3

    .line 920
    .line 921
    iget-object v11, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 922
    .line 923
    .line 924
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 925
    move-result-object v3

    .line 926
    .line 927
    .line 928
    const v12, 0x7f130713

    .line 929
    .line 930
    .line 931
    invoke-virtual {v11, v12, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 932
    move-result-object v3

    .line 933
    .line 934
    .line 935
    :goto_3a4
    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 936
    move-result v11

    .line 937
    .line 938
    if-ltz v11, :cond_411

    .line 939
    .line 940
    new-instance v12, Landroid/text/SpannableString;

    .line 941
    .line 942
    .line 943
    invoke-direct {v12, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 944
    .line 945
    new-instance v3, Landroid/text/style/UnderlineSpan;

    .line 946
    .line 947
    .line 948
    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    .line 949
    .line 950
    .line 951
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 952
    move-result v7

    .line 953
    add-int/2addr v7, v11

    .line 954
    .line 955
    const/16 v14, 0x21

    .line 956
    .line 957
    .line 958
    invoke-virtual {v12, v3, v11, v7, v14}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 959
    .line 960
    goto/16 :goto_1b8

    .line 961
    .line 962
    :cond_3c0
    const-string v3, "standard"

    .line 963
    .line 964
    .line 965
    invoke-virtual {v11}, Lcom/scribd/api/models/MembershipInfo;->getPlanType()Ljava/lang/String;

    .line 966
    move-result-object v7

    .line 967
    .line 968
    .line 969
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 970
    move-result v3

    .line 971
    .line 972
    if-eqz v3, :cond_3d4

    .line 973
    .line 974
    iget-object v3, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 975
    .line 976
    .line 977
    invoke-virtual {v3, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 978
    move-result-object v18

    .line 979
    .line 980
    goto/16 :goto_e9

    .line 981
    .line 982
    :cond_3d4
    const-string v3, "DocumentViewOverlayPresenter"

    .line 983
    .line 984
    const-string v7, "PMP User with null info that shouldn\'t be null. Falling back to trial copy"

    .line 985
    .line 986
    .line 987
    invoke-static {v3, v7}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    .line 989
    :cond_3db
    iget-object v3, v4, Lfn6;->d:Lbgi;

    .line 990
    .line 991
    .line 992
    invoke-virtual {v3}, Lbgi;->g()Lcom/scribd/api/models/UserAccountInfo$a;

    .line 993
    move-result-object v3

    .line 994
    .line 995
    sget-object v7, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 996
    .line 997
    sget-object v11, Lcom/scribd/api/models/UserAccountInfo$a;->RESUBSCRIBE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 998
    const/4 v12, -0x1

    .line 999
    .line 1000
    if-ne v3, v11, :cond_3ec

    .line 1001
    .line 1002
    .line 1003
    const v11, 0x7f130994

    .line 1004
    goto :goto_3f5

    .line 1005
    .line 1006
    :cond_3ec
    sget-object v11, Lcom/scribd/api/models/UserAccountInfo$a;->SUBSCRIPTION_PAUSED:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 1007
    .line 1008
    if-ne v3, v11, :cond_3f4

    .line 1009
    .line 1010
    .line 1011
    const v11, 0x7f130b43

    .line 1012
    goto :goto_3f5

    .line 1013
    :cond_3f4
    move v11, v12

    .line 1014
    .line 1015
    :goto_3f5
    if-ne v11, v12, :cond_400

    .line 1016
    .line 1017
    .line 1018
    const v3, 0x7f13070d

    .line 1019
    .line 1020
    .line 1021
    invoke-virtual {v7, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1022
    move-result-object v18

    .line 1023
    .line 1024
    goto/16 :goto_e9

    .line 1025
    .line 1026
    .line 1027
    :cond_400
    invoke-virtual {v7, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1028
    move-result-object v3

    .line 1029
    .line 1030
    .line 1031
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 1032
    move-result-object v3

    .line 1033
    .line 1034
    .line 1035
    const v11, 0x7f130709

    .line 1036
    .line 1037
    .line 1038
    invoke-virtual {v7, v11, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 1039
    move-result-object v18

    .line 1040
    .line 1041
    goto/16 :goto_e9

    .line 1042
    .line 1043
    :cond_411
    :goto_411
    iget-object v7, v4, Lfn6;->b:Lkei;

    .line 1044
    .line 1045
    .line 1046
    invoke-virtual {v7, v3}, Lkei;->a2(Ljava/lang/CharSequence;)V

    .line 1047
    .line 1048
    .line 1049
    invoke-virtual {v2}, Lscf;->s()Z

    .line 1050
    move-result v3

    .line 1051
    .line 1052
    if-eqz v3, :cond_420

    .line 1053
    .line 1054
    .line 1055
    const v2, 0x7f130b2d

    .line 1056
    goto :goto_42d

    .line 1057
    .line 1058
    .line 1059
    :cond_420
    invoke-virtual {v2}, Lscf;->w()Z

    .line 1060
    move-result v2

    .line 1061
    .line 1062
    if-eqz v2, :cond_42a

    .line 1063
    .line 1064
    .line 1065
    const v2, 0x7f130b36

    .line 1066
    goto :goto_42d

    .line 1067
    .line 1068
    .line 1069
    :cond_42a
    const v2, 0x7f130b3f

    .line 1070
    .line 1071
    .line 1072
    :goto_42d
    const v3, 0x7f130593

    .line 1073
    .line 1074
    .line 1075
    const v7, 0x7f110026

    .line 1076
    .line 1077
    if-eqz v5, :cond_5bf

    .line 1078
    .line 1079
    iget-object v0, v5, Lng6;->c:Ldsj;

    .line 1080
    .line 1081
    sget-object v11, Lkg6;->k:Lkg6;

    .line 1082
    .line 1083
    .line 1084
    const v12, 0x7f13003d

    .line 1085
    .line 1086
    if-ne v0, v11, :cond_470

    .line 1087
    .line 1088
    iget-object v0, v5, Lng6;->b:Lvmj;

    .line 1089
    .line 1090
    check-cast v0, Leg6;

    .line 1091
    .line 1092
    iget-object v0, v0, Leg6;->h:Ljg6;

    .line 1093
    .line 1094
    sget-object v3, Ljg6;->a:Ljg6;

    .line 1095
    .line 1096
    if-ne v0, v3, :cond_451

    .line 1097
    .line 1098
    if-nez v10, :cond_451

    .line 1099
    .line 1100
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1101
    .line 1102
    .line 1103
    invoke-virtual {v0, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1104
    move-result-object v0

    .line 1105
    goto :goto_465

    .line 1106
    .line 1107
    :cond_451
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1108
    .line 1109
    .line 1110
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1111
    move-result-object v0

    .line 1112
    .line 1113
    iget-object v2, v4, Lfn6;->b:Lkei;

    .line 1114
    .line 1115
    iget-object v2, v2, Lkei;->e:Landroid/widget/TextView;

    .line 1116
    .line 1117
    new-instance v3, Len6;

    .line 1118
    .line 1119
    move/from16 v5, v16

    .line 1120
    .line 1121
    .line 1122
    invoke-direct {v3, v1, v5}, Len6;-><init>(Lcom/scribd/app/viewer/DocumentViewActivity;I)V

    .line 1123
    .line 1124
    .line 1125
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1126
    .line 1127
    :goto_465
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1128
    .line 1129
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1130
    const/4 v2, 0x1

    .line 1131
    .line 1132
    .line 1133
    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 1134
    :goto_46d
    move v5, v2

    .line 1135
    .line 1136
    goto/16 :goto_5b6

    .line 1137
    .line 1138
    :cond_470
    sget-object v1, Llg6;->k:Llg6;

    .line 1139
    .line 1140
    if-ne v0, v1, :cond_4b8

    .line 1141
    .line 1142
    iget-object v0, v5, Lng6;->b:Lvmj;

    .line 1143
    .line 1144
    check-cast v0, Leg6;

    .line 1145
    .line 1146
    iget-object v0, v0, Leg6;->h:Ljg6;

    .line 1147
    .line 1148
    sget-object v1, Ljg6;->a:Ljg6;

    .line 1149
    .line 1150
    if-ne v0, v1, :cond_48d

    .line 1151
    .line 1152
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1153
    .line 1154
    .line 1155
    invoke-virtual {v0, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1156
    move-result-object v0

    .line 1157
    .line 1158
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1159
    .line 1160
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1161
    const/4 v2, 0x1

    .line 1162
    .line 1163
    .line 1164
    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 1165
    goto :goto_46d

    .line 1166
    :cond_48d
    const/4 v2, 0x1

    .line 1167
    .line 1168
    iget-boolean v1, v5, Lng6;->i:Z

    .line 1169
    .line 1170
    if-nez v1, :cond_4a7

    .line 1171
    .line 1172
    sget-object v1, Ljg6;->b:Ljg6;

    .line 1173
    .line 1174
    if-ne v0, v1, :cond_4a7

    .line 1175
    .line 1176
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1177
    .line 1178
    .line 1179
    const v1, 0x7f130b4e

    .line 1180
    .line 1181
    .line 1182
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1183
    move-result-object v0

    .line 1184
    .line 1185
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1186
    .line 1187
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1188
    .line 1189
    .line 1190
    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 1191
    goto :goto_46d

    .line 1192
    .line 1193
    :cond_4a7
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1194
    .line 1195
    .line 1196
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1197
    move-result-object v0

    .line 1198
    .line 1199
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1200
    .line 1201
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1202
    const/4 v5, 0x0

    .line 1203
    .line 1204
    .line 1205
    invoke-virtual {v1, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 1206
    const/4 v5, 0x1

    .line 1207
    .line 1208
    goto/16 :goto_5b6

    .line 1209
    .line 1210
    :cond_4b8
    instance-of v1, v0, Lmg6;

    .line 1211
    .line 1212
    .line 1213
    const v3, 0x7f130b42

    .line 1214
    .line 1215
    .line 1216
    const v11, 0x7f130993

    .line 1217
    .line 1218
    .line 1219
    const v12, 0x7f130005

    .line 1220
    .line 1221
    if-eqz v1, :cond_556

    .line 1222
    .line 1223
    check-cast v0, Lmg6;

    .line 1224
    .line 1225
    iget-object v0, v0, Lmg6;->k:Ljava/util/Set;

    .line 1226
    .line 1227
    sget-object v1, Ljg6;->b:Ljg6;

    .line 1228
    .line 1229
    .line 1230
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1231
    move-result v1

    .line 1232
    .line 1233
    if-eqz v1, :cond_508

    .line 1234
    .line 1235
    sget-object v1, Lcom/scribd/api/models/UserAccountInfo$a;->RESUBSCRIBE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 1236
    .line 1237
    if-eq v8, v1, :cond_501

    .line 1238
    .line 1239
    sget-object v1, Ljg6;->c:Ljg6;

    .line 1240
    .line 1241
    .line 1242
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1243
    move-result v0

    .line 1244
    .line 1245
    if-eqz v0, :cond_4de

    .line 1246
    goto :goto_501

    .line 1247
    .line 1248
    :cond_4de
    iget-object v0, v4, Lfn6;->d:Lbgi;

    .line 1249
    .line 1250
    .line 1251
    invoke-virtual {v0}, Lbgi;->l()Z

    .line 1252
    move-result v0

    .line 1253
    .line 1254
    iget-object v1, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1255
    .line 1256
    if-eqz v0, :cond_4ed

    .line 1257
    .line 1258
    .line 1259
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1260
    move-result-object v0

    .line 1261
    goto :goto_54c

    .line 1262
    .line 1263
    :cond_4ed
    if-lez v9, :cond_4fc

    .line 1264
    .line 1265
    .line 1266
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1267
    move-result-object v0

    .line 1268
    .line 1269
    .line 1270
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 1271
    move-result-object v0

    .line 1272
    .line 1273
    .line 1274
    invoke-virtual {v1, v7, v9, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 1275
    move-result-object v0

    .line 1276
    goto :goto_54c

    .line 1277
    .line 1278
    .line 1279
    :cond_4fc
    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1280
    move-result-object v0

    .line 1281
    goto :goto_54c

    .line 1282
    .line 1283
    :cond_501
    :goto_501
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1284
    .line 1285
    .line 1286
    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1287
    move-result-object v0

    .line 1288
    goto :goto_54c

    .line 1289
    .line 1290
    :cond_508
    sget-object v1, Ljg6;->a:Ljg6;

    .line 1291
    .line 1292
    .line 1293
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1294
    move-result v1

    .line 1295
    .line 1296
    if-eqz v1, :cond_519

    .line 1297
    .line 1298
    if-nez v10, :cond_519

    .line 1299
    .line 1300
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1301
    .line 1302
    .line 1303
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1304
    move-result-object v0

    .line 1305
    goto :goto_54c

    .line 1306
    .line 1307
    :cond_519
    sget-object v1, Ljg6;->e:Ljg6;

    .line 1308
    .line 1309
    .line 1310
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1311
    move-result v0

    .line 1312
    .line 1313
    if-eqz v0, :cond_528

    .line 1314
    .line 1315
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1316
    .line 1317
    .line 1318
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1319
    move-result-object v0

    .line 1320
    goto :goto_54c

    .line 1321
    .line 1322
    :cond_528
    if-lez v9, :cond_539

    .line 1323
    .line 1324
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1325
    .line 1326
    .line 1327
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1328
    move-result-object v1

    .line 1329
    .line 1330
    .line 1331
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 1332
    move-result-object v1

    .line 1333
    .line 1334
    .line 1335
    invoke-virtual {v0, v7, v9, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 1336
    move-result-object v0

    .line 1337
    goto :goto_54c

    .line 1338
    .line 1339
    :cond_539
    iget-object v0, v4, Lfn6;->d:Lbgi;

    .line 1340
    .line 1341
    .line 1342
    invoke-virtual {v0}, Lbgi;->k()Z

    .line 1343
    move-result v0

    .line 1344
    .line 1345
    iget-object v1, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1346
    .line 1347
    if-eqz v0, :cond_548

    .line 1348
    .line 1349
    .line 1350
    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1351
    move-result-object v0

    .line 1352
    goto :goto_54c

    .line 1353
    .line 1354
    .line 1355
    :cond_548
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1356
    move-result-object v0

    .line 1357
    .line 1358
    :goto_54c
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1359
    .line 1360
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1361
    const/4 v2, 0x1

    .line 1362
    .line 1363
    .line 1364
    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 1365
    .line 1366
    goto/16 :goto_46d

    .line 1367
    .line 1368
    :cond_556
    iget-object v0, v5, Lng6;->b:Lvmj;

    .line 1369
    .line 1370
    instance-of v1, v0, Leg6;

    .line 1371
    .line 1372
    .line 1373
    const v2, 0x7f130042

    .line 1374
    .line 1375
    if-eqz v1, :cond_5a8

    .line 1376
    .line 1377
    check-cast v0, Leg6;

    .line 1378
    .line 1379
    iget-object v0, v0, Leg6;->h:Ljg6;

    .line 1380
    .line 1381
    sget-object v1, Ljg6;->a:Ljg6;

    .line 1382
    .line 1383
    if-ne v0, v1, :cond_570

    .line 1384
    .line 1385
    if-nez v10, :cond_570

    .line 1386
    .line 1387
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1388
    .line 1389
    .line 1390
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1391
    move-result-object v0

    .line 1392
    goto :goto_5ae

    .line 1393
    .line 1394
    :cond_570
    sget-object v1, Ljg6;->b:Ljg6;

    .line 1395
    .line 1396
    if-ne v0, v1, :cond_583

    .line 1397
    .line 1398
    sget-object v0, Lcom/scribd/api/models/UserAccountInfo$a;->RESUBSCRIBE:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 1399
    .line 1400
    if-eq v8, v0, :cond_57c

    .line 1401
    .line 1402
    iget-boolean v0, v5, Lng6;->i:Z

    .line 1403
    .line 1404
    if-eqz v0, :cond_583

    .line 1405
    .line 1406
    :cond_57c
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1407
    .line 1408
    .line 1409
    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1410
    move-result-object v0

    .line 1411
    goto :goto_5ae

    .line 1412
    .line 1413
    :cond_583
    if-lez v9, :cond_594

    .line 1414
    .line 1415
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1416
    .line 1417
    .line 1418
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1419
    move-result-object v1

    .line 1420
    .line 1421
    .line 1422
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 1423
    move-result-object v1

    .line 1424
    .line 1425
    .line 1426
    invoke-virtual {v0, v7, v9, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 1427
    move-result-object v0

    .line 1428
    goto :goto_5ae

    .line 1429
    .line 1430
    :cond_594
    iget-object v0, v4, Lfn6;->d:Lbgi;

    .line 1431
    .line 1432
    .line 1433
    invoke-virtual {v0}, Lbgi;->k()Z

    .line 1434
    move-result v0

    .line 1435
    .line 1436
    iget-object v1, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1437
    .line 1438
    if-eqz v0, :cond_5a3

    .line 1439
    .line 1440
    .line 1441
    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1442
    move-result-object v0

    .line 1443
    goto :goto_5ae

    .line 1444
    .line 1445
    .line 1446
    :cond_5a3
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1447
    move-result-object v0

    .line 1448
    goto :goto_5ae

    .line 1449
    .line 1450
    :cond_5a8
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1451
    .line 1452
    .line 1453
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1454
    move-result-object v0

    .line 1455
    .line 1456
    :goto_5ae
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1457
    .line 1458
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1459
    const/4 v5, 0x1

    .line 1460
    .line 1461
    .line 1462
    invoke-virtual {v1, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 1463
    .line 1464
    :goto_5b6
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1465
    .line 1466
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1467
    .line 1468
    .line 1469
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1470
    .line 1471
    goto/16 :goto_68b

    .line 1472
    :cond_5bf
    const/4 v5, 0x1

    .line 1473
    .line 1474
    iget v10, v4, Lfn6;->e:I

    .line 1475
    .line 1476
    if-ne v10, v5, :cond_61d

    .line 1477
    .line 1478
    iget-object v5, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1479
    .line 1480
    .line 1481
    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1482
    move-result-object v2

    .line 1483
    .line 1484
    if-eqz v0, :cond_614

    .line 1485
    .line 1486
    .line 1487
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 1488
    move-result-object v5

    .line 1489
    .line 1490
    if-eqz v5, :cond_614

    .line 1491
    .line 1492
    .line 1493
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getMembershipInfo()Lcom/scribd/api/models/MembershipInfo;

    .line 1494
    move-result-object v5

    .line 1495
    .line 1496
    .line 1497
    invoke-virtual {v5}, Lcom/scribd/api/models/MembershipInfo;->getPlanType()Ljava/lang/String;

    .line 1498
    move-result-object v5

    .line 1499
    .line 1500
    .line 1501
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1502
    move-result v5

    .line 1503
    .line 1504
    if-eqz v5, :cond_614

    .line 1505
    .line 1506
    .line 1507
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 1508
    move-result-object v5

    .line 1509
    .line 1510
    if-eqz v5, :cond_605

    .line 1511
    .line 1512
    .line 1513
    invoke-virtual {v0}, Lcom/scribd/api/models/UserAccountInfo;->getUnlockBalance()Ljava/lang/Integer;

    .line 1514
    move-result-object v0

    .line 1515
    .line 1516
    .line 1517
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 1518
    move-result v0

    .line 1519
    .line 1520
    if-lez v0, :cond_605

    .line 1521
    .line 1522
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 1523
    .line 1524
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 1525
    const/4 v5, 0x1

    .line 1526
    .line 1527
    .line 1528
    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 1529
    .line 1530
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 1531
    .line 1532
    iget-object v0, v0, Lkei;->e:Landroid/widget/TextView;

    .line 1533
    .line 1534
    new-instance v3, Len6;

    .line 1535
    .line 1536
    .line 1537
    invoke-direct {v3, v1, v5}, Len6;-><init>(Lcom/scribd/app/viewer/DocumentViewActivity;I)V

    .line 1538
    .line 1539
    .line 1540
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1541
    goto :goto_627

    .line 1542
    .line 1543
    :cond_605
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1544
    .line 1545
    .line 1546
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1547
    move-result-object v2

    .line 1548
    .line 1549
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 1550
    .line 1551
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 1552
    const/4 v5, 0x0

    .line 1553
    .line 1554
    .line 1555
    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 1556
    goto :goto_627

    .line 1557
    .line 1558
    :cond_614
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 1559
    .line 1560
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 1561
    const/4 v5, 0x1

    .line 1562
    .line 1563
    .line 1564
    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 1565
    goto :goto_627

    .line 1566
    .line 1567
    :cond_61d
    iget-object v0, v4, Lfn6;->d:Lbgi;

    .line 1568
    .line 1569
    .line 1570
    invoke-virtual {v0}, Lbgi;->k()Z

    .line 1571
    move-result v0

    .line 1572
    .line 1573
    .line 1574
    invoke-static {v9, v8, v0}, Lo0i;->a(ILcom/scribd/api/models/UserAccountInfo$a;Z)Ljava/lang/String;

    .line 1575
    move-result-object v2

    .line 1576
    .line 1577
    :goto_627
    iget-boolean v0, v4, Lfn6;->f:Z

    .line 1578
    .line 1579
    if-eqz v0, :cond_663

    .line 1580
    .line 1581
    sget-object v0, Lcr1;->k:Lv85;

    .line 1582
    .line 1583
    iget-object v0, v0, Lv85;->D0:Ldagger/internal/Provider;

    .line 1584
    .line 1585
    .line 1586
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 1587
    move-result-object v0

    .line 1588
    .line 1589
    check-cast v0, Lt7i;

    .line 1590
    .line 1591
    iget-object v0, v0, Lt7i;->b:Lu7i;

    .line 1592
    .line 1593
    iget-object v0, v0, Ln5;->b:Ljava/lang/Object;

    .line 1594
    .line 1595
    check-cast v0, Landroid/content/SharedPreferences;

    .line 1596
    .line 1597
    const-string v1, "ugc_documents_read_count"

    .line 1598
    const/4 v5, 0x0

    .line 1599
    .line 1600
    .line 1601
    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1602
    move-result v0

    .line 1603
    .line 1604
    iget-object v1, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1605
    .line 1606
    .line 1607
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1608
    move-result-object v0

    .line 1609
    .line 1610
    const/16 v17, 0x3

    .line 1611
    .line 1612
    .line 1613
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1614
    move-result-object v3

    .line 1615
    .line 1616
    .line 1617
    filled-new-array {v0, v3}, [Ljava/lang/Object;

    .line 1618
    move-result-object v0

    .line 1619
    .line 1620
    .line 1621
    const v3, 0x7f130b0d

    .line 1622
    .line 1623
    .line 1624
    invoke-virtual {v1, v3, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 1625
    move-result-object v0

    .line 1626
    .line 1627
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1628
    .line 1629
    iget-object v1, v1, Lkei;->f:Landroid/widget/TextView;

    .line 1630
    .line 1631
    .line 1632
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1633
    .line 1634
    .line 1635
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1636
    .line 1637
    :cond_663
    sget-object v0, Lcom/scribd/api/models/UserAccountInfo$a;->GENERIC_UPSELL:Lcom/scribd/api/models/UserAccountInfo$a;

    .line 1638
    .line 1639
    if-ne v8, v0, :cond_684

    .line 1640
    .line 1641
    iget v0, v4, Lfn6;->e:I

    .line 1642
    const/4 v11, 0x3

    .line 1643
    .line 1644
    if-eq v0, v11, :cond_684

    .line 1645
    .line 1646
    if-lez v9, :cond_684

    .line 1647
    .line 1648
    iget-object v0, v4, Lfn6;->g:Landroid/content/res/Resources;

    .line 1649
    .line 1650
    .line 1651
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1652
    move-result-object v1

    .line 1653
    .line 1654
    .line 1655
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 1656
    move-result-object v1

    .line 1657
    .line 1658
    .line 1659
    invoke-virtual {v0, v7, v9, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 1660
    move-result-object v0

    .line 1661
    .line 1662
    iget-object v1, v4, Lfn6;->b:Lkei;

    .line 1663
    .line 1664
    iget-object v1, v1, Lkei;->d:Lcomponent/Button;

    .line 1665
    .line 1666
    .line 1667
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1668
    goto :goto_68b

    .line 1669
    .line 1670
    :cond_684
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 1671
    .line 1672
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 1673
    .line 1674
    .line 1675
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1676
    .line 1677
    :goto_68b
    iget-object v0, v4, Lfn6;->b:Lkei;

    .line 1678
    .line 1679
    iget-object v0, v0, Lkei;->d:Lcomponent/Button;

    .line 1680
    .line 1681
    .line 1682
    invoke-virtual {v0, v6}, Lcomponent/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1683
    const/4 v2, 0x1

    .line 1684
    return v2

    .line 1685
    .line 1686
    :cond_694
    move/from16 v16, v3

    .line 1687
    return v16
.end method

.method public abstract E()V
.end method

.method public final F(Lsv7;)Z
    .registers 10

    .line 1
    .line 2
    sget-object v0, Lbgi;->B:Lbgi;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lbgi;->k()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_81

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x1

    .line 14
    .line 15
    if-eqz v0, :cond_38

    .line 16
    .line 17
    if-eq v0, v1, :cond_35

    .line 18
    const/4 v2, 0x2

    .line 19
    .line 20
    if-eq v0, v2, :cond_32

    .line 21
    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v2, "feature "

    .line 25
    .line 26
    .line 27
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 31
    move-result-object v2

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    const-string v2, " not supported"

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    move-result-object v0

    .line 44
    .line 45
    const-string v2, "DocumentViewFragment"

    .line 46
    .line 47
    .line 48
    invoke-static {v2, v0}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const/4 v0, 0x0

    .line 50
    goto :goto_3a

    .line 51
    .line 52
    :cond_32
    sget-object v0, Lr9;->f:Lr9;

    .line 53
    goto :goto_3a

    .line 54
    .line 55
    :cond_35
    sget-object v0, Lr9;->j:Lr9;

    .line 56
    goto :goto_3a

    .line 57
    .line 58
    :cond_38
    sget-object v0, Lr9;->i:Lr9;

    .line 59
    .line 60
    :goto_3a
    new-instance v2, Lfl4;

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 64
    move-result-object v3

    .line 65
    .line 66
    sget-object v4, Loa;->r:Loa;

    .line 67
    .line 68
    .line 69
    invoke-direct {v2, v3, v4}, Lfl4;-><init>(Landroid/content/Context;Loa;)V

    .line 70
    .line 71
    iput-object v0, v2, Lfl4;->e:Ljava/lang/Object;

    .line 72
    .line 73
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v0}, Lscf;->k()I

    .line 77
    move-result v0

    .line 78
    .line 79
    .line 80
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    move-result-object v0

    .line 82
    .line 83
    iput-object v0, v2, Lfl4;->g:Ljava/lang/Object;

    .line 84
    .line 85
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 86
    .line 87
    iput-object v0, v2, Lfl4;->f:Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v2}, Lfl4;->k()V

    .line 91
    .line 92
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Lscf;->u()Z

    .line 96
    move-result v0

    .line 97
    .line 98
    .line 99
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 100
    move-result-object v3

    .line 101
    .line 102
    iget p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 103
    .line 104
    .line 105
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 106
    move-result-object v5

    .line 107
    .line 108
    const-string v6, "feature"

    .line 109
    .line 110
    const-string v2, "is_book"

    .line 111
    .line 112
    const-string v4, "doc_id"

    .line 113
    move-object v7, p1

    .line 114
    .line 115
    .line 116
    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    .line 117
    move-result-object p0

    .line 118
    .line 119
    .line 120
    invoke-static {p0}, Ly5b;->u([Ljava/lang/Object;)Ljava/util/HashMap;

    .line 121
    move-result-object p0

    .line 122
    .line 123
    sget-object p1, Lsaf;->d:Lgx8;

    .line 124
    .line 125
    const-string p1, "ANNOTATIONS_LOGIN_REQUIRED"

    .line 126
    .line 127
    .line 128
    invoke-static {p1, p0}, Lq26;->D(Ljava/lang/String;Ljava/util/Map;)V

    .line 129
    return v1

    .line 130
    :cond_81
    const/4 p0, 0x0

    .line 131
    return p0
.end method

.method public G()V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_9

    .line 9
    goto :goto_11

    .line 10
    .line 11
    :cond_9
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 15
    move-result v0

    .line 16
    .line 17
    if-eqz v0, :cond_28

    .line 18
    .line 19
    :goto_11
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 23
    move-result v0

    .line 24
    .line 25
    if-nez v0, :cond_1c

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o0()V

    .line 29
    .line 30
    :cond_1c
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 34
    move-result v0

    .line 35
    .line 36
    if-eqz v0, :cond_27

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->q0()V

    .line 40
    :cond_27
    return-void

    .line 41
    .line 42
    :cond_28
    sget-object v0, Lbgi;->B:Lbgi;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Lbgi;->l()Z

    .line 46
    move-result v0

    .line 47
    .line 48
    if-eqz v0, :cond_5f

    .line 49
    .line 50
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 51
    .line 52
    if-eqz v0, :cond_5f

    .line 53
    .line 54
    .line 55
    invoke-static {v0}, Lvd6;->C(Lscf;)Lcom/scribd/api/models/Document;

    .line 56
    move-result-object v0

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 60
    move-result-object v1

    .line 61
    .line 62
    new-instance v2, Lum6;

    .line 63
    const/4 v3, 0x1

    .line 64
    .line 65
    .line 66
    invoke-direct {v2, p0, v3}, Lum6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    new-instance p0, Luu9;

    .line 75
    .line 76
    .line 77
    invoke-direct {p0, v0, v1, v2}, Luu9;-><init>(Lcom/scribd/api/models/Document;Landroidx/fragment/app/FragmentActivity;Lum6;)V

    .line 78
    .line 79
    new-instance v1, Lmua;

    .line 80
    .line 81
    .line 82
    invoke-static {}, Ljn6;->z0()Ljn6;

    .line 83
    move-result-object v2

    .line 84
    .line 85
    .line 86
    invoke-direct {v1, v2}, Lmua;-><init>(Ljn6;)V

    .line 87
    .line 88
    new-instance v2, Lj5f;

    .line 89
    .line 90
    .line 91
    invoke-direct {v2, p0}, Lj5f;-><init>(Luu9;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1, v0, v2}, Lmua;->b(Lcom/scribd/api/models/Document;Llua;)V

    .line 95
    return-void

    .line 96
    .line 97
    .line 98
    :cond_5f
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 99
    move-result-object p0

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 103
    return-void
.end method

.method public abstract H(Z)V
.end method

.method public final I()V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_16

    .line 9
    .line 10
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 11
    .line 12
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->d0:Landroid/view/animation/Animation;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 16
    .line 17
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 18
    .line 19
    const/16 v0, 0x8

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 23
    :cond_16
    return-void
.end method

.method public J(Z)V
    .registers 4

    .line 1
    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    const-string v1, "DownloadFinished for document with id: "

    .line 5
    .line 6
    .line 7
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    move-result-object v0

    .line 17
    .line 18
    const-string v1, "DocumentViewFragment"

    .line 19
    .line 20
    .line 21
    invoke-static {v1, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 24
    .line 25
    if-eqz p1, :cond_1b

    .line 26
    const/4 p1, 0x1

    .line 27
    goto :goto_1c

    .line 28
    :cond_1b
    const/4 p1, -0x2

    .line 29
    .line 30
    :goto_1c
    iput p1, v0, Lscf;->V:I

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->h0()V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->g0()V

    .line 37
    return-void
.end method

.method public final K(Lznh;)V
    .registers 9

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-nez v0, :cond_7

    .line 7
    return-void

    .line 8
    .line 9
    .line 10
    :cond_7
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->setTheme(Lxnh;)V

    .line 11
    .line 12
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l1:Lx66;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    iget-object v1, p1, Lznh;->b:Ltnh;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ltnh;->t()I

    .line 21
    move-result v1

    .line 22
    .line 23
    sget-object v2, Lznh;->O:Lznh;

    .line 24
    .line 25
    sget-object v3, Lznh;->Q:Lznh;

    .line 26
    .line 27
    sget-object v4, Lznh;->S:Lznh;

    .line 28
    .line 29
    .line 30
    filled-new-array {v2, v3, v4}, [Lznh;

    .line 31
    move-result-object v2

    .line 32
    .line 33
    .line 34
    invoke-static {v2}, Le94;->i([Ljava/lang/Object;)Ljava/util/List;

    .line 35
    move-result-object v2

    .line 36
    .line 37
    .line 38
    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 39
    move-result v2

    .line 40
    .line 41
    if-eqz v2, :cond_2f

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    const-wide v2, 0x3fbeb851eb851eb8L    # 0.12

    .line 47
    goto :goto_34

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    :cond_2f
    const-wide v2, -0x404147ae147ae148L    # -0.12

    .line 53
    :goto_34
    const/4 v4, 0x3

    .line 54
    .line 55
    new-array v4, v4, [F

    .line 56
    .line 57
    .line 58
    invoke-static {v1, v4}, Lda4;->h(I[F)V

    .line 59
    const/4 v1, 0x2

    .line 60
    .line 61
    aget v5, v4, v1

    .line 62
    float-to-double v5, v5

    .line 63
    add-double/2addr v5, v2

    .line 64
    .line 65
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 66
    .line 67
    .line 68
    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(DD)D

    .line 69
    move-result-wide v2

    .line 70
    .line 71
    const-wide/16 v5, 0x0

    .line 72
    .line 73
    .line 74
    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(DD)D

    .line 75
    move-result-wide v2

    .line 76
    double-to-float v2, v2

    .line 77
    .line 78
    aput v2, v4, v1

    .line 79
    .line 80
    .line 81
    invoke-static {v4}, Lda4;->a([F)I

    .line 82
    move-result v1

    .line 83
    .line 84
    iget-object v2, p1, Lznh;->j:Ltnh;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v2}, Ltnh;->t()I

    .line 88
    move-result v2

    .line 89
    .line 90
    iget-object v3, v0, Lx66;->f:Landroidx/cardview/widget/CardView;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v3, v1}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 94
    .line 95
    iget-object v1, v0, Lx66;->i:Landroid/widget/TextView;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 99
    .line 100
    iget-object v1, v0, Lx66;->j:Landroid/widget/TextView;

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    .line 105
    iget-object v0, v0, Lx66;->k:Landroid/widget/TextView;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->r(Lxnh;)V

    .line 112
    .line 113
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 114
    .line 115
    iget-object v1, v0, Lfn6;->c:Lax3;

    .line 116
    .line 117
    iget-object v2, v1, Ln5;->b:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v2, Landroid/view/ViewGroup;

    .line 120
    .line 121
    iget-object v3, p1, Lznh;->d:Ltnh;

    .line 122
    .line 123
    iget-object v4, p1, Lznh;->e:Ltnh;

    .line 124
    .line 125
    iget-object v5, p1, Lznh;->b:Ltnh;

    .line 126
    .line 127
    .line 128
    invoke-static {v2, v5}, Lheb;->j(Landroid/view/View;Lceb;)V

    .line 129
    .line 130
    iget-object v2, v1, Lax3;->f:Landroid/widget/TextView;

    .line 131
    const/4 v6, 0x0

    .line 132
    .line 133
    .line 134
    invoke-static {v2, v4, v6}, Lheb;->d(Landroid/widget/TextView;Ltnh;Lceb;)V

    .line 135
    .line 136
    iget-object v2, v1, Lax3;->g:Landroid/widget/TextView;

    .line 137
    .line 138
    .line 139
    invoke-static {v2, v4, v6}, Lheb;->d(Landroid/widget/TextView;Ltnh;Lceb;)V

    .line 140
    .line 141
    iget-object v2, v1, Lax3;->h:Landroid/view/View;

    .line 142
    .line 143
    .line 144
    invoke-static {v2, v3}, Lheb;->j(Landroid/view/View;Lceb;)V

    .line 145
    .line 146
    iget-object v2, v1, Lax3;->i:Landroid/view/View;

    .line 147
    .line 148
    .line 149
    invoke-static {v2, v3}, Lheb;->j(Landroid/view/View;Lceb;)V

    .line 150
    .line 151
    iget-object v2, v1, Lax3;->j:Landroid/widget/ImageView;

    .line 152
    .line 153
    .line 154
    invoke-static {v2, v4}, Lheb;->c(Landroid/widget/ImageView;Ltnh;)V

    .line 155
    .line 156
    iget-object v1, v1, Lax3;->e:Landroid/widget/ImageView;

    .line 157
    .line 158
    .line 159
    invoke-static {v1, v4}, Lheb;->c(Landroid/widget/ImageView;Ltnh;)V

    .line 160
    .line 161
    iget-object v1, v0, Lfn6;->a:Lik1;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 165
    .line 166
    iget-object v2, v1, Ln5;->b:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v2, Landroid/view/ViewGroup;

    .line 169
    .line 170
    .line 171
    invoke-static {v2, v5}, Lheb;->j(Landroid/view/View;Lceb;)V

    .line 172
    .line 173
    iget-object v2, v1, Lik1;->d:Landroid/view/View;

    .line 174
    .line 175
    .line 176
    invoke-static {v2, v5}, Lheb;->j(Landroid/view/View;Lceb;)V

    .line 177
    .line 178
    iget-object v2, v1, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v2, p1}, Lcom/scribd/app/ui/HistorySeekBar;->a(Lxnh;)V

    .line 182
    .line 183
    iget-object v2, v1, Lik1;->e:Landroid/view/View;

    .line 184
    .line 185
    .line 186
    invoke-static {v2, v3}, Lheb;->j(Landroid/view/View;Lceb;)V

    .line 187
    .line 188
    iget-object v2, v1, Lik1;->f:Landroid/widget/ImageView;

    .line 189
    .line 190
    .line 191
    invoke-static {v2, v4}, Lheb;->c(Landroid/widget/ImageView;Ltnh;)V

    .line 192
    .line 193
    iget-object v3, p1, Lznh;->h:Ltnh;

    .line 194
    .line 195
    iget-object v5, v1, Lik1;->g:Landroid/widget/TextView;

    .line 196
    .line 197
    .line 198
    invoke-static {v5, v3, v6}, Lheb;->d(Landroid/widget/TextView;Ltnh;Lceb;)V

    .line 199
    .line 200
    iget-object v1, v1, Lik1;->h:Landroid/widget/TextView;

    .line 201
    .line 202
    .line 203
    invoke-static {v1, v3, v6}, Lheb;->d(Landroid/widget/TextView;Ltnh;Lceb;)V

    .line 204
    .line 205
    .line 206
    invoke-static {v2, v4}, Lheb;->c(Landroid/widget/ImageView;Ltnh;)V

    .line 207
    .line 208
    iget-object v0, v0, Lfn6;->b:Lkei;

    .line 209
    .line 210
    .line 211
    invoke-virtual {v0, p1}, Lkei;->Z1(Lxnh;)V

    .line 212
    .line 213
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 217
    .line 218
    iget-object v1, p1, Lznh;->i:Ltnh;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v1}, Ltnh;->t()I

    .line 222
    move-result v2

    .line 223
    .line 224
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->P:Landroid/view/View;

    .line 225
    .line 226
    iget-object v4, p1, Lznh;->E:Ltnh;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v4}, Ltnh;->t()I

    .line 230
    move-result v4

    .line 231
    .line 232
    .line 233
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 234
    .line 235
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->z:Lcomponent/ScribdImageView;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 239
    .line 240
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->A:Landroid/widget/TextView;

    .line 241
    .line 242
    .line 243
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 244
    .line 245
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->B:Lcomponent/ScribdImageView;

    .line 246
    .line 247
    .line 248
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 249
    .line 250
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->C:Landroid/widget/TextView;

    .line 251
    .line 252
    .line 253
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    .line 255
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->E:Lcomponent/ScribdImageView;

    .line 256
    .line 257
    .line 258
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 259
    .line 260
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->F:Landroid/widget/TextView;

    .line 261
    .line 262
    .line 263
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 264
    .line 265
    iget-object v3, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->m:Lcom/scribd/app/ui/DownloadIcon_Old;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 269
    .line 270
    iget-object v3, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->l:Landroid/widget/TextView;

    .line 271
    .line 272
    .line 273
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 274
    .line 275
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->G:Lcomponent/ScribdImageView;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 279
    .line 280
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->H:Landroid/widget/TextView;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 284
    .line 285
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->I:Lcomponent/ScribdImageView;

    .line 286
    .line 287
    .line 288
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 289
    .line 290
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->N:Landroid/widget/TextView;

    .line 291
    .line 292
    .line 293
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    .line 295
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->J:Lcomponent/ScribdImageView;

    .line 296
    .line 297
    .line 298
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 299
    .line 300
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->K:Landroid/widget/TextView;

    .line 301
    .line 302
    .line 303
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 304
    .line 305
    iget-object v3, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->L:Lcomponent/ScribdImageView;

    .line 306
    .line 307
    .line 308
    invoke-virtual {v3, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 309
    .line 310
    iget-object v3, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->r:Landroid/widget/TextView;

    .line 311
    .line 312
    .line 313
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 314
    .line 315
    iget-object v3, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g:Lcom/scribd/app/ui/SaveForLaterOverFlowMenuItem;

    .line 316
    .line 317
    .line 318
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 319
    .line 320
    .line 321
    invoke-virtual {v1}, Ltnh;->t()I

    .line 322
    move-result v1

    .line 323
    .line 324
    iget-object v4, v3, Lcom/scribd/app/ui/SaveForLaterOverFlowMenuItem;->c:Lcomponent/ScribdImageView;

    .line 325
    .line 326
    if-eqz v4, :cond_166

    .line 327
    .line 328
    .line 329
    invoke-virtual {v4, v1}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 330
    .line 331
    iget-object v3, v3, Lcom/scribd/app/ui/SaveForLaterOverFlowMenuItem;->b:Landroid/widget/TextView;

    .line 332
    .line 333
    if-eqz v3, :cond_160

    .line 334
    .line 335
    .line 336
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 337
    .line 338
    iget-object v1, v0, Lcom/scribd/app/viewer/ReaderOverFlowMenu;->M:Lcomponent/ScribdImageView;

    .line 339
    .line 340
    .line 341
    invoke-virtual {v1, v2}, Lcomponent/ScribdImageView;->setTintColorValue(I)V

    .line 342
    .line 343
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->t:Landroid/widget/TextView;

    .line 344
    .line 345
    .line 346
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 347
    .line 348
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->w:Lcom/scribd/app/viewer/JumpBackTab;

    .line 349
    .line 350
    .line 351
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/JumpBackTab;->setTheme(Lxnh;)V

    .line 352
    return-void

    .line 353
    .line 354
    :cond_160
    const-string p0, "itemText"

    .line 355
    .line 356
    .line 357
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 358
    throw v6

    .line 359
    .line 360
    :cond_166
    const-string p0, "itemImage"

    .line 361
    .line 362
    .line 363
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->j(Ljava/lang/String;)V

    .line 364
    throw v6
.end method

.method public abstract L()V
.end method

.method public final M()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 3
    .line 4
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v1}, Lj8;->u()I

    .line 8
    move-result v1

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lfn6;->a(I)V

    .line 12
    .line 13
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Lj8;->u()I

    .line 17
    move-result v0

    .line 18
    const/4 v1, 0x3

    .line 19
    .line 20
    if-ne v0, v1, :cond_76

    .line 21
    .line 22
    sget-object v0, Lcr1;->k:Lv85;

    .line 23
    .line 24
    iget-object v0, v0, Lv85;->D0:Ldagger/internal/Provider;

    .line 25
    .line 26
    .line 27
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    check-cast v0, Lt7i;

    .line 31
    .line 32
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Lscf;->u()Z

    .line 36
    move-result v1

    .line 37
    .line 38
    if-nez v1, :cond_76

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0}, Lt7i;->a()Z

    .line 42
    move-result v1

    .line 43
    .line 44
    if-eqz v1, :cond_76

    .line 45
    .line 46
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1}, Lscf;->k()I

    .line 50
    move-result v1

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Lt7i;->a()Z

    .line 54
    move-result v2

    .line 55
    const/4 v3, 0x0

    .line 56
    .line 57
    if-nez v2, :cond_3a

    .line 58
    goto :goto_6c

    .line 59
    .line 60
    .line 61
    :cond_3a
    invoke-virtual {v0, v1}, Lt7i;->d(I)Z

    .line 62
    move-result v2

    .line 63
    .line 64
    if-nez v2, :cond_6c

    .line 65
    .line 66
    iget-object v0, v0, Lt7i;->b:Lu7i;

    .line 67
    .line 68
    iget-object v0, v0, Ln5;->b:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v0, Landroid/content/SharedPreferences;

    .line 71
    .line 72
    const-string v2, "ugc_documents_read_count"

    .line 73
    .line 74
    .line 75
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 76
    move-result v3

    .line 77
    const/4 v4, 0x1

    .line 78
    add-int/2addr v3, v4

    .line 79
    .line 80
    .line 81
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 82
    move-result-object v0

    .line 83
    .line 84
    .line 85
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 86
    move-result-object v0

    .line 87
    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    .line 89
    .line 90
    const-string v3, "ugc_document_id_"

    .line 91
    .line 92
    .line 93
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    move-result-object v1

    .line 101
    .line 102
    .line 103
    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 104
    move-result-object v0

    .line 105
    .line 106
    .line 107
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 108
    move v3, v4

    .line 109
    .line 110
    :cond_6c
    :goto_6c
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 111
    .line 112
    if-eqz v3, :cond_73

    .line 113
    .line 114
    iput-boolean v3, p0, Lfn6;->f:Z

    .line 115
    return-void

    .line 116
    .line 117
    .line 118
    :cond_73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    :cond_76
    return-void
.end method

.method public abstract N()Z
.end method

.method public O()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object v0

    .line 8
    const/4 v1, 0x0

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Ll5b;->K(Landroid/app/Activity;Z)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->P()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    .line 21
    invoke-static {v0}, Ll5b;->s(Landroid/app/Activity;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->v0()V

    .line 25
    return-void
.end method

.method public final P()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lfn6;->b()V

    .line 6
    .line 7
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 11
    move-result v1

    .line 12
    .line 13
    const/16 v2, 0x8

    .line 14
    .line 15
    if-eqz v1, :cond_17

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 19
    .line 20
    iget-object v1, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->v:Landroid/view/animation/Animation;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 24
    .line 25
    .line 26
    :cond_17
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->I()V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->d0()V

    .line 30
    .line 31
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->x:Lu1a;

    .line 32
    .line 33
    iget-object v1, v0, Lu1a;->a:Lcom/scribd/app/viewer/JumpBackTab;

    .line 34
    .line 35
    iget-boolean v3, v0, Lu1a;->h:Z

    .line 36
    .line 37
    if-eqz v3, :cond_37

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1}, Lcom/scribd/app/viewer/JumpBackTab;->getHorizontalPlacement()Ll1a;

    .line 41
    move-result-object v3

    .line 42
    .line 43
    sget-object v4, Ll1a;->c:Ll1a;

    .line 44
    .line 45
    if-eq v3, v4, :cond_37

    .line 46
    .line 47
    iget-object v3, v0, Lu1a;->c:Landroid/view/animation/Animation;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 51
    .line 52
    sget-object v3, Lspi;->a:Ljava/util/LinkedHashMap;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 56
    :cond_37
    const/4 v1, 0x0

    .line 57
    .line 58
    iput-boolean v1, v0, Lu1a;->h:Z

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->R()V

    .line 62
    .line 63
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->W:Landroid/view/View;

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 67
    return-void
.end method

.method public final Q()V
    .registers 6

    .line 1
    .line 2
    sget-object v0, Lzv7;->c:Lzv7;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lzv7;->a()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_a

    .line 9
    .line 10
    goto/16 :goto_105

    .line 11
    .line 12
    :cond_a
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 13
    const/4 v1, 0x1

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 17
    .line 18
    sget-object v0, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 19
    .line 20
    .line 21
    const v2, 0x7f130087

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 25
    move-result-object v0

    .line 26
    .line 27
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 28
    .line 29
    new-instance v3, Lom6;

    .line 30
    .line 31
    .line 32
    invoke-direct {v3, p0, v1}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 33
    .line 34
    .line 35
    invoke-static {v2, v0, v3}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 36
    move-result v0

    .line 37
    .line 38
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 39
    .line 40
    .line 41
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    move-result-object v0

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    sget-object v0, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 48
    .line 49
    .line 50
    const v1, 0x7f1304f8

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 54
    move-result-object v0

    .line 55
    .line 56
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 57
    .line 58
    new-instance v2, Lom6;

    .line 59
    const/4 v3, 0x2

    .line 60
    .line 61
    .line 62
    invoke-direct {v2, p0, v3}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 63
    .line 64
    .line 65
    invoke-static {v1, v0, v2}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 66
    move-result v0

    .line 67
    .line 68
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 69
    .line 70
    .line 71
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 72
    move-result-object v0

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 76
    .line 77
    sget-object v0, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 78
    .line 79
    .line 80
    const v1, 0x7f13008b

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 84
    move-result-object v0

    .line 85
    .line 86
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 87
    .line 88
    new-instance v2, Lom6;

    .line 89
    const/4 v3, 0x3

    .line 90
    .line 91
    .line 92
    invoke-direct {v2, p0, v3}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 93
    .line 94
    .line 95
    invoke-static {v1, v0, v2}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 96
    move-result v0

    .line 97
    .line 98
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 99
    .line 100
    .line 101
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 102
    move-result-object v0

    .line 103
    .line 104
    .line 105
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->N()Z

    .line 109
    move-result v0

    .line 110
    .line 111
    if-eqz v0, :cond_8d

    .line 112
    .line 113
    sget-object v0, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 114
    .line 115
    .line 116
    const v1, 0x7f130afe

    .line 117
    .line 118
    .line 119
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 120
    move-result-object v0

    .line 121
    .line 122
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 123
    .line 124
    new-instance v2, Lom6;

    .line 125
    const/4 v3, 0x4

    .line 126
    .line 127
    .line 128
    invoke-direct {v2, p0, v3}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 129
    .line 130
    .line 131
    invoke-static {v1, v0, v2}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 132
    move-result v0

    .line 133
    .line 134
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 135
    .line 136
    .line 137
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 138
    move-result-object v0

    .line 139
    .line 140
    .line 141
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 142
    .line 143
    :cond_8d
    sget-object v0, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 144
    .line 145
    .line 146
    const v1, 0x7f130aff

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 150
    move-result-object v0

    .line 151
    .line 152
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 153
    .line 154
    new-instance v2, Lom6;

    .line 155
    const/4 v3, 0x5

    .line 156
    .line 157
    .line 158
    invoke-direct {v2, p0, v3}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 159
    .line 160
    .line 161
    invoke-static {v1, v0, v2}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 162
    move-result v0

    .line 163
    .line 164
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 165
    .line 166
    .line 167
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    move-result-object v0

    .line 169
    .line 170
    .line 171
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 172
    .line 173
    sget-object v0, Lcom/scribd/app/ScribdApp;->g:Lcom/scribd/app/ScribdApp;

    .line 174
    .line 175
    .line 176
    const v1, 0x7f1309ca

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 180
    move-result-object v0

    .line 181
    .line 182
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 183
    .line 184
    new-instance v2, Lom6;

    .line 185
    const/4 v3, 0x6

    .line 186
    .line 187
    .line 188
    invoke-direct {v2, p0, v3}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 189
    .line 190
    .line 191
    invoke-static {v1, v0, v2}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 192
    move-result v0

    .line 193
    .line 194
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 195
    .line 196
    .line 197
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 198
    move-result-object v0

    .line 199
    .line 200
    .line 201
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 202
    .line 203
    sget-object v0, Lbgi;->B:Lbgi;

    .line 204
    .line 205
    .line 206
    invoke-virtual {v0}, Lbgi;->l()Z

    .line 207
    move-result v1

    .line 208
    .line 209
    if-nez v1, :cond_105

    .line 210
    .line 211
    .line 212
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 213
    move-result-object v1

    .line 214
    .line 215
    if-eqz v1, :cond_e8

    .line 216
    .line 217
    .line 218
    invoke-virtual {v1}, Lcom/scribd/api/models/UserAccountInfo;->getSubscriptionPromoState()Lcom/scribd/api/models/UserAccountInfo$a;

    .line 219
    move-result-object v2

    .line 220
    .line 221
    .line 222
    invoke-static {v1}, Lbgi;->d(Lcom/scribd/api/models/UserAccountInfo;)I

    .line 223
    move-result v1

    .line 224
    .line 225
    .line 226
    invoke-virtual {v0}, Lbgi;->k()Z

    .line 227
    move-result v3

    .line 228
    .line 229
    .line 230
    invoke-static {v1, v2, v3}, Lo0i;->a(ILcom/scribd/api/models/UserAccountInfo$a;Z)Ljava/lang/String;

    .line 231
    move-result-object v1

    .line 232
    goto :goto_ef

    .line 233
    .line 234
    .line 235
    :cond_e8
    const v1, 0x7f130921

    .line 236
    .line 237
    .line 238
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 239
    move-result-object v1

    .line 240
    .line 241
    :goto_ef
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 242
    .line 243
    new-instance v3, Lo;

    .line 244
    .line 245
    const/16 v4, 0xd

    .line 246
    .line 247
    .line 248
    invoke-direct {v3, v4, p0, v0}, Lo;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 249
    .line 250
    .line 251
    invoke-static {v2, v1, v3}, Landroidx/core/view/ViewCompat;->a(Landroid/view/View;Ljava/lang/CharSequence;Lo9;)I

    .line 252
    move-result v0

    .line 253
    .line 254
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 255
    .line 256
    .line 257
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 258
    move-result-object v0

    .line 259
    .line 260
    .line 261
    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 262
    :cond_105
    :goto_105
    return-void
.end method

.method public final R()V
    .registers 3

    .line 1
    .line 2
    sget-object v0, Lzv7;->c:Lzv7;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lzv7;->a()Z

    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    .line 9
    if-eqz v0, :cond_1e

    .line 10
    .line 11
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->q0:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lspi;->h(Landroid/view/View;Z)V

    .line 15
    .line 16
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->r0:Landroid/view/View;

    .line 17
    .line 18
    .line 19
    invoke-static {v0, v1}, Lspi;->h(Landroid/view/View;Z)V

    .line 20
    .line 21
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s0:Landroid/view/View;

    .line 22
    .line 23
    .line 24
    invoke-static {v0, v1}, Lspi;->h(Landroid/view/View;Z)V

    .line 25
    .line 26
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 27
    .line 28
    .line 29
    invoke-static {v0, v1}, Lspi;->h(Landroid/view/View;Z)V

    .line 30
    goto :goto_23

    .line 31
    .line 32
    :cond_1e
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 33
    .line 34
    .line 35
    invoke-static {v0, v1}, Lspi;->i(Landroid/view/View;Z)V

    .line 36
    .line 37
    :goto_23
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s0:Landroid/view/View;

    .line 38
    .line 39
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->q0:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 40
    .line 41
    .line 42
    invoke-static {v0, v1}, Lspi;->f(Landroid/view/View;Landroid/view/View;)V

    .line 43
    .line 44
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->r0:Landroid/view/View;

    .line 45
    .line 46
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s0:Landroid/view/View;

    .line 47
    .line 48
    .line 49
    invoke-static {v0, v1}, Lspi;->f(Landroid/view/View;Landroid/view/View;)V

    .line 50
    .line 51
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 52
    .line 53
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->r0:Landroid/view/View;

    .line 54
    .line 55
    .line 56
    invoke-static {v0, p0}, Lspi;->f(Landroid/view/View;Landroid/view/View;)V

    .line 57
    return-void
.end method

.method public abstract S()Z
.end method

.method public final T()Z
    .registers 3

    .line 1
    .line 2
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c1:F

    .line 3
    .line 4
    iget p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 5
    const/4 v1, 0x1

    .line 6
    sub-int/2addr p0, v1

    .line 7
    int-to-float p0, p0

    .line 8
    .line 9
    cmpl-float p0, v0, p0

    .line 10
    .line 11
    if-ltz p0, :cond_c

    .line 12
    return v1

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public U()Z
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Lhb;

    .line 10
    move-result-object v0

    .line 11
    .line 12
    if-eqz v0, :cond_12

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lhb;->j()Z

    .line 16
    move-result v0

    .line 17
    .line 18
    if-nez v0, :cond_1c

    .line 19
    .line 20
    :cond_12
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 21
    .line 22
    iget-object p0, p0, Lfn6;->a:Lik1;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Ln5;->O1()Z

    .line 26
    move-result p0

    .line 27
    .line 28
    if-eqz p0, :cond_1e

    .line 29
    :cond_1c
    const/4 p0, 0x1

    .line 30
    return p0

    .line 31
    :cond_1e
    const/4 p0, 0x0

    .line 32
    return p0
.end method

.method public abstract V()Z
.end method

.method public final W()V
    .registers 8

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    sget-object v1, Lbgi;->B:Lbgi;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v1}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 8
    move-result-object v1

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Lu61;->E(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Lj8;

    .line 12
    move-result-object v0

    .line 13
    .line 14
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->T()Z

    .line 18
    move-result v0

    .line 19
    .line 20
    if-eqz v0, :cond_52

    .line 21
    .line 22
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Lj8;->B()Z

    .line 26
    move-result v0

    .line 27
    .line 28
    if-eqz v0, :cond_52

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->t()V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y0()V

    .line 35
    .line 36
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 37
    .line 38
    iget v0, v0, Lfn6;->e:I

    .line 39
    const/4 v1, 0x3

    .line 40
    .line 41
    if-ne v0, v1, :cond_2d

    .line 42
    .line 43
    const-string v0, "app_last_ugc_page_ugc_limit"

    .line 44
    :goto_2b
    move-object v5, v0

    .line 45
    goto :goto_30

    .line 46
    .line 47
    :cond_2d
    const-string v0, "app_last_preview_page_upsell"

    .line 48
    goto :goto_2b

    .line 49
    .line 50
    .line 51
    :goto_30
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 52
    move-result-object v1

    .line 53
    .line 54
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lscf;->k()I

    .line 58
    move-result v2

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->j0()Z

    .line 62
    move-result v4

    .line 63
    .line 64
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0}, Lscf;->I()Z

    .line 68
    move-result p0

    .line 69
    .line 70
    if-eqz p0, :cond_4a

    .line 71
    .line 72
    const-string p0, "preview"

    .line 73
    :goto_48
    move-object v6, p0

    .line 74
    goto :goto_4d

    .line 75
    .line 76
    :cond_4a
    const-string p0, "full"

    .line 77
    goto :goto_48

    .line 78
    .line 79
    :goto_4d
    const-string v3, "pdf"

    .line 80
    .line 81
    .line 82
    invoke-static/range {v1 .. v6}, Lcom/scribd/app/payment/EndOfPreviewActivity;->k(Landroidx/fragment/app/FragmentActivity;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 83
    :cond_52
    return-void
.end method

.method public abstract X(Lzrd;)V
.end method

.method public final Y(ZLjava/util/List;Ljava/lang/String;)V
    .registers 11

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->d0()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->Z()V

    .line 7
    .line 8
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 12
    move-result-object v1

    .line 13
    .line 14
    if-eqz p2, :cond_14

    .line 15
    .line 16
    new-instance v2, Ljava/util/ArrayList;

    .line 17
    .line 18
    .line 19
    invoke-direct {v2, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 20
    goto :goto_15

    .line 21
    :cond_14
    const/4 v2, 0x0

    .line 22
    .line 23
    :goto_15
    if-nez v2, :cond_1e

    .line 24
    .line 25
    const-string p2, "DocumentAnnotationsPageFragment"

    .line 26
    .line 27
    const-string v3, "You must set annotations for annotations page"

    .line 28
    .line 29
    .line 30
    invoke-static {p2, v3}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    :cond_1e
    new-instance p2, Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 33
    .line 34
    .line 35
    invoke-direct {p2}, Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;-><init>()V

    .line 36
    .line 37
    new-instance v3, Landroid/os/Bundle;

    .line 38
    .line 39
    .line 40
    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 41
    .line 42
    const-string v4, "ANNOTATIONS"

    .line 43
    .line 44
    const-string v5, "ChaptersAndAnnotationsPageFragment"

    .line 45
    .line 46
    if-eqz v0, :cond_5a

    .line 47
    .line 48
    if-nez v1, :cond_31

    .line 49
    goto :goto_5a

    .line 50
    .line 51
    .line 52
    :cond_31
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 53
    move-result v6

    .line 54
    .line 55
    if-eqz v6, :cond_3f

    .line 56
    .line 57
    if-nez p1, :cond_3f

    .line 58
    .line 59
    const-string p3, "You must set source unless you are viewing filtered annotations"

    .line 60
    .line 61
    .line 62
    invoke-static {v5, p3}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    goto :goto_5f

    .line 64
    .line 65
    :cond_3f
    const-string v5, "document"

    .line 66
    .line 67
    .line 68
    invoke-virtual {v3, v5, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 69
    .line 70
    const-string v0, "THEME"

    .line 71
    .line 72
    iget-object v1, v1, Lznh;->a:Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v3, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    const-string v0, "SOURCE"

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3, v0, p3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    .line 82
    const-string p3, "IS_PREVIEW"

    .line 83
    const/4 v0, 0x0

    .line 84
    .line 85
    .line 86
    invoke-virtual {v3, p3, v0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 90
    goto :goto_5f

    .line 91
    .line 92
    :cond_5a
    :goto_5a
    const-string p3, "You must set document and theme"

    .line 93
    .line 94
    .line 95
    invoke-static {v5, p3}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    :goto_5f
    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 99
    .line 100
    const-string p3, "IS_FILTERED"

    .line 101
    .line 102
    .line 103
    invoke-virtual {v3, p3, p1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p2, v3}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 107
    .line 108
    const/16 p1, 0x13

    .line 109
    .line 110
    .line 111
    invoke-virtual {p2, p0, p1}, Landroidx/fragment/app/Fragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 115
    move-result-object p0

    .line 116
    .line 117
    .line 118
    invoke-static {p2, p0}, Lhve;->u(Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;Landroidx/fragment/app/FragmentManager;)V

    .line 119
    return-void
.end method

.method public final Z()V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object v0

    .line 8
    const/4 v1, 0x1

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Ll5b;->K(Landroid/app/Activity;Z)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 15
    move-result-object p0

    .line 16
    .line 17
    .line 18
    const v0, 0x7f0a01a8

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 22
    move-result-object p0

    .line 23
    .line 24
    check-cast p0, Landroid/widget/FrameLayout;

    .line 25
    .line 26
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 27
    .line 28
    const-string v1, "NOOK"

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 32
    move-result v0

    .line 33
    const/4 v1, 0x0

    .line 34
    .line 35
    if-nez v0, :cond_2d

    .line 36
    .line 37
    const-string v0, "Amazon"

    .line 38
    .line 39
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 43
    move-result v0

    .line 44
    .line 45
    if-eqz v0, :cond_30

    .line 46
    .line 47
    .line 48
    :cond_2d
    invoke-virtual {p0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 49
    .line 50
    .line 51
    :cond_30
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 52
    return-void
.end method

.method public final a0(I)V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    .line 4
    move-result p1

    .line 5
    .line 6
    if-nez p1, :cond_7

    .line 7
    goto :goto_2f

    .line 8
    .line 9
    :cond_7
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Lj8;->c()Z

    .line 13
    move-result p1

    .line 14
    .line 15
    if-eqz p1, :cond_2f

    .line 16
    .line 17
    iget-boolean p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->U:Z

    .line 18
    .line 19
    if-eqz p1, :cond_14

    .line 20
    goto :goto_2f

    .line 21
    :cond_14
    const/4 p1, 0x1

    .line 22
    .line 23
    iput-boolean p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->U:Z

    .line 24
    .line 25
    new-instance p1, Lk30;

    .line 26
    .line 27
    const-string v0, "scribd_preferences"

    .line 28
    .line 29
    .line 30
    invoke-static {v0}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    .line 34
    invoke-direct {p1, v0}, Lk30;-><init>(Landroid/content/SharedPreferences;)V

    .line 35
    .line 36
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 37
    .line 38
    .line 39
    invoke-static {v0}, Lvd6;->C(Lscf;)Lcom/scribd/api/models/Document;

    .line 40
    move-result-object v0

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 44
    move-result-object p0

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, v0, p0}, Lk30;->A(Lcom/scribd/api/models/Document;Landroid/content/Context;)V

    .line 48
    :cond_2f
    :goto_2f
    return-void
.end method

.method public final b0()V
    .registers 5

    .line 1
    .line 2
    sget-object v0, Lzv7;->c:Lzv7;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lzv7;->a()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_9

    .line 9
    return-void

    .line 10
    .line 11
    :cond_9
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X0:Ljava/util/HashSet;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 15
    move-result-object v1

    .line 16
    .line 17
    .line 18
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    move-result v2

    .line 20
    .line 21
    if-eqz v2, :cond_25

    .line 22
    .line 23
    .line 24
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    move-result-object v2

    .line 26
    .line 27
    check-cast v2, Ljava/lang/Integer;

    .line 28
    .line 29
    iget-object v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 33
    move-result v2

    .line 34
    .line 35
    .line 36
    invoke-static {v2, v3}, Landroidx/core/view/ViewCompat;->o(ILandroid/view/View;)V

    .line 37
    goto :goto_f

    .line 38
    .line 39
    .line 40
    :cond_25
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 41
    return-void
.end method

.method public c0(Lg10;)V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 9
    move-result p1

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->t0(I)V

    .line 13
    return-void
.end method

.method public final d0()V
    .registers 2

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->h1:Landroid/os/Handler;

    .line 3
    .line 4
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->i1:Lrm6;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8
    return-void
.end method

.method public final e0()V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 14
    .line 15
    iget-object p0, p0, Lfn6;->a:Lik1;

    .line 16
    .line 17
    iget-object p0, p0, Ln5;->b:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Landroid/view/ViewGroup;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 23
    move-result-object v0

    .line 24
    .line 25
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 29
    move-result-object p0

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 33
    move-result-object p0

    .line 34
    .line 35
    const-string v1, "dimen"

    .line 36
    .line 37
    const-string v2, "android"

    .line 38
    .line 39
    const-string v3, "navigation_bar_height"

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    move-result v1

    .line 44
    const/4 v2, 0x0

    .line 45
    .line 46
    if-lez v1, :cond_33

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 50
    move-result p0

    .line 51
    goto :goto_34

    .line 52
    :cond_33
    move p0, v2

    .line 53
    .line 54
    .line 55
    :goto_34
    invoke-virtual {v0, v2, v2, v2, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 56
    return-void
.end method

.method public f0(Ljava/util/List;)V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 12
    move-result p1

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->t0(I)V

    .line 16
    .line 17
    new-instance p1, Lqo5;

    .line 18
    const/4 v1, -0x1

    .line 19
    .line 20
    .line 21
    invoke-direct {p1, v1}, Lqo5;-><init>(I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->u0()V

    .line 28
    return-void
.end method

.method public final g0()V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lscf;->B()Z

    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    .line 9
    if-nez v0, :cond_14

    .line 10
    .line 11
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lscf;->x()Z

    .line 15
    move-result v0

    .line 16
    .line 17
    if-eqz v0, :cond_12

    .line 18
    goto :goto_14

    .line 19
    :cond_12
    move v0, v1

    .line 20
    goto :goto_15

    .line 21
    :cond_14
    :goto_14
    const/4 v0, 0x1

    .line 22
    .line 23
    :goto_15
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 24
    .line 25
    if-nez v0, :cond_21

    .line 26
    .line 27
    iget-object p0, v2, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->q:Landroid/view/View;

    .line 28
    .line 29
    const/16 v0, 0x8

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 33
    return-void

    .line 34
    .line 35
    :cond_21
    iget-object v0, v2, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->q:Landroid/view/View;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 39
    .line 40
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 41
    .line 42
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->q:Landroid/view/View;

    .line 43
    .line 44
    new-instance v1, Lqm6;

    .line 45
    .line 46
    const/16 v2, 0xb

    .line 47
    .line 48
    .line 49
    invoke-direct {v1, p0, v2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .registers 2

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 3
    .line 4
    iget-object p0, p0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->l:Landroid/widget/TextView;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    return-void
.end method

.method public final h0()V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    iget-object v0, v0, Lscf;->m:Lnk6;

    .line 5
    .line 6
    if-eqz v0, :cond_52

    .line 7
    .line 8
    sget-object v0, Lbgi;->B:Lbgi;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 12
    move-result-object v0

    .line 13
    .line 14
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 15
    .line 16
    .line 17
    invoke-static {v1, v0}, Lvd6;->B(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Z

    .line 18
    move-result v0

    .line 19
    .line 20
    if-nez v0, :cond_52

    .line 21
    .line 22
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Lscf;->B()Z

    .line 26
    move-result v0

    .line 27
    .line 28
    if-nez v0, :cond_24

    .line 29
    .line 30
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lscf;->x()Z

    .line 34
    move-result v0

    .line 35
    .line 36
    if-eqz v0, :cond_52

    .line 37
    .line 38
    :cond_24
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 39
    .line 40
    .line 41
    invoke-static {v0}, Lvd6;->C(Lscf;)Lcom/scribd/api/models/Document;

    .line 42
    move-result-object v0

    .line 43
    .line 44
    new-instance v1, Lzr1;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 48
    move-result-object v2

    .line 49
    const/4 v3, 0x1

    .line 50
    .line 51
    .line 52
    invoke-direct {v1, v2, v3, p0}, Lzr1;-><init>(Landroidx/fragment/app/FragmentActivity;ZLwoc;)V

    .line 53
    .line 54
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Y0:Lzr1;

    .line 55
    .line 56
    sget-object v2, Lcm;->c:Lcm;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1, v0, v2, v3}, Lzr1;->c(Lcom/scribd/api/models/Document;Lcm;Z)V

    .line 60
    .line 61
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 62
    .line 63
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->k:Landroid/view/View;

    .line 64
    const/4 v1, 0x0

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 68
    .line 69
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 70
    .line 71
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->k:Landroid/view/View;

    .line 72
    .line 73
    new-instance v1, Lqm6;

    .line 74
    .line 75
    const/16 v2, 0xa

    .line 76
    .line 77
    .line 78
    invoke-direct {v1, p0, v2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    return-void

    .line 83
    .line 84
    :cond_52
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 85
    .line 86
    iget-object p0, p0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->k:Landroid/view/View;

    .line 87
    .line 88
    const/16 v0, 0x8

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 92
    return-void
.end method

.method public i0()V
    .registers 9

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->h0()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->g0()V

    .line 7
    .line 8
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->n:Landroid/view/View;

    .line 11
    .line 12
    new-instance v1, Lqm6;

    .line 13
    const/4 v2, 0x1

    .line 14
    .line 15
    .line 16
    invoke-direct {v1, p0, v2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    .line 21
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 22
    .line 23
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->o:Landroid/view/View;

    .line 24
    .line 25
    new-instance v1, Lqm6;

    .line 26
    const/4 v2, 0x2

    .line 27
    .line 28
    .line 29
    invoke-direct {v1, p0, v2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    .line 34
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 35
    .line 36
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->p:Landroid/view/View;

    .line 37
    .line 38
    new-instance v1, Lqm6;

    .line 39
    const/4 v2, 0x3

    .line 40
    .line 41
    .line 42
    invoke-direct {v1, p0, v2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    .line 47
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 48
    .line 49
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->h:Landroid/view/View;

    .line 50
    .line 51
    new-instance v1, Lqm6;

    .line 52
    const/4 v3, 0x4

    .line 53
    .line 54
    .line 55
    invoke-direct {v1, p0, v3}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    .line 60
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 61
    .line 62
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->s:Landroid/view/View;

    .line 63
    .line 64
    new-instance v1, Lqm6;

    .line 65
    const/4 v4, 0x5

    .line 66
    .line 67
    .line 68
    invoke-direct {v1, p0, v4}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    .line 73
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 74
    .line 75
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    .line 80
    .line 81
    invoke-static {v0}, Lmqi;->a(Lfqi;)Lg54;

    .line 82
    move-result-object v4

    .line 83
    .line 84
    new-instance v5, Ly50;

    .line 85
    .line 86
    const/16 v6, 0x11

    .line 87
    const/4 v7, 0x0

    .line 88
    .line 89
    .line 90
    invoke-direct {v5, v0, v1, v7, v6}, Ly50;-><init>(Ljava/lang/Object;ILmw4;I)V

    .line 91
    .line 92
    .line 93
    invoke-static {v4, v7, v7, v5, v2}, Lr1k;->y(Le05;Lkotlin/coroutines/CoroutineContext;Lj05;Lkotlin/jvm/functions/Function2;I)Laog;

    .line 94
    .line 95
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 96
    .line 97
    iget-object v0, v0, Lwce;->v:Ly4c;

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Llva;

    .line 101
    move-result-object v1

    .line 102
    .line 103
    new-instance v2, Lpm6;

    .line 104
    .line 105
    .line 106
    invoke-direct {v2, p0, v3}, Lpm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v0, v1, v2}, La0b;->e(Llva;Lkoc;)V

    .line 110
    return-void
.end method

.method public final j0()Z
    .registers 3

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m0:Landroid/content/SharedPreferences;

    .line 3
    .line 4
    const-string v0, "scrollVertically"

    .line 5
    const/4 v1, 0x0

    .line 6
    .line 7
    .line 8
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 9
    move-result p0

    .line 10
    return p0
.end method

.method public final k()V
    .registers 1

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->s0()V

    .line 4
    return-void
.end method

.method public final k0(Ljava/lang/String;)V
    .registers 4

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
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->d0()V

    .line 13
    .line 14
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    .line 15
    const/4 v1, 0x0

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v1, v0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->Y(ZLjava/util/List;Ljava/lang/String;)V

    .line 19
    return-void
.end method

.method public final l0(Ljava/lang/String;)V
    .registers 11

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->d0()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->Z()V

    .line 7
    .line 8
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->x()Ljava/util/List;

    .line 12
    move-result-object v1

    .line 13
    const/4 v2, 0x0

    .line 14
    .line 15
    if-eqz v1, :cond_15

    .line 16
    .line 17
    new-instance v3, Ljava/util/ArrayList;

    .line 18
    .line 19
    .line 20
    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 21
    goto :goto_16

    .line 22
    :cond_15
    move-object v3, v2

    .line 23
    .line 24
    :goto_16
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z0:I

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 28
    move-result-object v4

    .line 29
    .line 30
    if-nez v3, :cond_25

    .line 31
    .line 32
    const-string v5, "You must set document chapters"

    .line 33
    .line 34
    const-string v6, "DocumentChaptersPageFragment"

    .line 35
    .line 36
    .line 37
    invoke-static {v6, v5}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    .line 39
    :cond_25
    new-instance v5, Lcom/scribd/app/viewer/chapters_and_annotations/DocumentChaptersPageFragment;

    .line 40
    .line 41
    .line 42
    invoke-direct {v5}, Lcom/scribd/app/viewer/chapters_and_annotations/DocumentChaptersPageFragment;-><init>()V

    .line 43
    .line 44
    new-instance v6, Landroid/os/Bundle;

    .line 45
    .line 46
    .line 47
    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 48
    .line 49
    const-string v7, "ChaptersAndAnnotationsPageFragment"

    .line 50
    .line 51
    if-eqz v0, :cond_5f

    .line 52
    .line 53
    if-nez v4, :cond_36

    .line 54
    goto :goto_5f

    .line 55
    .line 56
    .line 57
    :cond_36
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 58
    move-result v8

    .line 59
    .line 60
    if-eqz v8, :cond_42

    .line 61
    .line 62
    const-string p1, "You must set source unless you are viewing filtered annotations"

    .line 63
    .line 64
    .line 65
    invoke-static {v7, p1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    goto :goto_64

    .line 67
    .line 68
    :cond_42
    const-string v7, "document"

    .line 69
    .line 70
    .line 71
    invoke-virtual {v6, v7, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 72
    .line 73
    const-string v0, "THEME"

    .line 74
    .line 75
    iget-object v4, v4, Lznh;->a:Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v6, v0, v4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    .line 80
    const-string v0, "SOURCE"

    .line 81
    .line 82
    .line 83
    invoke-virtual {v6, v0, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    .line 85
    const-string p1, "IS_PREVIEW"

    .line 86
    const/4 v0, 0x0

    .line 87
    .line 88
    .line 89
    invoke-virtual {v6, p1, v0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 90
    .line 91
    const-string p1, "ANNOTATIONS"

    .line 92
    .line 93
    .line 94
    invoke-virtual {v6, p1, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 95
    goto :goto_64

    .line 96
    .line 97
    :cond_5f
    :goto_5f
    const-string p1, "You must set document and theme"

    .line 98
    .line 99
    .line 100
    invoke-static {v7, p1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    .line 102
    :goto_64
    const-string p1, "DOC_CHAPTERS"

    .line 103
    .line 104
    .line 105
    invoke-virtual {v6, p1, v3}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 106
    .line 107
    const-string p1, "SELECTED_CHAPTER"

    .line 108
    .line 109
    .line 110
    invoke-virtual {v6, p1, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v5, v6}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 114
    .line 115
    const/16 p1, 0x13

    .line 116
    .line 117
    .line 118
    invoke-virtual {v5, p0, p1}, Landroidx/fragment/app/Fragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 122
    move-result-object p0

    .line 123
    .line 124
    .line 125
    invoke-static {v5, p0}, Lhve;->u(Lcom/scribd/app/viewer/chapters_and_annotations/ChaptersAndAnnotationsPageFragment;Landroidx/fragment/app/FragmentManager;)V

    .line 126
    return-void
.end method

.method public final m0()V
    .registers 7

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object v0

    .line 8
    const/4 v1, 0x1

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Ll5b;->K(Landroid/app/Activity;Z)V

    .line 12
    .line 13
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 14
    .line 15
    iget-object v2, v0, Lfn6;->a:Lik1;

    .line 16
    .line 17
    iget-object v3, v0, Lfn6;->j:Landroid/view/animation/Animation;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2}, Ln5;->O1()Z

    .line 21
    move-result v4

    .line 22
    .line 23
    if-nez v4, :cond_21

    .line 24
    .line 25
    iget-object v4, v2, Ln5;->b:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v4, Landroid/view/ViewGroup;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v4, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Ln5;->U1()V

    .line 34
    .line 35
    :cond_21
    iget v2, v0, Lfn6;->e:I

    .line 36
    const/4 v4, 0x0

    .line 37
    .line 38
    if-nez v2, :cond_27

    .line 39
    goto :goto_2c

    .line 40
    :cond_27
    const/4 v5, 0x4

    .line 41
    .line 42
    if-eq v2, v5, :cond_2c

    .line 43
    .line 44
    iget-object v4, v0, Lfn6;->b:Lkei;

    .line 45
    .line 46
    :cond_2c
    :goto_2c
    if-eqz v4, :cond_3e

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4}, Ln5;->O1()Z

    .line 50
    move-result v0

    .line 51
    .line 52
    if-nez v0, :cond_3e

    .line 53
    .line 54
    iget-object v0, v4, Ln5;->b:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v0, Landroid/view/ViewGroup;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v4}, Lkei;->U1()V

    .line 63
    .line 64
    .line 65
    :cond_3e
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o()V

    .line 66
    .line 67
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->x:Lu1a;

    .line 68
    .line 69
    iget-object v2, v0, Lu1a;->a:Lcom/scribd/app/viewer/JumpBackTab;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2}, Lcom/scribd/app/viewer/JumpBackTab;->getHorizontalPlacement()Ll1a;

    .line 73
    move-result-object v3

    .line 74
    .line 75
    sget-object v4, Ll1a;->c:Ll1a;

    .line 76
    .line 77
    if-eq v3, v4, :cond_55

    .line 78
    .line 79
    iget-object v3, v0, Lu1a;->b:Landroid/view/animation/Animation;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 83
    .line 84
    .line 85
    invoke-static {v2, v1}, Lspi;->g(Landroid/view/View;Z)V

    .line 86
    .line 87
    :cond_55
    iput-boolean v1, v0, Lu1a;->h:Z

    .line 88
    .line 89
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->W:Landroid/view/View;

    .line 90
    const/4 v0, 0x0

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 94
    return-void
.end method

.method public abstract n0()V
.end method

.method public final o()V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->i1:Lrm6;

    .line 3
    .line 4
    iget-wide v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->f1:J

    .line 5
    .line 6
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->h1:Landroid/os/Handler;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 10
    return-void
.end method

.method public final o0()V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 6
    move-result v0

    .line 7
    .line 8
    if-eqz v0, :cond_3b

    .line 9
    .line 10
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 14
    move-result v1

    .line 15
    .line 16
    if-eqz v1, :cond_1a

    .line 17
    .line 18
    const/16 v1, 0x8

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 22
    .line 23
    iget-object v1, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->v:Landroid/view/animation/Animation;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 27
    .line 28
    .line 29
    :cond_1a
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 30
    .line 31
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 32
    const/4 v1, 0x0

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 36
    .line 37
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 38
    .line 39
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c0:Landroid/view/animation/Animation;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 43
    .line 44
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Lfn6;->b()V

    .line 48
    .line 49
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 50
    .line 51
    .line 52
    invoke-static {v0, v1}, Lspi;->i(Landroid/view/View;Z)V

    .line 53
    .line 54
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 55
    const/4 v0, 0x1

    .line 56
    .line 57
    .line 58
    invoke-static {p0, v0}, Lspi;->h(Landroid/view/View;Z)V

    .line 59
    return-void

    .line 60
    .line 61
    .line 62
    :cond_3b
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->I()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o()V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->m0()V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->R()V

    .line 72
    return-void
.end method

.method public final onActivityCreated(Landroid/os/Bundle;)V
    .registers 15

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 4
    .line 5
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 6
    .line 7
    const-string v0, "scribd_preferences"

    .line 8
    .line 9
    .line 10
    invoke-static {v0}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 11
    move-result-object v1

    .line 12
    .line 13
    const-string v2, ""

    .line 14
    .line 15
    const-string v3, "last_open_docs"

    .line 16
    .line 17
    .line 18
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    move-result-object v2

    .line 20
    .line 21
    .line 22
    invoke-static {v2}, Lisg;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 23
    move-result-object v2

    .line 24
    .line 25
    .line 26
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    move-result-object p1

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 34
    move-result p1

    .line 35
    const/4 v4, 0x0

    .line 36
    .line 37
    const/16 v5, 0xa

    .line 38
    .line 39
    if-le p1, v5, :cond_2a

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    :cond_2a
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 46
    move-result-object p1

    .line 47
    .line 48
    .line 49
    invoke-static {v2}, Lisg;->c(Ljava/util/List;)Ljava/lang/String;

    .line 50
    move-result-object v1

    .line 51
    .line 52
    .line 53
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 54
    move-result-object p1

    .line 55
    .line 56
    .line 57
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 58
    .line 59
    .line 60
    invoke-static {}, Ljn6;->z0()Ljn6;

    .line 61
    move-result-object p1

    .line 62
    .line 63
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->O:Ljn6;

    .line 64
    .line 65
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 66
    .line 67
    if-nez p1, :cond_44

    .line 68
    goto :goto_5a

    .line 69
    .line 70
    .line 71
    :cond_44
    invoke-static {v0}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 72
    move-result-object p1

    .line 73
    .line 74
    .line 75
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 76
    move-result-object p1

    .line 77
    .line 78
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1}, Lscf;->k()I

    .line 82
    move-result v1

    .line 83
    .line 84
    const-string v2, "last_open_doc"

    .line 85
    .line 86
    .line 87
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 88
    .line 89
    .line 90
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 91
    .line 92
    .line 93
    :goto_5a
    invoke-static {}, Ljn6;->z0()Ljn6;

    .line 94
    move-result-object p1

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->z()Lzrd$a;

    .line 98
    move-result-object v1

    .line 99
    .line 100
    new-instance v2, Lfde;

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 104
    move-result-object v3

    .line 105
    .line 106
    iget-object v6, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 107
    .line 108
    .line 109
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 110
    .line 111
    iput-object v3, v2, Lfde;->a:Landroid/content/Context;

    .line 112
    .line 113
    iput-object v6, v2, Lfde;->b:Lscf;

    .line 114
    .line 115
    iput-object v1, v2, Lfde;->c:Lzrd$a;

    .line 116
    .line 117
    iput-object p1, v2, Lfde;->d:Ljn6;

    .line 118
    .line 119
    iput-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->S:Lfde;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v6}, Lscf;->k()I

    .line 123
    move-result p1

    .line 124
    .line 125
    new-instance v1, Lz10;

    .line 126
    const/4 v2, 0x3

    .line 127
    .line 128
    .line 129
    invoke-direct {v1, v2, p0}, Lz10;-><init>(ILjava/lang/Object;)V

    .line 130
    .line 131
    sget-object v2, Lbgi;->B:Lbgi;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v2}, Lbgi;->k()Z

    .line 135
    move-result v2

    .line 136
    const/4 v3, 0x0

    .line 137
    .line 138
    if-nez v2, :cond_95

    .line 139
    .line 140
    const-string p1, "ProgressApiWrapper"

    .line 141
    .line 142
    const-string v2, "user is not logged in - don\'t attempt to get progress from api"

    .line 143
    .line 144
    .line 145
    invoke-static {p1, v2}, Lu2j;->p0(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v1, v3}, Lz10;->c(Ljava/lang/Object;)V

    .line 149
    goto :goto_ac

    .line 150
    .line 151
    :cond_95
    new-instance v2, Lia7;

    .line 152
    .line 153
    const/16 v6, 0x1b

    .line 154
    .line 155
    .line 156
    invoke-direct {v2, v6}, Lia7;-><init>(I)V

    .line 157
    .line 158
    const-string v6, "doc_id"

    .line 159
    .line 160
    .line 161
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 162
    move-result-object p1

    .line 163
    .line 164
    .line 165
    invoke-virtual {v2, p1, v6}, Lla7;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    invoke-static {v2}, Ll30;->i(Lla7;)Ld30;

    .line 169
    move-result-object p1

    .line 170
    .line 171
    .line 172
    invoke-virtual {p1, v1}, Ld30;->b(Lpse;)V

    .line 173
    .line 174
    .line 175
    :goto_ac
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireArguments()Landroid/os/Bundle;

    .line 176
    move-result-object p1

    .line 177
    .line 178
    const-string v1, "opened_from"

    .line 179
    .line 180
    .line 181
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 182
    move-result-object p1

    .line 183
    .line 184
    check-cast p1, Lcom/scribd/api/models/Document;

    .line 185
    .line 186
    if-eqz p1, :cond_c4

    .line 187
    .line 188
    new-instance v1, Lm15;

    .line 189
    .line 190
    const/16 v2, 0xd

    .line 191
    .line 192
    .line 193
    invoke-direct {v1, v2, p0, p1, v4}, Lm15;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    .line 194
    .line 195
    .line 196
    invoke-static {v1}, Lkp5;->c(Ljp5;)V

    .line 197
    .line 198
    :cond_c4
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 199
    .line 200
    if-eqz p1, :cond_e1

    .line 201
    .line 202
    .line 203
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->M()V

    .line 204
    .line 205
    iget-boolean p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->e1:Z

    .line 206
    .line 207
    if-eqz p1, :cond_d2

    .line 208
    .line 209
    .line 210
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D0()Z

    .line 211
    .line 212
    :cond_d2
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 213
    .line 214
    iget-object p1, p1, Lfn6;->a:Lik1;

    .line 215
    .line 216
    iget-object p1, p1, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 217
    .line 218
    .line 219
    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 220
    .line 221
    .line 222
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->B0()V

    .line 223
    .line 224
    .line 225
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->u()V

    .line 226
    .line 227
    .line 228
    :cond_e1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 229
    move-result-object p1

    .line 230
    .line 231
    check-cast p1, Landroidx/appcompat/app/AppCompatActivity;

    .line 232
    .line 233
    .line 234
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Lhb;

    .line 235
    move-result-object p1

    .line 236
    .line 237
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    .line 238
    .line 239
    .line 240
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 241
    move-result-object v2

    .line 242
    .line 243
    .line 244
    const v6, 0x7f0605b8

    .line 245
    .line 246
    .line 247
    invoke-static {v2, v6}, Luv4;->getColor(Landroid/content/Context;I)I

    .line 248
    move-result v2

    .line 249
    .line 250
    .line 251
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {p1, v1}, Lhb;->p(Landroid/graphics/drawable/ColorDrawable;)V

    .line 255
    const/4 v1, 0x1

    .line 256
    .line 257
    .line 258
    invoke-virtual {p1, v1}, Lhb;->s(Z)V

    .line 259
    .line 260
    .line 261
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 262
    .line 263
    iget p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 264
    .line 265
    new-instance v2, Lepj;

    .line 266
    const/4 v6, 0x6

    .line 267
    .line 268
    .line 269
    invoke-direct {v2, p0, p1, v6}, Lepj;-><init>(Ljava/lang/Object;II)V

    .line 270
    .line 271
    .line 272
    invoke-static {v2}, Lkp5;->c(Ljp5;)V

    .line 273
    .line 274
    .line 275
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->E()V

    .line 276
    .line 277
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 278
    .line 279
    .line 280
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 281
    move-result-object p1

    .line 282
    .line 283
    .line 284
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    .line 285
    move-result p1

    .line 286
    const/4 v2, -0x1

    .line 287
    .line 288
    if-eqz p1, :cond_1c0

    .line 289
    .line 290
    const-string p1, "fontSizeStyleTheme"

    .line 291
    .line 292
    .line 293
    invoke-static {p1}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 294
    move-result-object p1

    .line 295
    .line 296
    .line 297
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 298
    move-result-object v6

    .line 299
    .line 300
    .line 301
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    .line 302
    move-result v6

    .line 303
    .line 304
    if-nez v6, :cond_23e

    .line 305
    .line 306
    iget-object v6, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 307
    .line 308
    .line 309
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 310
    move-result-object v6

    .line 311
    .line 312
    .line 313
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 314
    move-result-object p1

    .line 315
    .line 316
    .line 317
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 318
    move-result-object p1

    .line 319
    .line 320
    .line 321
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 322
    move-result-object p1

    .line 323
    .line 324
    .line 325
    :cond_142
    :goto_142
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 326
    move-result v7

    .line 327
    .line 328
    if-eqz v7, :cond_1bb

    .line 329
    .line 330
    .line 331
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 332
    move-result-object v7

    .line 333
    .line 334
    check-cast v7, Ljava/util/Map$Entry;

    .line 335
    .line 336
    .line 337
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 338
    move-result-object v8

    .line 339
    .line 340
    .line 341
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 342
    move-result-object v7

    .line 343
    .line 344
    check-cast v7, Ljava/lang/String;

    .line 345
    .line 346
    instance-of v9, v8, Ljava/lang/Boolean;

    .line 347
    .line 348
    if-eqz v9, :cond_166

    .line 349
    .line 350
    check-cast v8, Ljava/lang/Boolean;

    .line 351
    .line 352
    .line 353
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    .line 354
    move-result v8

    .line 355
    .line 356
    .line 357
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 358
    goto :goto_142

    .line 359
    .line 360
    :cond_166
    instance-of v9, v8, Ljava/lang/Float;

    .line 361
    .line 362
    if-eqz v9, :cond_174

    .line 363
    .line 364
    check-cast v8, Ljava/lang/Float;

    .line 365
    .line 366
    .line 367
    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    .line 368
    move-result v8

    .line 369
    .line 370
    .line 371
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 372
    goto :goto_142

    .line 373
    .line 374
    :cond_174
    instance-of v9, v8, Ljava/lang/Integer;

    .line 375
    .line 376
    if-eqz v9, :cond_182

    .line 377
    .line 378
    check-cast v8, Ljava/lang/Integer;

    .line 379
    .line 380
    .line 381
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 382
    move-result v8

    .line 383
    .line 384
    .line 385
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 386
    goto :goto_142

    .line 387
    .line 388
    :cond_182
    instance-of v9, v8, Ljava/lang/Long;

    .line 389
    .line 390
    if-eqz v9, :cond_190

    .line 391
    .line 392
    check-cast v8, Ljava/lang/Long;

    .line 393
    .line 394
    .line 395
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 396
    move-result-wide v8

    .line 397
    .line 398
    .line 399
    invoke-interface {v6, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 400
    goto :goto_142

    .line 401
    .line 402
    :cond_190
    instance-of v9, v8, Ljava/lang/String;

    .line 403
    .line 404
    if-eqz v9, :cond_19a

    .line 405
    .line 406
    check-cast v8, Ljava/lang/String;

    .line 407
    .line 408
    .line 409
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 410
    goto :goto_142

    .line 411
    .line 412
    :cond_19a
    instance-of v9, v8, Ljava/util/Set;

    .line 413
    .line 414
    if-eqz v9, :cond_142

    .line 415
    .line 416
    check-cast v8, Ljava/util/Set;

    .line 417
    .line 418
    .line 419
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 420
    move-result-object v9

    .line 421
    .line 422
    .line 423
    :cond_1a4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 424
    move-result v10

    .line 425
    .line 426
    if-eqz v10, :cond_1b7

    .line 427
    .line 428
    .line 429
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 430
    move-result-object v10

    .line 431
    .line 432
    const-class v11, Ljava/lang/String;

    .line 433
    .line 434
    .line 435
    invoke-virtual {v11, v10}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 436
    move-result v10

    .line 437
    .line 438
    if-nez v10, :cond_1a4

    .line 439
    goto :goto_142

    .line 440
    .line 441
    .line 442
    :cond_1b7
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 443
    goto :goto_142

    .line 444
    .line 445
    .line 446
    :cond_1bb
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 447
    .line 448
    goto/16 :goto_23e

    .line 449
    .line 450
    :cond_1c0
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m0:Landroid/content/SharedPreferences;

    .line 451
    .line 452
    .line 453
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 454
    move-result-object p1

    .line 455
    .line 456
    .line 457
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    .line 458
    move-result p1

    .line 459
    .line 460
    if-eqz p1, :cond_23e

    .line 461
    .line 462
    const-string p1, "fontSizeStyleTheme_PDF"

    .line 463
    .line 464
    .line 465
    invoke-static {p1}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 466
    move-result-object p1

    .line 467
    .line 468
    .line 469
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 470
    move-result-object v6

    .line 471
    .line 472
    .line 473
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 474
    move-result-object v7

    .line 475
    .line 476
    .line 477
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 478
    move-result-object v8

    .line 479
    .line 480
    .line 481
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 482
    move-result-object v8

    .line 483
    move v9, v4

    .line 484
    .line 485
    .line 486
    :cond_1e3
    :goto_1e3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 487
    move-result v10

    .line 488
    .line 489
    if-eqz v10, :cond_22a

    .line 490
    .line 491
    .line 492
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 493
    move-result-object v10

    .line 494
    .line 495
    check-cast v10, Ljava/lang/String;

    .line 496
    .line 497
    const-string v11, "pdfDirection:%d"

    .line 498
    .line 499
    const-string v12, ":"

    .line 500
    .line 501
    .line 502
    invoke-virtual {v11, v12, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 503
    move-result-object v11

    .line 504
    .line 505
    aget-object v11, v11, v4

    .line 506
    .line 507
    .line 508
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 509
    move-result v11

    .line 510
    .line 511
    if-eqz v11, :cond_1e3

    .line 512
    .line 513
    new-instance v11, Ljava/lang/StringBuilder;

    .line 514
    .line 515
    const-string v12, "Found vertical scroll preference key: "

    .line 516
    .line 517
    .line 518
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 519
    .line 520
    .line 521
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 522
    move-result-object v12

    .line 523
    .line 524
    .line 525
    invoke-interface {v12}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 526
    move-result-object v12

    .line 527
    .line 528
    .line 529
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 530
    .line 531
    .line 532
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 533
    move-result-object v11

    .line 534
    .line 535
    const-string v12, "DocumentViewFragment"

    .line 536
    .line 537
    .line 538
    invoke-static {v12, v11}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    .line 540
    if-nez v9, :cond_226

    .line 541
    .line 542
    .line 543
    invoke-interface {v6, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    move-result-object v9

    .line 545
    .line 546
    check-cast v9, Ljava/lang/Boolean;

    .line 547
    .line 548
    .line 549
    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    .line 550
    move-result v9

    .line 551
    .line 552
    .line 553
    :cond_226
    invoke-interface {v7, v10}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 554
    goto :goto_1e3

    .line 555
    .line 556
    :cond_22a
    if-eqz v9, :cond_22f

    .line 557
    .line 558
    .line 559
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 560
    .line 561
    :cond_22f
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m0:Landroid/content/SharedPreferences;

    .line 562
    .line 563
    .line 564
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 565
    move-result-object p1

    .line 566
    .line 567
    const-string v6, "scrollVertically"

    .line 568
    .line 569
    .line 570
    invoke-interface {p1, v6, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 571
    move-result-object p1

    .line 572
    .line 573
    .line 574
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 575
    .line 576
    .line 577
    :cond_23e
    :goto_23e
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 578
    move-result-object p1

    .line 579
    .line 580
    .line 581
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->K(Lznh;)V

    .line 582
    .line 583
    .line 584
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 585
    move-result-object p1

    .line 586
    .line 587
    iget-object v6, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 588
    .line 589
    .line 590
    invoke-virtual {v6, p1}, Lsb6;->c(Lznh;)V

    .line 591
    .line 592
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 593
    .line 594
    new-instance v6, Lom6;

    .line 595
    .line 596
    const/16 v7, 0x9

    .line 597
    .line 598
    .line 599
    invoke-direct {v6, p0, v7}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 600
    .line 601
    iput-object v6, p1, Lsb6;->x:Lom6;

    .line 602
    .line 603
    .line 604
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->j0()Z

    .line 605
    move-result v6

    .line 606
    .line 607
    iget-object p1, p1, Lsb6;->j:Lcom/scribd/app/ui/DrawableRadioGroup;

    .line 608
    .line 609
    if-eqz p1, :cond_264

    .line 610
    .line 611
    .line 612
    invoke-virtual {p1, v6}, Lcom/scribd/app/ui/DrawableRadioGroup;->setSelectedPosition(I)V

    .line 613
    .line 614
    :cond_264
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 615
    .line 616
    new-instance v6, Lom6;

    .line 617
    .line 618
    .line 619
    invoke-direct {v6, p0, v5}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 620
    .line 621
    iput-object v6, p1, Lsb6;->w:Lom6;

    .line 622
    .line 623
    new-instance v5, Lxbc;

    .line 624
    .line 625
    .line 626
    invoke-direct {v5, p0}, Lxbc;-><init>(Ljava/lang/Object;)V

    .line 627
    .line 628
    iput-object v5, p1, Lsb6;->z:Lxbc;

    .line 629
    .line 630
    .line 631
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 632
    move-result-object p1

    .line 633
    .line 634
    .line 635
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 636
    move-result-object p1

    .line 637
    .line 638
    .line 639
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 640
    move-result-object p1

    .line 641
    .line 642
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 643
    .line 644
    const-string v6, "brightness"

    .line 645
    .line 646
    .line 647
    invoke-interface {v5, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 648
    move-result v5

    .line 649
    .line 650
    const-string v7, "Scribd"

    .line 651
    .line 652
    const/16 v8, 0x64

    .line 653
    .line 654
    const-string v9, "screen_brightness"

    .line 655
    .line 656
    const/high16 v10, 0x42c80000    # 100.0f

    .line 657
    const/4 v11, 0x0

    .line 658
    .line 659
    if-eqz v5, :cond_294

    .line 660
    goto :goto_2cb

    .line 661
    .line 662
    :cond_294
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 663
    .line 664
    cmpl-float v5, p1, v11

    .line 665
    .line 666
    iget-object v12, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 667
    .line 668
    if-lez v5, :cond_2aa

    .line 669
    mul-float/2addr p1, v10

    .line 670
    float-to-int p1, p1

    .line 671
    .line 672
    .line 673
    invoke-virtual {v12, p1}, Lsb6;->b(I)V

    .line 674
    .line 675
    .line 676
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->q(I)V

    .line 677
    .line 678
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 679
    .line 680
    .line 681
    invoke-virtual {p1, v4}, Lsb6;->a(Z)V

    .line 682
    goto :goto_2cb

    .line 683
    .line 684
    .line 685
    :cond_2aa
    invoke-virtual {v12, v1}, Lsb6;->a(Z)V

    .line 686
    .line 687
    .line 688
    :try_start_2ad
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 689
    move-result-object p1

    .line 690
    .line 691
    .line 692
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 693
    move-result-object p1

    .line 694
    .line 695
    .line 696
    invoke-static {p1, v9}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    .line 697
    move-result p1

    .line 698
    .line 699
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 700
    .line 701
    .line 702
    invoke-virtual {v5, p1}, Lsb6;->b(I)V
    :try_end_2be
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_2ad .. :try_end_2be} :catch_2bf

    .line 703
    goto :goto_2c8

    .line 704
    :catch_2bf
    move-exception p1

    .line 705
    .line 706
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 707
    .line 708
    .line 709
    invoke-virtual {v5, v8}, Lsb6;->b(I)V

    .line 710
    .line 711
    .line 712
    invoke-static {v7, v7, p1}, Lu2j;->s0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 713
    .line 714
    .line 715
    :goto_2c8
    invoke-virtual {p0, v2}, Lcom/scribd/app/viewer/DocumentViewFragment;->q(I)V

    .line 716
    .line 717
    :goto_2cb
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 718
    .line 719
    new-instance v5, Lom6;

    .line 720
    .line 721
    .line 722
    invoke-direct {v5, p0, v4}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 723
    .line 724
    iput-object v5, p1, Lsb6;->y:Lqb6;

    .line 725
    .line 726
    .line 727
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 728
    move-result-object p1

    .line 729
    .line 730
    .line 731
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 732
    move-result-object p1

    .line 733
    .line 734
    .line 735
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 736
    move-result-object p1

    .line 737
    .line 738
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 739
    .line 740
    .line 741
    invoke-interface {v5, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 742
    move-result v5

    .line 743
    .line 744
    if-eqz v5, :cond_312

    .line 745
    .line 746
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 747
    .line 748
    .line 749
    invoke-interface {p1, v6, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 750
    move-result p1

    .line 751
    .line 752
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 753
    .line 754
    .line 755
    invoke-virtual {v5, p1}, Lsb6;->b(I)V

    .line 756
    .line 757
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 758
    .line 759
    const-string v6, "auto_brightness"

    .line 760
    .line 761
    .line 762
    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 763
    move-result v4

    .line 764
    .line 765
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 766
    .line 767
    .line 768
    invoke-virtual {v5, v4}, Lsb6;->a(Z)V

    .line 769
    .line 770
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 771
    .line 772
    .line 773
    invoke-virtual {v5, p1}, Lsb6;->b(I)V

    .line 774
    .line 775
    iget-object v5, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 776
    .line 777
    .line 778
    invoke-virtual {v5, v4}, Lsb6;->a(Z)V

    .line 779
    .line 780
    if-eqz v4, :cond_30d

    .line 781
    goto :goto_30e

    .line 782
    :cond_30d
    move v2, p1

    .line 783
    .line 784
    .line 785
    :goto_30e
    invoke-virtual {p0, v2}, Lcom/scribd/app/viewer/DocumentViewFragment;->q(I)V

    .line 786
    goto :goto_353

    .line 787
    .line 788
    :cond_312
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 789
    .line 790
    cmpl-float v5, p1, v11

    .line 791
    .line 792
    iget-object v6, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 793
    .line 794
    if-lez v5, :cond_332

    .line 795
    mul-float/2addr p1, v10

    .line 796
    float-to-int p1, p1

    .line 797
    .line 798
    .line 799
    invoke-virtual {v6, p1}, Lsb6;->b(I)V

    .line 800
    .line 801
    .line 802
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->q(I)V

    .line 803
    .line 804
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 805
    .line 806
    .line 807
    invoke-virtual {v2, v4}, Lsb6;->a(Z)V

    .line 808
    .line 809
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 810
    .line 811
    .line 812
    invoke-virtual {v2, p1}, Lsb6;->b(I)V

    .line 813
    .line 814
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 815
    .line 816
    .line 817
    invoke-virtual {p1, v4}, Lsb6;->a(Z)V

    .line 818
    goto :goto_353

    .line 819
    .line 820
    .line 821
    :cond_332
    invoke-virtual {v6, v1}, Lsb6;->a(Z)V

    .line 822
    .line 823
    .line 824
    :try_start_335
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 825
    move-result-object p1

    .line 826
    .line 827
    .line 828
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 829
    move-result-object p1

    .line 830
    .line 831
    .line 832
    invoke-static {p1, v9}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    .line 833
    move-result v8
    :try_end_341
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_335 .. :try_end_341} :catch_342

    .line 834
    goto :goto_346

    .line 835
    :catch_342
    move-exception p1

    .line 836
    .line 837
    .line 838
    invoke-static {v7, v7, p1}, Lu2j;->s0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 839
    .line 840
    :goto_346
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 841
    .line 842
    .line 843
    invoke-virtual {p1, v1}, Lsb6;->a(Z)V

    .line 844
    .line 845
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 846
    .line 847
    .line 848
    invoke-virtual {p1, v8}, Lsb6;->b(I)V

    .line 849
    .line 850
    .line 851
    invoke-virtual {p0, v2}, Lcom/scribd/app/viewer/DocumentViewFragment;->q(I)V

    .line 852
    .line 853
    :goto_353
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 854
    .line 855
    new-instance v2, Lkfc;

    .line 856
    .line 857
    .line 858
    invoke-direct {v2, p0}, Lkfc;-><init>(Ljava/lang/Object;)V

    .line 859
    .line 860
    iput-object v2, p1, Lsb6;->y:Lqb6;

    .line 861
    .line 862
    .line 863
    invoke-static {v0}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 864
    move-result-object p1

    .line 865
    .line 866
    new-instance v0, Ljava/lang/StringBuilder;

    .line 867
    .line 868
    const-string v2, "fallbackpage_"

    .line 869
    .line 870
    .line 871
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 872
    .line 873
    iget v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 874
    .line 875
    .line 876
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 877
    .line 878
    .line 879
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 880
    move-result-object v0

    .line 881
    .line 882
    .line 883
    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 884
    move-result v2

    .line 885
    .line 886
    if-eqz v2, :cond_381

    .line 887
    .line 888
    .line 889
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 890
    move-result-object p1

    .line 891
    .line 892
    .line 893
    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 894
    move-result-object p1

    .line 895
    .line 896
    .line 897
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 898
    .line 899
    :cond_381
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 900
    .line 901
    iget v0, p1, Lscf;->B:I

    .line 902
    .line 903
    if-eqz v0, :cond_395

    .line 904
    .line 905
    iget v0, p1, Lscf;->K:I

    .line 906
    .line 907
    if-nez v0, :cond_38c

    .line 908
    goto :goto_395

    .line 909
    .line 910
    :cond_38c
    new-instance p1, Lig1;

    .line 911
    .line 912
    .line 913
    invoke-direct {p1, v1, p0}, Lig1;-><init>(ILjava/lang/Object;)V

    .line 914
    .line 915
    .line 916
    invoke-static {p1, v3}, Lkp5;->b(Lip5;Ly7i;)V

    .line 917
    goto :goto_39a

    .line 918
    .line 919
    :cond_395
    :goto_395
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j0:Lv77;

    .line 920
    .line 921
    .line 922
    invoke-virtual {v0, p1}, Lv77;->a(Lscf;)V

    .line 923
    .line 924
    :goto_39a
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 925
    .line 926
    iget-object p0, p0, Lsb6;->A:Lay8;

    .line 927
    .line 928
    iput-boolean v1, p0, Lay8;->d:Z

    .line 929
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .registers 9

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 4
    .line 5
    const/16 v0, 0x13

    .line 6
    .line 7
    if-ne p1, v0, :cond_b

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o()V

    .line 11
    return-void

    .line 12
    :cond_b
    const/4 v0, 0x6

    .line 13
    .line 14
    if-ne p1, v0, :cond_76

    .line 15
    const/4 p1, -0x1

    .line 16
    .line 17
    if-ne p2, p1, :cond_5d

    .line 18
    .line 19
    if-eqz p3, :cond_5d

    .line 20
    .line 21
    const-string p1, "note_action"

    .line 22
    .line 23
    .line 24
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    move-result-object p1

    .line 26
    .line 27
    const-string p2, "delete_pressed"

    .line 28
    .line 29
    .line 30
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    move-result p1

    .line 32
    .line 33
    iget-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 34
    const/4 v0, 0x0

    .line 35
    .line 36
    if-eqz p1, :cond_38

    .line 37
    .line 38
    iget-object p1, p2, Loxb;->f:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p1, Lg10;

    .line 41
    .line 42
    if-eqz p1, :cond_4f

    .line 43
    .line 44
    iget-wide v1, p1, Lg10;->m:J

    .line 45
    .line 46
    const-wide/16 v3, -0x1

    .line 47
    .line 48
    cmp-long p3, v1, v3

    .line 49
    .line 50
    if-eqz p3, :cond_4f

    .line 51
    .line 52
    .line 53
    invoke-virtual {p2, p1}, Loxb;->h(Lg10;)V

    .line 54
    .line 55
    iput-object v0, p2, Loxb;->f:Ljava/lang/Object;

    .line 56
    goto :goto_4f

    .line 57
    .line 58
    :cond_38
    const-string p1, "note_content"

    .line 59
    .line 60
    .line 61
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    move-result-object p1

    .line 63
    .line 64
    iget-object p3, p2, Loxb;->f:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast p3, Lg10;

    .line 67
    .line 68
    if-eqz p3, :cond_4f

    .line 69
    .line 70
    iput-object p1, p3, Lg10;->k:Ljava/lang/String;

    .line 71
    .line 72
    new-instance p1, Lig1;

    .line 73
    const/4 p3, 0x5

    .line 74
    .line 75
    .line 76
    invoke-direct {p1, p3, p2}, Lig1;-><init>(ILjava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    invoke-static {p1, v0}, Lkp5;->b(Lip5;Ly7i;)V

    .line 80
    .line 81
    :cond_4f
    :goto_4f
    new-instance p1, Lrm6;

    .line 82
    const/4 p2, 0x0

    .line 83
    .line 84
    .line 85
    invoke-direct {p1, p0, p2}, Lrm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 86
    .line 87
    const-wide/16 p2, 0x64

    .line 88
    .line 89
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->h1:Landroid/os/Handler;

    .line 90
    .line 91
    .line 92
    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 93
    return-void

    .line 94
    .line 95
    :cond_5d
    new-instance p0, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    const-string p1, "problem on editing a note: resultCode="

    .line 98
    .line 99
    .line 100
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    const-string p1, " data="

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    move-result-object p0

    .line 116
    .line 117
    .line 118
    invoke-static {p0}, Lu2j;->G(Ljava/lang/String;)V

    .line 119
    :cond_76
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 8

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 4
    .line 5
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 9
    move-result-object v0

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, v0}, Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;->a(Landroid/content/Context;)V

    .line 13
    .line 14
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 15
    .line 16
    iget-object v0, p1, Lfn6;->a:Lik1;

    .line 17
    .line 18
    iget-object v0, v0, Ln5;->b:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Landroid/view/ViewGroup;

    .line 21
    .line 22
    iget-object p1, p1, Lfn6;->b:Lkei;

    .line 23
    .line 24
    iget-object p1, p1, Ln5;->b:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Landroid/view/ViewGroup;

    .line 27
    .line 28
    if-eqz v0, :cond_72

    .line 29
    .line 30
    if-eqz p1, :cond_72

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 37
    move-result-object p1

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    .line 41
    move-result-object p1

    .line 42
    .line 43
    .line 44
    const v1, 0x7f0d02a2

    .line 45
    const/4 v2, 0x0

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 49
    move-result-object p1

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 53
    .line 54
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 55
    .line 56
    .line 57
    const v1, 0x7f0a0afc

    .line 58
    .line 59
    .line 60
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 61
    move-result-object p1

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 65
    move-result-object v1

    .line 66
    .line 67
    iget-object v2, v0, Lfn6;->b:Lkei;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v2}, Ln5;->O1()Z

    .line 71
    move-result v2

    .line 72
    .line 73
    iget-object v3, v0, Lfn6;->b:Lkei;

    .line 74
    .line 75
    iget v3, v3, Lkei;->h:I

    .line 76
    .line 77
    new-instance v4, Lkei;

    .line 78
    .line 79
    check-cast p1, Landroid/view/ViewGroup;

    .line 80
    .line 81
    iget-object v5, v0, Lfn6;->d:Lbgi;

    .line 82
    .line 83
    .line 84
    invoke-direct {v4, p1, v5}, Lkei;-><init>(Landroid/view/ViewGroup;Lbgi;)V

    .line 85
    .line 86
    iput-object v4, v0, Lfn6;->b:Lkei;

    .line 87
    .line 88
    iput v3, v4, Lkei;->h:I

    .line 89
    .line 90
    if-eqz v1, :cond_5d

    .line 91
    .line 92
    .line 93
    invoke-virtual {v4, v1}, Lkei;->Z1(Lxnh;)V

    .line 94
    .line 95
    :cond_5d
    iget-object p1, v0, Lfn6;->a:Lik1;

    .line 96
    .line 97
    .line 98
    invoke-virtual {p1}, Ln5;->O1()Z

    .line 99
    move-result p1

    .line 100
    .line 101
    if-eqz p1, :cond_6d

    .line 102
    .line 103
    if-eqz v2, :cond_6d

    .line 104
    .line 105
    iget-object p1, v0, Lfn6;->b:Lkei;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1}, Lkei;->U1()V

    .line 109
    goto :goto_72

    .line 110
    .line 111
    :cond_6d
    iget-object p1, v0, Lfn6;->b:Lkei;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p1}, Ln5;->J1()V

    .line 115
    .line 116
    :cond_72
    :goto_72
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 117
    .line 118
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 122
    .line 123
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 124
    .line 125
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 126
    .line 127
    .line 128
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D0()Z

    .line 132
    .line 133
    .line 134
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->e0()V

    .line 135
    .line 136
    .line 137
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 138
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0391()V

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 4
    .line 5
    sget-object p1, Lcr1;->k:Lv85;

    .line 6
    .line 7
    iget-object v0, p1, Lv85;->l0:Ldagger/internal/Provider;

    .line 8
    .line 9
    .line 10
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    check-cast v0, Lycf;

    .line 14
    .line 15
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s:Lycf;

    .line 16
    .line 17
    iget-object v0, p1, Lv85;->g3:Ldagger/internal/Provider;

    .line 18
    .line 19
    .line 20
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    check-cast v0, Lsnh;

    .line 24
    .line 25
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->t:Lsnh;

    .line 26
    .line 27
    iget-object v0, p1, Lv85;->f3:Ldagger/internal/Provider;

    .line 28
    .line 29
    .line 30
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    check-cast v0, La10;

    .line 34
    .line 35
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->u:La10;

    .line 36
    .line 37
    iget-object v0, p1, Lv85;->I:Ldagger/internal/Provider;

    .line 38
    .line 39
    .line 40
    invoke-interface {v0}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 41
    move-result-object v0

    .line 42
    .line 43
    check-cast v0, Lmob;

    .line 44
    .line 45
    iget-object p1, p1, Lv85;->Q0:Ldagger/internal/Provider;

    .line 46
    .line 47
    .line 48
    invoke-interface {p1}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 49
    move-result-object p1

    .line 50
    .line 51
    check-cast p1, Lgk6;

    .line 52
    .line 53
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->v:Lgk6;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 57
    move-result-object p1

    .line 58
    .line 59
    .line 60
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    new-instance v0, Lng1;

    .line 63
    const/4 v1, 0x1

    .line 64
    .line 65
    .line 66
    invoke-direct {v0, v1, p1}, Lng1;-><init>(ILjava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->addOnBackStackChangedListener(Lyi8;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->setRetainInstance(Z)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireArguments()Landroid/os/Bundle;

    .line 76
    move-result-object p1

    .line 77
    .line 78
    const-string v0, "doc_id"

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 82
    move-result v0

    .line 83
    .line 84
    iput v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 85
    .line 86
    const-string v0, "document"

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 90
    move-result-object v0

    .line 91
    .line 92
    check-cast v0, Lscf;

    .line 93
    .line 94
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 95
    .line 96
    const-string v0, "referrer"

    .line 97
    .line 98
    .line 99
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    move-result-object v0

    .line 101
    .line 102
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->K:Ljava/lang/String;

    .line 103
    .line 104
    const-string v0, "annotation"

    .line 105
    .line 106
    .line 107
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 108
    move-result-object p1

    .line 109
    .line 110
    check-cast p1, Lg10;

    .line 111
    .line 112
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->N:Lg10;

    .line 113
    .line 114
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 115
    .line 116
    sget-object v0, Lbgi;->B:Lbgi;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 120
    move-result-object v0

    .line 121
    .line 122
    .line 123
    invoke-static {p1, v0}, Lu61;->E(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Lj8;

    .line 124
    move-result-object p1

    .line 125
    .line 126
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 127
    .line 128
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->v:Lgk6;

    .line 129
    .line 130
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->x()Ljava/util/List;

    .line 134
    move-result-object v1

    .line 135
    .line 136
    .line 137
    invoke-virtual {p1, v0, v1}, Lgk6;->w(Lscf;Ljava/util/List;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 141
    move-result-object p1

    .line 142
    .line 143
    .line 144
    const v0, 0x7f010025

    .line 145
    .line 146
    .line 147
    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    .line 148
    move-result-object p1

    .line 149
    .line 150
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->c0:Landroid/view/animation/Animation;

    .line 151
    .line 152
    .line 153
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 154
    move-result-object p1

    .line 155
    .line 156
    .line 157
    const v0, 0x7f010029

    .line 158
    .line 159
    .line 160
    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    .line 161
    move-result-object p1

    .line 162
    .line 163
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->d0:Landroid/view/animation/Animation;

    .line 164
    .line 165
    .line 166
    invoke-static {}, Lxz3;->D()Lxz3;

    .line 167
    move-result-object p1

    .line 168
    .line 169
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->e0:Lxz3;

    .line 170
    .line 171
    new-instance p1, Ljg1;

    .line 172
    .line 173
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 174
    .line 175
    .line 176
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 177
    .line 178
    iput-object v0, p1, Ljg1;->a:Lscf;

    .line 179
    .line 180
    iput-object p0, p1, Ljg1;->b:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 181
    .line 182
    new-instance v0, Losh;

    .line 183
    .line 184
    .line 185
    invoke-direct {v0}, Losh;-><init>()V

    .line 186
    .line 187
    iput-object v0, p1, Ljg1;->c:Losh;

    .line 188
    .line 189
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->f0:Ljg1;

    .line 190
    .line 191
    new-instance v0, Lwi1;

    .line 192
    .line 193
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 194
    .line 195
    iget v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 196
    .line 197
    .line 198
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 199
    .line 200
    .line 201
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 202
    .line 203
    iput-object p1, v0, Lwi1;->e:Ljava/lang/Object;

    .line 204
    .line 205
    iput-object v1, v0, Lwi1;->f:Ljava/lang/Object;

    .line 206
    .line 207
    iput v2, v0, Lwi1;->b:I

    .line 208
    .line 209
    new-instance p1, Lepj;

    .line 210
    .line 211
    const/16 v1, 0x14

    .line 212
    .line 213
    .line 214
    invoke-direct {p1, v2, v1}, Lepj;-><init>(II)V

    .line 215
    .line 216
    iput-object p1, v0, Lwi1;->g:Ljava/lang/Object;

    .line 217
    .line 218
    new-instance p1, Losh;

    .line 219
    .line 220
    .line 221
    invoke-direct {p1}, Losh;-><init>()V

    .line 222
    .line 223
    iput-object p1, v0, Lwi1;->h:Ljava/lang/Object;

    .line 224
    .line 225
    new-instance p1, Lb1;

    .line 226
    .line 227
    const/16 v1, 0x10

    .line 228
    .line 229
    .line 230
    invoke-direct {p1, v1, v0}, Lb1;-><init>(ILjava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    invoke-static {p1}, Lkla;->b(Lkotlin/jvm/functions/Function0;)Lj8h;

    .line 234
    move-result-object p1

    .line 235
    .line 236
    iput-object p1, v0, Lwi1;->i:Ljava/io/Serializable;

    .line 237
    .line 238
    iput-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->o0:Lwi1;

    .line 239
    .line 240
    new-instance p1, Lwm6;

    .line 241
    .line 242
    .line 243
    invoke-direct {p1, p0}, Lwm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;)V

    .line 244
    .line 245
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->n0:Lwm6;

    .line 246
    .line 247
    .line 248
    invoke-static {}, Lvk7;->b()Lvk7;

    .line 249
    move-result-object p1

    .line 250
    .line 251
    .line 252
    invoke-virtual {p1, p0}, Lvk7;->i(Ljava/lang/Object;)V

    .line 253
    .line 254
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 255
    .line 256
    iget-object p1, p1, Lscf;->n:Ljava/lang/Boolean;

    .line 257
    .line 258
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 259
    .line 260
    if-eqz p1, :cond_108

    .line 261
    goto :goto_109

    .line 262
    :cond_108
    move-object p1, v0

    .line 263
    .line 264
    .line 265
    :goto_109
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 266
    move-result p1

    .line 267
    .line 268
    if-eqz p1, :cond_128

    .line 269
    .line 270
    new-instance p1, Ljava/lang/StringBuilder;

    .line 271
    .line 272
    const-string v0, "Document is right to left; document id "

    .line 273
    .line 274
    .line 275
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 278
    .line 279
    .line 280
    invoke-virtual {v0}, Lscf;->k()I

    .line 281
    move-result v0

    .line 282
    .line 283
    .line 284
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 288
    move-result-object p1

    .line 289
    .line 290
    const-string v0, "DocumentViewFragment"

    .line 291
    .line 292
    .line 293
    invoke-static {v0, p1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    .line 295
    :cond_128
    const-string p1, "fontSizeStyleTheme_PDF"

    .line 296
    .line 297
    .line 298
    invoke-static {p1}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 299
    move-result-object p1

    .line 300
    .line 301
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j1:Landroid/content/SharedPreferences;

    .line 302
    .line 303
    const-string p1, "readerUnity"

    .line 304
    .line 305
    .line 306
    invoke-static {p1}, Ly5b;->p(Ljava/lang/String;)Landroid/content/SharedPreferences;

    .line 307
    move-result-object p1

    .line 308
    .line 309
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m0:Landroid/content/SharedPreferences;

    .line 310
    .line 311
    .line 312
    invoke-interface {p0}, Lrqi;->getViewModelStore()Lqqi;

    .line 313
    move-result-object p1

    .line 314
    .line 315
    .line 316
    invoke-interface {p0}, Lhz8;->getDefaultViewModelProviderFactory()Loqi;

    .line 317
    move-result-object v0

    .line 318
    .line 319
    .line 320
    invoke-interface {p0}, Lhz8;->getDefaultViewModelCreationExtras()La35;

    .line 321
    move-result-object v1

    .line 322
    .line 323
    .line 324
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 325
    .line 326
    .line 327
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 331
    .line 332
    new-instance v2, Lebf;

    .line 333
    .line 334
    .line 335
    invoke-direct {v2, p1, v0, v1}, Lebf;-><init>(Lqqi;Loqi;La35;)V

    .line 336
    .line 337
    const-class p1, Lwce;

    .line 338
    .line 339
    sget-object v0, Lije;->a:Ljje;

    .line 340
    .line 341
    .line 342
    invoke-virtual {v0, p1}, Ljje;->b(Ljava/lang/Class;)Lx4a;

    .line 343
    move-result-object p1

    .line 344
    .line 345
    .line 346
    invoke-interface {p1}, Lx4a;->r()Ljava/lang/String;

    .line 347
    move-result-object v0

    .line 348
    .line 349
    if-eqz v0, :cond_1a0

    .line 350
    .line 351
    const-string v1, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    .line 352
    .line 353
    .line 354
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 355
    move-result-object v0

    .line 356
    .line 357
    .line 358
    invoke-virtual {v2, p1, v0}, Lebf;->k(Lx4a;Ljava/lang/String;)Lfqi;

    .line 359
    move-result-object p1

    .line 360
    .line 361
    check-cast p1, Lwce;

    .line 362
    .line 363
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 364
    .line 365
    .line 366
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 367
    move-result-object p1

    .line 368
    .line 369
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->P:Ljava/util/UUID;

    .line 370
    .line 371
    new-instance p1, Lnm6;

    .line 372
    .line 373
    .line 374
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 375
    .line 376
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->K:Ljava/lang/String;

    .line 377
    .line 378
    iput-object v0, p1, Lnm6;->m:Ljava/lang/String;

    .line 379
    .line 380
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 381
    .line 382
    iput v0, p1, Lnm6;->g:I

    .line 383
    .line 384
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 385
    .line 386
    const-string v1, "document_type"

    .line 387
    .line 388
    .line 389
    invoke-virtual {v0, v1}, Ltdf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 390
    move-result-object v0

    .line 391
    .line 392
    iput-object v0, p1, Lnm6;->i:Ljava/lang/String;

    .line 393
    .line 394
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 395
    .line 396
    iput-object v0, p1, Lnm6;->k:Lscf;

    .line 397
    .line 398
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->P:Ljava/util/UUID;

    .line 399
    .line 400
    iput-object v0, p1, Lnm6;->j:Ljava/util/UUID;

    .line 401
    .line 402
    const-string v0, "pdf"

    .line 403
    .line 404
    iput-object v0, p1, Lnm6;->h:Ljava/lang/String;

    .line 405
    .line 406
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 407
    const/4 p1, 0x2

    .line 408
    .line 409
    iput p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 410
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0392()V

    return-void

    .line 411
    .line 412
    :cond_1a0
    const-string p0, "Local and anonymous classes can not be ViewModels"

    .line 413
    .line 414
    .line 415
    invoke-static {p0}, Lcp1;->j(Ljava/lang/String;)V

    .line 416
    invoke-static {}, Lcom/hitel/scribdlocal/ReaderDexTrace;->m0393()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    if-nez v0, :cond_f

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
    .line 18
    :cond_f
    const v0, 0x7f0f001a

    .line 19
    .line 20
    .line 21
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->i0()V

    .line 25
    .line 26
    .line 27
    const p2, 0x7f0a04c5

    .line 28
    .line 29
    .line 30
    invoke-interface {p1, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 31
    move-result-object p2

    .line 32
    .line 33
    iput-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X:Landroid/view/MenuItem;

    .line 34
    .line 35
    .line 36
    const p2, 0x7f0a04c1

    .line 37
    .line 38
    .line 39
    invoke-interface {p1, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 40
    move-result-object p1

    .line 41
    .line 42
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Y:Landroid/view/MenuItem;

    .line 43
    .line 44
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 45
    .line 46
    iget-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, p2}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->setupMenu(Lscf;)V

    .line 50
    .line 51
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 52
    .line 53
    iget-object p1, p1, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->n:Landroid/view/View;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->N()Z

    .line 57
    move-result p2

    .line 58
    .line 59
    const/16 v0, 0x8

    .line 60
    const/4 v1, 0x0

    .line 61
    .line 62
    if-eqz p2, :cond_40

    .line 63
    move p2, v1

    .line 64
    goto :goto_41

    .line 65
    :cond_40
    move p2, v0

    .line 66
    .line 67
    .line 68
    :goto_41
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 69
    .line 70
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 71
    .line 72
    iget-object p0, p0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->s:Landroid/view/View;

    .line 73
    .line 74
    sget-object p1, Lbgi;->B:Lbgi;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Lbgi;->k()Z

    .line 78
    move-result p1

    .line 79
    .line 80
    if-eqz p1, :cond_51

    .line 81
    move v0, v1

    .line 82
    .line 83
    .line 84
    :cond_51
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 85
    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 15

    .line 1
    .line 2
    .line 3
    const p3, 0x7f0d02ac

    .line 4
    const/4 v0, 0x0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 8
    move-result-object p1

    .line 9
    .line 10
    check-cast p1, Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 11
    .line 12
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 13
    .line 14
    .line 15
    const p2, 0x7f0a08a1

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 19
    move-result-object p1

    .line 20
    .line 21
    check-cast p1, Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 22
    .line 23
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->q0:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 27
    move-result-object p1

    .line 28
    .line 29
    .line 30
    const p2, 0x7f0a0aa3

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 34
    move-result-object p1

    .line 35
    .line 36
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->W:Landroid/view/View;

    .line 37
    .line 38
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 39
    .line 40
    .line 41
    const p2, 0x7f0a0439

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 45
    move-result-object p1

    .line 46
    .line 47
    check-cast p1, Lcom/scribd/app/viewer/JumpBackTab;

    .line 48
    .line 49
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->w:Lcom/scribd/app/viewer/JumpBackTab;

    .line 50
    .line 51
    new-instance p2, Lu1a;

    .line 52
    .line 53
    .line 54
    invoke-direct {p2, p1}, Lu1a;-><init>(Lcom/scribd/app/viewer/JumpBackTab;)V

    .line 55
    .line 56
    iput-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->x:Lu1a;

    .line 57
    .line 58
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 59
    .line 60
    .line 61
    const p2, 0x7f0a0885

    .line 62
    .line 63
    .line 64
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 65
    move-result-object p1

    .line 66
    .line 67
    check-cast p1, Lcom/scribd/app/ui/HistorySeekBar;

    .line 68
    .line 69
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->z:Lcom/scribd/app/ui/HistorySeekBar;

    .line 70
    .line 71
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->q0:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 72
    const/4 p3, 0x1

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1, p3}, Lcom/scribd/app/ui/ScrollDetectingFrameLayout;->setScrollListenersEnabled(Z)V

    .line 76
    .line 77
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 78
    .line 79
    .line 80
    const v1, 0x7f0a03d7

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 84
    move-result-object p1

    .line 85
    .line 86
    check-cast p1, Landroid/widget/ImageView;

    .line 87
    .line 88
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 89
    .line 90
    new-instance v1, Lqm6;

    .line 91
    const/4 v2, 0x6

    .line 92
    .line 93
    .line 94
    invoke-direct {v1, p0, v2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    .line 99
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 100
    .line 101
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 102
    .line 103
    iget-object p1, p1, Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;->a:Ljava/util/HashSet;

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 110
    move-result-object p1

    .line 111
    .line 112
    .line 113
    const v1, 0x7f080144

    .line 114
    .line 115
    .line 116
    invoke-static {p1, v1}, Lql1;->A(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 117
    move-result-object p1

    .line 118
    .line 119
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    .line 120
    .line 121
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->A:Landroid/graphics/drawable/LayerDrawable;

    .line 122
    .line 123
    .line 124
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 125
    move-result-object p1

    .line 126
    .line 127
    .line 128
    const v1, 0x7f0801ef

    .line 129
    .line 130
    .line 131
    invoke-static {p1, v1}, Lql1;->A(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 132
    move-result-object p1

    .line 133
    .line 134
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->B:Landroid/graphics/drawable/Drawable;

    .line 135
    .line 136
    .line 137
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 138
    move-result-object p1

    .line 139
    .line 140
    .line 141
    const v1, 0x7f0801ee

    .line 142
    .line 143
    .line 144
    invoke-static {p1, v1}, Lql1;->A(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 145
    move-result-object p1

    .line 146
    .line 147
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->C:Landroid/graphics/drawable/Drawable;

    .line 148
    .line 149
    .line 150
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 151
    move-result-object p1

    .line 152
    .line 153
    .line 154
    const v1, 0x7f0801ec

    .line 155
    .line 156
    .line 157
    invoke-static {p1, v1}, Lql1;->A(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 158
    move-result-object p1

    .line 159
    .line 160
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->D:Landroid/graphics/drawable/Drawable;

    .line 161
    .line 162
    .line 163
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    .line 164
    move-result-object p1

    .line 165
    .line 166
    .line 167
    const v1, 0x7f0801ed

    .line 168
    .line 169
    .line 170
    invoke-static {p1, v1}, Lql1;->A(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 171
    move-result-object p1

    .line 172
    .line 173
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->E:Landroid/graphics/drawable/Drawable;

    .line 174
    .line 175
    .line 176
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 177
    move-result-object p1

    .line 178
    .line 179
    .line 180
    const v1, 0x7f01002b

    .line 181
    .line 182
    .line 183
    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    .line 184
    move-result-object p1

    .line 185
    .line 186
    .line 187
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 188
    move-result-object v1

    .line 189
    .line 190
    .line 191
    const v2, 0x7f01002c

    .line 192
    .line 193
    .line 194
    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    .line 195
    move-result-object v1

    .line 196
    .line 197
    new-instance v2, Lfn6;

    .line 198
    .line 199
    iget-object v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 200
    .line 201
    .line 202
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    .line 203
    move-result-object v4

    .line 204
    .line 205
    sget-object v5, Lbgi;->B:Lbgi;

    .line 206
    .line 207
    .line 208
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 209
    .line 210
    sget-object v6, Lcr1;->k:Lv85;

    .line 211
    .line 212
    iget-object v6, v6, Lv85;->o1:Ldagger/internal/Provider;

    .line 213
    .line 214
    .line 215
    invoke-interface {v6}, Ldagger/internal/Provider;->get()Ljava/lang/Object;

    .line 216
    move-result-object v6

    .line 217
    .line 218
    check-cast v6, Lca5;

    .line 219
    .line 220
    .line 221
    const v6, 0x7f0a0148

    .line 222
    .line 223
    .line 224
    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 225
    move-result-object v6

    .line 226
    .line 227
    check-cast v6, Lcom/scribd/app/ui/TouchDetectingLinearLayout;

    .line 228
    .line 229
    new-instance v7, Lik1;

    .line 230
    .line 231
    .line 232
    invoke-direct {v7, v0, v6}, Ln5;-><init>(ILjava/lang/Object;)V

    .line 233
    .line 234
    .line 235
    const v8, 0x7f0a0147

    .line 236
    .line 237
    .line 238
    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 239
    move-result-object v8

    .line 240
    .line 241
    iput-object v8, v7, Lik1;->c:Landroid/view/View;

    .line 242
    .line 243
    .line 244
    const v8, 0x7f0a05bc

    .line 245
    .line 246
    .line 247
    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 248
    move-result-object v9

    .line 249
    .line 250
    iput-object v9, v7, Lik1;->d:Landroid/view/View;

    .line 251
    .line 252
    .line 253
    const v9, 0x7f0a0ab9

    .line 254
    .line 255
    .line 256
    invoke-virtual {v6, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 257
    move-result-object v9

    .line 258
    .line 259
    iput-object v9, v7, Lik1;->e:Landroid/view/View;

    .line 260
    .line 261
    .line 262
    const v9, 0x7f0a0881

    .line 263
    .line 264
    .line 265
    invoke-virtual {v6, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 266
    move-result-object v9

    .line 267
    .line 268
    check-cast v9, Landroid/widget/TextView;

    .line 269
    .line 270
    iput-object v9, v7, Lik1;->g:Landroid/widget/TextView;

    .line 271
    .line 272
    .line 273
    const v9, 0x7f0a0882

    .line 274
    .line 275
    .line 276
    invoke-virtual {v6, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 277
    move-result-object v9

    .line 278
    .line 279
    check-cast v9, Landroid/widget/TextView;

    .line 280
    .line 281
    iput-object v9, v7, Lik1;->h:Landroid/widget/TextView;

    .line 282
    .line 283
    .line 284
    const v9, 0x7f0a0985

    .line 285
    .line 286
    .line 287
    invoke-virtual {v6, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 288
    move-result-object v9

    .line 289
    .line 290
    check-cast v9, Landroid/widget/ImageView;

    .line 291
    .line 292
    iput-object v9, v7, Lik1;->f:Landroid/widget/ImageView;

    .line 293
    .line 294
    .line 295
    invoke-virtual {v6, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 296
    move-result-object p2

    .line 297
    .line 298
    check-cast p2, Lcom/scribd/app/ui/HistorySeekBar;

    .line 299
    .line 300
    iput-object p2, v7, Lik1;->i:Lcom/scribd/app/ui/HistorySeekBar;

    .line 301
    .line 302
    iput-object v7, v2, Lfn6;->a:Lik1;

    .line 303
    .line 304
    const/16 p2, 0x8

    .line 305
    .line 306
    .line 307
    invoke-virtual {v6, p2}, Landroid/view/View;->setVisibility(I)V

    .line 308
    .line 309
    .line 310
    const v7, 0x7f0a0afc

    .line 311
    .line 312
    .line 313
    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 314
    move-result-object v7

    .line 315
    .line 316
    check-cast v7, Landroid/view/ViewGroup;

    .line 317
    .line 318
    new-instance v9, Lkei;

    .line 319
    .line 320
    .line 321
    invoke-direct {v9, v7, v5}, Lkei;-><init>(Landroid/view/ViewGroup;Lbgi;)V

    .line 322
    .line 323
    iput-object v9, v2, Lfn6;->b:Lkei;

    .line 324
    .line 325
    .line 326
    const v7, 0x7f0a01a1

    .line 327
    .line 328
    .line 329
    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 330
    move-result-object v3

    .line 331
    .line 332
    check-cast v3, Landroid/view/ViewGroup;

    .line 333
    .line 334
    new-instance v7, Lax3;

    .line 335
    .line 336
    .line 337
    invoke-direct {v7, v0, v3}, Ln5;-><init>(ILjava/lang/Object;)V

    .line 338
    .line 339
    .line 340
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 341
    .line 342
    .line 343
    const v9, 0x7f0a01a2

    .line 344
    .line 345
    .line 346
    invoke-virtual {v3, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 347
    move-result-object v9

    .line 348
    .line 349
    iput-object v9, v7, Lax3;->c:Landroid/view/View;

    .line 350
    .line 351
    .line 352
    const v10, 0x7f0a0096

    .line 353
    .line 354
    .line 355
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 356
    move-result-object v10

    .line 357
    .line 358
    iput-object v10, v7, Lax3;->d:Landroid/view/View;

    .line 359
    .line 360
    .line 361
    const v10, 0x7f0a01a6

    .line 362
    .line 363
    .line 364
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 365
    move-result-object v10

    .line 366
    .line 367
    check-cast v10, Landroid/widget/ImageView;

    .line 368
    .line 369
    iput-object v10, v7, Lax3;->e:Landroid/widget/ImageView;

    .line 370
    .line 371
    .line 372
    const v10, 0x7f0a01a5

    .line 373
    .line 374
    .line 375
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 376
    move-result-object v10

    .line 377
    .line 378
    check-cast v10, Landroid/widget/TextView;

    .line 379
    .line 380
    iput-object v10, v7, Lax3;->f:Landroid/widget/TextView;

    .line 381
    .line 382
    .line 383
    const v10, 0x7f0a0097

    .line 384
    .line 385
    .line 386
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 387
    move-result-object v10

    .line 388
    .line 389
    check-cast v10, Landroid/widget/TextView;

    .line 390
    .line 391
    iput-object v10, v7, Lax3;->g:Landroid/widget/TextView;

    .line 392
    .line 393
    .line 394
    const v10, 0x7f0a0ab7

    .line 395
    .line 396
    .line 397
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 398
    move-result-object v10

    .line 399
    .line 400
    iput-object v10, v7, Lax3;->h:Landroid/view/View;

    .line 401
    .line 402
    .line 403
    const v10, 0x7f0a01a0

    .line 404
    .line 405
    .line 406
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 407
    move-result-object v10

    .line 408
    .line 409
    iput-object v10, v7, Lax3;->i:Landroid/view/View;

    .line 410
    .line 411
    .line 412
    const v10, 0x7f0a0565

    .line 413
    .line 414
    .line 415
    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 416
    move-result-object v10

    .line 417
    .line 418
    check-cast v10, Landroid/widget/ImageView;

    .line 419
    .line 420
    iput-object v10, v7, Lax3;->j:Landroid/widget/ImageView;

    .line 421
    .line 422
    new-instance v10, Loof;

    .line 423
    .line 424
    .line 425
    invoke-direct {v10, p3}, Loof;-><init>(I)V

    .line 426
    .line 427
    .line 428
    invoke-virtual {v3, v10}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 429
    .line 430
    iput-object v7, v2, Lfn6;->c:Lax3;

    .line 431
    .line 432
    iput-object v4, v2, Lfn6;->g:Landroid/content/res/Resources;

    .line 433
    .line 434
    iput-object p1, v2, Lfn6;->j:Landroid/view/animation/Animation;

    .line 435
    .line 436
    iput-object v1, v2, Lfn6;->k:Landroid/view/animation/Animation;

    .line 437
    .line 438
    iput-object v5, v2, Lfn6;->d:Lbgi;

    .line 439
    .line 440
    .line 441
    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 442
    .line 443
    .line 444
    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 445
    .line 446
    .line 447
    invoke-virtual {v6, v2}, Lcom/scribd/app/ui/TouchDetectingLinearLayout;->setOnTouchEventListener(Levh;)V

    .line 448
    .line 449
    .line 450
    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 451
    move-result-object p1

    .line 452
    .line 453
    new-instance v1, Lpv3;

    .line 454
    const/4 v3, 0x2

    .line 455
    .line 456
    .line 457
    invoke-direct {v1, v3, v2}, Lpv3;-><init>(ILjava/lang/Object;)V

    .line 458
    .line 459
    .line 460
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 461
    .line 462
    iput-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 463
    .line 464
    new-instance p1, Lqm6;

    .line 465
    .line 466
    .line 467
    invoke-direct {p1, p0, p2}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 468
    .line 469
    .line 470
    invoke-virtual {v9, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 471
    .line 472
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 473
    .line 474
    new-instance p2, Lqm6;

    .line 475
    .line 476
    const/16 v1, 0x9

    .line 477
    .line 478
    .line 479
    invoke-direct {p2, p0, v1}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 480
    .line 481
    iget-object p1, p1, Lfn6;->c:Lax3;

    .line 482
    .line 483
    iget-object p1, p1, Lax3;->d:Landroid/view/View;

    .line 484
    .line 485
    .line 486
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 487
    .line 488
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 489
    .line 490
    iput-object p0, p1, Lfn6;->l:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 491
    .line 492
    iput-object p0, p1, Lfn6;->h:Lcom/scribd/app/viewer/DocumentViewFragment;

    .line 493
    .line 494
    iget-object p2, p1, Lfn6;->d:Lbgi;

    .line 495
    .line 496
    new-instance v1, Lunj;

    .line 497
    .line 498
    const/16 v2, 0x13

    .line 499
    .line 500
    .line 501
    invoke-direct {v1, v2, p1}, Lunj;-><init>(ILjava/lang/Object;)V

    .line 502
    .line 503
    .line 504
    invoke-virtual {p2, v1, v0, v0}, Lbgi;->r(Lzfi;ZZ)V

    .line 505
    .line 506
    new-instance p1, Lia0;

    .line 507
    .line 508
    .line 509
    invoke-direct {p1, p3, p0}, Lia0;-><init>(ILjava/lang/Object;)V

    .line 510
    .line 511
    .line 512
    invoke-interface {p0}, Lrqi;->getViewModelStore()Lqqi;

    .line 513
    move-result-object p2

    .line 514
    .line 515
    .line 516
    invoke-interface {p0}, Lhz8;->getDefaultViewModelCreationExtras()La35;

    .line 517
    move-result-object v0

    .line 518
    .line 519
    .line 520
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 521
    .line 522
    .line 523
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 524
    .line 525
    new-instance v1, Lebf;

    .line 526
    .line 527
    .line 528
    invoke-direct {v1, p2, p1, v0}, Lebf;-><init>(Lqqi;Loqi;La35;)V

    .line 529
    .line 530
    const-class p1, Lb2a;

    .line 531
    .line 532
    sget-object p2, Lije;->a:Ljje;

    .line 533
    .line 534
    .line 535
    invoke-virtual {p2, p1}, Ljje;->b(Ljava/lang/Class;)Lx4a;

    .line 536
    move-result-object p1

    .line 537
    .line 538
    .line 539
    invoke-interface {p1}, Lx4a;->r()Ljava/lang/String;

    .line 540
    move-result-object p2

    .line 541
    .line 542
    if-eqz p2, :cond_2b7

    .line 543
    .line 544
    const-string v0, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    .line 545
    .line 546
    .line 547
    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 548
    move-result-object p2

    .line 549
    .line 550
    .line 551
    invoke-virtual {v1, p1, p2}, Lebf;->k(Lx4a;Ljava/lang/String;)Lfqi;

    .line 552
    move-result-object p1

    .line 553
    .line 554
    check-cast p1, Lb2a;

    .line 555
    .line 556
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->y:Lb2a;

    .line 557
    .line 558
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 559
    .line 560
    .line 561
    const p2, 0x7f0a05cc

    .line 562
    .line 563
    .line 564
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 565
    move-result-object p1

    .line 566
    .line 567
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 568
    .line 569
    new-instance p2, Lsb6;

    .line 570
    .line 571
    check-cast p1, Landroidx/cardview/widget/CardView;

    .line 572
    .line 573
    .line 574
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 575
    move-result-object v0

    .line 576
    .line 577
    .line 578
    invoke-direct {p2, p1, v0}, Lsb6;-><init>(Landroidx/cardview/widget/CardView;Lznh;)V

    .line 579
    .line 580
    iput-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Z:Lsb6;

    .line 581
    .line 582
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 583
    .line 584
    new-instance p2, Loof;

    .line 585
    .line 586
    .line 587
    invoke-direct {p2, p3}, Loof;-><init>(I)V

    .line 588
    .line 589
    .line 590
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 591
    .line 592
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 593
    .line 594
    .line 595
    const p2, 0x7f0a0928

    .line 596
    .line 597
    .line 598
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 599
    move-result-object p1

    .line 600
    .line 601
    check-cast p1, Lcom/scribd/app/ui/SavePrompt;

    .line 602
    .line 603
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 604
    .line 605
    .line 606
    const p2, 0x7f0a0884

    .line 607
    .line 608
    .line 609
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 610
    move-result-object p1

    .line 611
    .line 612
    check-cast p1, Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 613
    .line 614
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 615
    .line 616
    .line 617
    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->setHasOptionsMenu(Z)V

    .line 618
    .line 619
    .line 620
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 621
    .line 622
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 623
    .line 624
    iget-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 625
    .line 626
    .line 627
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 628
    .line 629
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 630
    .line 631
    iget-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 632
    .line 633
    .line 634
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 635
    .line 636
    .line 637
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->e0()V

    .line 638
    .line 639
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->q0:Lcom/scribd/app/ui/ScrollDetectingFrameLayout;

    .line 640
    .line 641
    new-instance p2, Lsm6;

    .line 642
    .line 643
    .line 644
    invoke-direct {p2, p0}, Lsm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;)V

    .line 645
    .line 646
    iget-object p1, p1, Lcom/scribd/app/ui/ScrollDetectingFrameLayout;->b:Ljava/util/ArrayList;

    .line 647
    .line 648
    .line 649
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 650
    .line 651
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 652
    .line 653
    .line 654
    const p2, 0x7f0a044e

    .line 655
    .line 656
    .line 657
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 658
    move-result-object p1

    .line 659
    .line 660
    check-cast p1, Lcom/scribd/app/viewer/end_of_reading/EndOfReadingBanner;

    .line 661
    .line 662
    new-instance p2, Lv77;

    .line 663
    .line 664
    .line 665
    invoke-direct {p2, p1, p0}, Lv77;-><init>(Lcom/scribd/app/viewer/end_of_reading/EndOfReadingBanner;Lcom/scribd/app/viewer/DocumentViewFragment;)V

    .line 666
    .line 667
    iput-object p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j0:Lv77;

    .line 668
    .line 669
    .line 670
    invoke-virtual {p1, p2}, Lcom/scribd/app/viewer/end_of_reading/EndOfReadingBanner;->setPresenterListener(Lv77;)V

    .line 671
    .line 672
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 673
    .line 674
    .line 675
    const p2, 0x7f0a001d

    .line 676
    .line 677
    .line 678
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 679
    move-result-object p1

    .line 680
    .line 681
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->r0:Landroid/view/View;

    .line 682
    .line 683
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 684
    .line 685
    .line 686
    const p2, 0x7f0a001c

    .line 687
    .line 688
    .line 689
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 690
    move-result-object p1

    .line 691
    .line 692
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->s0:Landroid/view/View;

    .line 693
    .line 694
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 695
    return-object p0

    .line 696
    .line 697
    :cond_2b7
    const-string p0, "Local and anonymous classes can not be ViewModels"

    .line 698
    .line 699
    .line 700
    invoke-static {p0}, Lcp1;->j(Ljava/lang/String;)V

    .line 701
    const/4 p0, 0x0

    .line 702
    return-object p0
.end method

.method public onDestroy()V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;->onDestroy()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lvk7;->b()Lvk7;

    .line 7
    move-result-object v0

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p0}, Lvk7;->k(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lvk7;->b()Lvk7;

    .line 14
    move-result-object v0

    .line 15
    .line 16
    new-instance v1, Ledi;

    .line 17
    .line 18
    sget-object v2, Lddi;->a:Lddi;

    .line 19
    .line 20
    .line 21
    invoke-direct {v1}, Ledi;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lvk7;->e(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-static {}, Lvk7;->b()Lvk7;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, p0}, Lvk7;->k(Ljava/lang/Object;)V

    .line 32
    .line 33
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Y0:Lzr1;

    .line 34
    .line 35
    if-eqz p0, :cond_2f

    .line 36
    .line 37
    iget-object v0, p0, Lzr1;->g:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v0, Llwg;

    .line 40
    .line 41
    if-eqz v0, :cond_2f

    .line 42
    .line 43
    .line 44
    invoke-interface {v0}, Llwg;->b()V

    .line 45
    const/4 v0, 0x0

    .line 46
    .line 47
    iput-object v0, p0, Lzr1;->g:Ljava/lang/Object;

    .line 48
    :cond_2f
    return-void
.end method

.method public onDestroyView()V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->b0()V

    .line 7
    .line 8
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l1:Lx66;

    .line 9
    .line 10
    iget-object v1, v0, Lx66;->o:Lf66;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    new-instance v2, Lm41;

    .line 16
    const/4 v3, 0x1

    .line 17
    .line 18
    .line 19
    invoke-direct {v2, v3, v1}, Lm41;-><init>(ILjava/lang/Object;)V

    .line 20
    const/4 v1, 0x0

    .line 21
    .line 22
    .line 23
    invoke-static {v2, v1}, Lkp5;->b(Lip5;Ly7i;)V

    .line 24
    .line 25
    iget-object v2, v0, Lx66;->b:Lzo6;

    .line 26
    .line 27
    if-eqz v2, :cond_20

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/util/TimerTask;->cancel()Z

    .line 31
    .line 32
    iput-object v1, v0, Lx66;->b:Lzo6;

    .line 33
    .line 34
    :cond_20
    iput-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l1:Lx66;

    .line 35
    .line 36
    .line 37
    filled-new-array {v1}, [Ly7i;

    .line 38
    move-result-object p0

    .line 39
    .line 40
    .line 41
    invoke-static {p0}, Lz7i;->c([Ly7i;)V

    .line 42
    return-void
.end method

.method public onEventMainThread(La20;)V
    .registers 2
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 148
    iget-object p1, p1, La20;->b:Ljava/util/ArrayList;

    .line 149
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->f0(Ljava/util/List;)V

    .line 150
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->u0()V

    return-void
.end method

.method public onEventMainThread(Lghe;)V
    .registers 5
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 1
    .line 2
    iget v0, p1, Lghe;->b:I

    .line 3
    .line 4
    iget-object p1, p1, Lghe;->a:Lcom/scribd/api/models/Document;

    .line 5
    .line 6
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v1}, Lscf;->k()I

    .line 10
    move-result v1

    .line 11
    .line 12
    if-ne v0, v1, :cond_80

    .line 13
    .line 14
    const-string v0, "DocumentViewFragment"

    .line 15
    .line 16
    if-nez p1, :cond_3b

    .line 17
    .line 18
    new-instance p1, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const-string v1, "Unrecoverable automatic redeem failure for document: "

    .line 21
    .line 22
    .line 23
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Lscf;->k()I

    .line 29
    move-result v1

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string v1, " so going to re-fetch document restrictions from API"

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    move-result-object p1

    .line 42
    .line 43
    .line 44
    invoke-static {v0, p1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    .line 46
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 47
    .line 48
    iget-boolean p1, p1, Lscf;->j:Z

    .line 49
    .line 50
    new-instance v0, Lom6;

    .line 51
    .line 52
    const/16 v1, 0x8

    .line 53
    .line 54
    .line 55
    invoke-direct {v0, p0, v1}, Lom6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p1, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->s(ZLfd4;)V

    .line 59
    return-void

    .line 60
    .line 61
    :cond_3b
    new-instance v1, Ljava/lang/StringBuilder;

    .line 62
    .line 63
    const-string v2, "Automatic redeeming failed for document: "

    .line 64
    .line 65
    .line 66
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1}, Lcom/scribd/api/models/Document;->getServerId()I

    .line 70
    move-result v2

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    const-string v2, " so just updating document restrictions returned by API"

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    move-result-object v1

    .line 83
    .line 84
    .line 85
    invoke-static {v0, v1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    .line 87
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1}, Lcom/scribd/api/models/Document;->getRestrictions()Lnk6;

    .line 91
    move-result-object p1

    .line 92
    .line 93
    iput-object p1, v0, Lscf;->m:Lnk6;

    .line 94
    .line 95
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->v:Lgk6;

    .line 96
    .line 97
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->x()Ljava/util/List;

    .line 101
    move-result-object v1

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1, v0, v1}, Lgk6;->w(Lscf;Ljava/util/List;)V

    .line 105
    .line 106
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 107
    .line 108
    sget-object v0, Lbgi;->B:Lbgi;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 112
    move-result-object v0

    .line 113
    .line 114
    .line 115
    invoke-static {p1, v0}, Lu61;->E(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Lj8;

    .line 116
    move-result-object p1

    .line 117
    .line 118
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 119
    .line 120
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 121
    .line 122
    iget-object p1, p1, Lscf;->m:Lnk6;

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->z0(Lnk6;)V

    .line 126
    const/4 p1, 0x0

    .line 127
    .line 128
    iput-boolean p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->U:Z

    .line 129
    :cond_80
    return-void
.end method

.method public onEventMainThread(Lhhe;)V
    .registers 4
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 130
    iget-object v0, p1, Lhhe;->a:Lcom/scribd/api/models/Document;

    .line 131
    invoke-virtual {v0}, Lcom/scribd/api/models/Document;->getServerId()I

    move-result v0

    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    if-ne v0, v1, :cond_37

    .line 132
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 133
    iget-object p1, p1, Lhhe;->a:Lcom/scribd/api/models/Document;

    .line 134
    invoke-virtual {p1}, Lcom/scribd/api/models/Document;->getRestrictions()Lnk6;

    move-result-object p1

    .line 135
    iput-object p1, v0, Lscf;->m:Lnk6;

    .line 136
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    const/4 v0, 0x1

    .line 137
    iput-boolean v0, p1, Lscf;->b0:Z

    .line 138
    sget-object v0, Lbgi;->B:Lbgi;

    .line 139
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lu61;->E(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Lj8;

    move-result-object p1

    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 140
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->v:Lgk6;

    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->x()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lgk6;->w(Lscf;Ljava/util/List;)V

    .line 141
    const-string p0, "DocumentViewFragment"

    const-string p1, "handling RedeemSuccessEvent for an automatically-redeemed document"

    invoke-static {p0, p1}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    return-void
.end method

.method public onEventMainThread(Lj10;)V
    .registers 6
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 192
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 193
    iget v1, p1, Lj10;->a:I

    if-eq v0, v1, :cond_7

    goto :goto_43

    .line 194
    :cond_7
    iget-object p1, p1, Lj10;->b:Lg10;

    .line 195
    iget v0, p1, Lg10;->d:I

    .line 196
    iget v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_15

    .line 197
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->W()V

    return-void

    :cond_15
    const/4 v0, 0x4

    .line 198
    iput v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 199
    iget v0, p1, Lg10;->e:I

    .line 200
    invoke-virtual {p0, v0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C(I)V

    .line 201
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->u:La10;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 202
    sget-object v0, Lcom/scribd/dataia/room/model/AnnotationType;->NOTE:Lcom/scribd/dataia/room/model/AnnotationType;

    sget-object v1, Lcom/scribd/dataia/room/model/AnnotationType;->PDF_NOTE:Lcom/scribd/dataia/room/model/AnnotationType;

    filled-new-array {v0, v1}, [Lcom/scribd/dataia/room/model/AnnotationType;

    move-result-object v0

    const/4 v1, 0x0

    :goto_2b
    const/4 v2, 0x2

    if-ge v1, v2, :cond_43

    .line 203
    aget-object v2, v0, v1

    .line 204
    iget-object v3, p1, Lg10;->g:Lcom/scribd/dataia/room/model/AnnotationType;

    if-ne v3, v2, :cond_40

    .line 205
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->T:Loxb;

    .line 206
    iput-object p1, p0, Loxb;->f:Ljava/lang/Object;

    .line 207
    iget-object p0, p0, Loxb;->b:Ljava/lang/Object;

    check-cast p0, Ltsc;

    invoke-virtual {p0, p1}, Ltsc;->w(Lg10;)V

    return-void

    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_43
    :goto_43
    return-void
.end method

.method public onEventMainThread(Llrg;)V
    .registers 2
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 162
    return-void
.end method

.method public onEventMainThread(Lq00;)V
    .registers 4
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 208
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 209
    iget-object p1, p1, Lq00;->a:Lg10;

    .line 210
    iget v1, p1, Lg10;->c:I

    if-eq v0, v1, :cond_9

    return-void

    .line 211
    :cond_9
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->c0(Lg10;)V

    return-void
.end method

.method public onEventMainThread(Lq10;)V
    .registers 4
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 142
    iget-object p1, p1, Lq10;->a:Lg10;

    .line 143
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 144
    iget v1, p1, Lg10;->c:I

    if-eq v0, v1, :cond_9

    return-void

    .line 145
    :cond_9
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a1:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->t0(I)V

    .line 147
    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->f0(Ljava/util/List;)V

    return-void
.end method

.method public onEventMainThread(Ls1h;)V
    .registers 3
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 212
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    .line 213
    invoke-static {}, Lvd;->g()Lvd;

    move-result-object p1

    invoke-virtual {p1}, Lvd;->i()Landroid/app/Activity;

    move-result-object p1

    .line 214
    sget-object v0, Lbgi;->B:Lbgi;

    .line 215
    invoke-virtual {v0}, Lbgi;->i()Z

    move-result v0

    if-eqz v0, :cond_1d

    if-eqz p0, :cond_1d

    if-ne p0, p1, :cond_1d

    .line 216
    sget p1, Lcom/scribd/app/account/UpdatePaymentDialogActivity;->d:I

    invoke-static {p0}, Ly5b;->s(Landroid/app/Activity;)V

    :cond_1d
    return-void
.end method

.method public onEventMainThread(Ltgi;)V
    .registers 2
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 163
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->L()V

    return-void
.end method

.method public onEventMainThread(Luf6;)V
    .registers 5
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 151
    sget-object v0, Lbgi;->B:Lbgi;

    .line 152
    invoke-virtual {v0}, Lbgi;->l()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    invoke-virtual {v0}, Lscf;->k()I

    move-result v0

    .line 153
    iget v1, p1, Luf6;->a:I

    if-ne v0, v1, :cond_46

    .line 154
    iget-boolean p1, p1, Luf6;->b:Z

    if-nez p1, :cond_46

    .line 155
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 156
    const-string v0, "document"

    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 157
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 158
    const-string v1, "annotation"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 159
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lg10;

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_39
    const/4 v0, 0x1

    .line 160
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->V:Z

    const/16 v0, 0x12c

    .line 161
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->v(ZLjava/lang/Integer;Landroid/content/Intent;)V

    :cond_46
    return-void
.end method

.method public onEventMainThread(Lvfi;)V
    .registers 3
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 164
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 165
    sget-object v0, Lbgi;->B:Lbgi;

    .line 166
    invoke-virtual {v0}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lu61;->E(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Lj8;

    move-result-object p1

    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 167
    sget-object p1, Lbgi;->B:Lbgi;

    .line 168
    invoke-virtual {p1}, Lbgi;->l()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 169
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->L()V

    goto :goto_1d

    .line 170
    :cond_1a
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D0()Z

    .line 171
    :goto_1d
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->u()V

    return-void
.end method

.method public onEventMainThread(Lwfi;)V
    .registers 2
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 172
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 173
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_d
    return-void
.end method

.method public onEventMainThread(Lyra;)V
    .registers 6
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 174
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->M:Lscf;

    if-eqz v0, :cond_f

    .line 175
    invoke-virtual {v0}, Lscf;->k()I

    move-result v0

    .line 176
    iget v1, p1, Lyra;->a:I

    if-ne v0, v1, :cond_f

    .line 177
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->M:Lscf;

    goto :goto_11

    .line 178
    :cond_f
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 179
    :goto_11
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_39

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lscf;->k()I

    move-result v1

    .line 180
    iget v2, p1, Lyra;->a:I

    if-ne v1, v2, :cond_39

    .line 181
    iget-boolean v1, p1, Lyra;->b:Z

    .line 182
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 183
    iget-object v2, v0, Ltdf;->a:Ljava/util/HashMap;

    const-string v3, "bookmarked"

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    iget p1, p1, Lyra;->c:I

    .line 185
    iput p1, v0, Lscf;->V:I

    .line 186
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->invalidateOptionsMenu()V

    :cond_39
    return-void
.end method

.method public onEventMainThread(Lys8;)V
    .registers 4
    .annotation runtime Lkug;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 187
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 188
    iget v1, p1, Lys8;->a:I

    if-ne v0, v1, :cond_f

    const/16 v0, 0xc

    .line 189
    iput v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m1:I

    .line 190
    iget p1, p1, Lys8;->b:I

    .line 191
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->A(I)V

    :cond_f
    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->d0()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    .line 7
    move-result p1

    .line 8
    .line 9
    .line 10
    const v0, 0x7f0a04c5

    .line 11
    const/4 v1, 0x1

    .line 12
    .line 13
    if-ne p1, v0, :cond_15

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o0()V

    .line 17
    const/4 p0, 0x7

    .line 18
    .line 19
    .line 20
    invoke-static {p0}, Lfm;->a(I)V

    .line 21
    return v1

    .line 22
    .line 23
    .line 24
    :cond_15
    const v0, 0x7f0a04c1

    .line 25
    .line 26
    if-ne p1, v0, :cond_31

    .line 27
    const/4 p1, 0x6

    .line 28
    .line 29
    .line 30
    invoke-static {p1}, Lfm;->a(I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->q0()V

    .line 34
    .line 35
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    .line 39
    move-result p1

    .line 40
    .line 41
    if-nez p1, :cond_30

    .line 42
    .line 43
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 44
    .line 45
    const/16 p1, 0x8

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 49
    :cond_30
    return v1

    .line 50
    :cond_31
    const/4 p0, 0x0

    .line 51
    return p0
.end method

.method public final onPause()V
    .registers 3

    .line 1
    const/4 v0, 0x1

    .line 2
    .line 3
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g0:Z

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->U()Z

    .line 7
    move-result v1

    .line 8
    .line 9
    iput-boolean v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->h0:Z

    .line 10
    .line 11
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k1:Landroid/view/View;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    .line 15
    move-result v1

    .line 16
    .line 17
    if-eqz v1, :cond_1b

    .line 18
    .line 19
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 23
    move-result v1

    .line 24
    .line 25
    if-eqz v1, :cond_1a

    .line 26
    goto :goto_1b

    .line 27
    :cond_1a
    const/4 v0, 0x0

    .line 28
    .line 29
    :cond_1b
    :goto_1b
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->i0:Z

    .line 30
    .line 31
    .line 32
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 33
    .line 34
    sget-object p0, Lsaf;->d:Lgx8;

    .line 35
    .line 36
    const-string p0, "DOCUMENT_READ"

    .line 37
    .line 38
    .line 39
    invoke-static {p0}, Lq26;->u(Ljava/lang/String;)V

    .line 40
    return-void
.end method

.method public final onPrepareOptionsMenu(Landroid/view/Menu;)V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 7
    move-result-object p1

    .line 8
    .line 9
    if-nez p1, :cond_a

    .line 10
    return-void

    .line 11
    .line 12
    .line 13
    :cond_a
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 14
    move-result-object p1

    .line 15
    .line 16
    iget-object p1, p1, Lznh;->e:Ltnh;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Ltnh;->t()I

    .line 20
    move-result p1

    .line 21
    .line 22
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X:Landroid/view/MenuItem;

    .line 23
    .line 24
    .line 25
    invoke-interface {v0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    .line 26
    move-result-object v1

    .line 27
    .line 28
    .line 29
    invoke-static {v1, p1}, Ll6j;->B(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 30
    move-result-object v1

    .line 31
    .line 32
    .line 33
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 34
    .line 35
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Y:Landroid/view/MenuItem;

    .line 36
    .line 37
    .line 38
    invoke-interface {v0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    .line 39
    move-result-object v1

    .line 40
    .line 41
    .line 42
    invoke-static {v1, p1}, Ll6j;->B(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 43
    move-result-object p1

    .line 44
    .line 45
    .line 46
    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 50
    move-result-object p1

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, p1}, Lcom/scribd/app/viewer/DocumentViewFragment;->r(Lxnh;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->B0()V

    .line 57
    .line 58
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X:Landroid/view/MenuItem;

    .line 59
    .line 60
    iget-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->G:Z

    .line 61
    .line 62
    .line 63
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 64
    .line 65
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Y:Landroid/view/MenuItem;

    .line 66
    .line 67
    iget-boolean p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->G:Z

    .line 68
    .line 69
    .line 70
    invoke-interface {p1, p0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 71
    return-void
.end method

.method public final onResume()V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 6
    .line 7
    if-nez v0, :cond_18

    .line 8
    .line 9
    const-string v0, "DocumentViewFragment"

    .line 10
    .line 11
    const-string v1, "scribdDocument is null."

    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 18
    move-result-object p0

    .line 19
    .line 20
    check-cast p0, Lcom/scribd/app/viewer/DocumentViewActivity;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->k()V

    .line 24
    return-void

    .line 25
    .line 26
    :cond_18
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 27
    .line 28
    .line 29
    invoke-static {v0}, Ly5b;->t(I)V

    .line 30
    .line 31
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 32
    .line 33
    .line 34
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    move-result-object v0

    .line 36
    .line 37
    const-string v1, "reader_version"

    .line 38
    .line 39
    const-string v2, "1.0"

    .line 40
    .line 41
    const-string v3, "doc_id"

    .line 42
    .line 43
    .line 44
    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/Object;

    .line 45
    move-result-object v0

    .line 46
    .line 47
    .line 48
    invoke-static {v0}, Ly5b;->u([Ljava/lang/Object;)Ljava/util/HashMap;

    .line 49
    move-result-object v0

    .line 50
    .line 51
    sget-object v1, Lsaf;->d:Lgx8;

    .line 52
    .line 53
    const-string v1, "DOCUMENT_READ"

    .line 54
    const/4 v2, 0x1

    .line 55
    .line 56
    .line 57
    invoke-static {v1, v0, v2}, Lq26;->C(Ljava/lang/String;Ljava/util/HashMap;Z)V

    .line 58
    .line 59
    iget-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g0:Z

    .line 60
    .line 61
    if-eqz v0, :cond_4c

    .line 62
    .line 63
    new-instance v0, Lrm6;

    .line 64
    .line 65
    .line 66
    invoke-direct {v0, p0, v2}, Lrm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 67
    .line 68
    const-wide/16 v1, 0x64

    .line 69
    .line 70
    iget-object v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->h1:Landroid/os/Handler;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 74
    const/4 v0, 0x0

    .line 75
    .line 76
    iput-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g0:Z

    .line 77
    :cond_4c
    return-void
.end method

.method public onStart()V
    .registers 9

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;->onStart()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 6
    .line 7
    if-nez v0, :cond_f

    .line 8
    .line 9
    const-string p0, "DocumentViewFragment"

    .line 10
    .line 11
    const-string v0, "scribdDocument should not be null here"

    .line 12
    .line 13
    .line 14
    invoke-static {p0, v0}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    return-void

    .line 16
    .line 17
    :cond_f
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->f0:Ljg1;

    .line 18
    .line 19
    iget-object v0, v0, Ljg1;->a:Lscf;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    new-instance v1, Landroid/content/ContentValues;

    .line 25
    .line 26
    .line 27
    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lscf;->k()I

    .line 31
    move-result v2

    .line 32
    .line 33
    .line 34
    invoke-static {}, Lorg/joda/time/DateTimeComparator;->getDateOnlyInstance()Lorg/joda/time/DateTimeComparator;

    .line 35
    move-result-object v3

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lorg/joda/time/DateTimeUtils;->currentTimeMillis()J

    .line 39
    move-result-wide v4

    .line 40
    .line 41
    iget-wide v6, v0, Lscf;->u:J

    .line 42
    .line 43
    .line 44
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 45
    move-result-object v6

    .line 46
    .line 47
    .line 48
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 49
    move-result-object v7

    .line 50
    .line 51
    .line 52
    invoke-virtual {v3, v6, v7}, Lorg/joda/time/DateTimeComparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    .line 53
    move-result v3

    .line 54
    .line 55
    if-eqz v3, :cond_4c

    .line 56
    .line 57
    const-string v3, "ScribdDocument"

    .line 58
    .line 59
    const-string v6, "Resetting daily reading time for doc "

    .line 60
    .line 61
    .line 62
    invoke-static {v2, v6, v3}, Lvfh;->y(ILjava/lang/String;Ljava/lang/String;)V

    .line 63
    .line 64
    const-wide/16 v6, 0x0

    .line 65
    .line 66
    iput-wide v6, v0, Lscf;->t:J

    .line 67
    const/4 v3, 0x0

    .line 68
    .line 69
    .line 70
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    move-result-object v3

    .line 72
    .line 73
    const-string v6, "reading_time_today"

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1, v6, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 77
    .line 78
    :cond_4c
    iput-wide v4, v0, Lscf;->u:J

    .line 79
    .line 80
    const-string v0, "last_opened_timestamp"

    .line 81
    .line 82
    .line 83
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 84
    move-result-object v3

    .line 85
    .line 86
    .line 87
    invoke-virtual {v1, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 88
    .line 89
    new-instance v0, Lrcf;

    .line 90
    .line 91
    .line 92
    invoke-direct {v0, v2, v1}, Lrcf;-><init>(ILandroid/content/ContentValues;)V

    .line 93
    const/4 v1, 0x0

    .line 94
    .line 95
    .line 96
    invoke-static {v0, v1}, Lkp5;->b(Lip5;Ly7i;)V

    .line 97
    .line 98
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->o0:Lwi1;

    .line 99
    const/4 v1, 0x1

    .line 100
    .line 101
    iput-boolean v1, v0, Lwi1;->a:Z

    .line 102
    .line 103
    iget-boolean v1, v0, Lwi1;->c:Z

    .line 104
    .line 105
    if-eqz v1, :cond_70

    .line 106
    .line 107
    iget-boolean v1, v0, Lwi1;->d:Z

    .line 108
    .line 109
    if-nez v1, :cond_70

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Lwi1;->H()V

    .line 113
    .line 114
    .line 115
    :cond_70
    invoke-virtual {p0}, Lcom/scribd/app/ui/fragments/ScribdFragmentImpl;->isRestart()Z

    .line 116
    move-result v0

    .line 117
    .line 118
    if-nez v0, :cond_81

    .line 119
    .line 120
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->e0:Lxz3;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    invoke-static {}, Lorg/joda/time/DateTimeUtils;->currentTimeMillis()J

    .line 127
    move-result-wide v1

    .line 128
    .line 129
    iput-wide v1, v0, Lxz3;->b:J

    .line 130
    .line 131
    .line 132
    :cond_81
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D0()Z

    .line 133
    .line 134
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 135
    .line 136
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 137
    .line 138
    iput-object p0, v0, Lnm6;->k:Lscf;

    .line 139
    return-void
.end method

.method public onStop()V
    .registers 12

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->t0:Lnm6;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    sget-object v1, Lsaf;->d:Lgx8;

    .line 8
    .line 9
    const-string v1, "PAGE_VIEW"

    .line 10
    .line 11
    .line 12
    invoke-static {v1}, Lq26;->u(Ljava/lang/String;)V

    .line 13
    .line 14
    const-string v1, "VIEW_DOC"

    .line 15
    .line 16
    .line 17
    invoke-static {v1}, Lq26;->u(Ljava/lang/String;)V

    .line 18
    .line 19
    iget-object v1, v0, Lnm6;->a:Lmm6;

    .line 20
    const/4 v2, 0x0

    .line 21
    const/4 v3, 0x1

    .line 22
    .line 23
    if-nez v1, :cond_18

    .line 24
    goto :goto_22

    .line 25
    .line 26
    :cond_18
    new-array v4, v3, [Ly7i;

    .line 27
    .line 28
    aput-object v1, v4, v2

    .line 29
    .line 30
    .line 31
    invoke-static {v4}, Lz7i;->c([Ly7i;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, Lnm6;->b()V

    .line 35
    .line 36
    :goto_22
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->o0:Lwi1;

    .line 37
    .line 38
    iput-boolean v2, v0, Lwi1;->a:Z

    .line 39
    .line 40
    iget-boolean v1, v0, Lwi1;->d:Z

    .line 41
    .line 42
    if-eqz v1, :cond_b3

    .line 43
    .line 44
    iget v1, v0, Lwi1;->b:I

    .line 45
    .line 46
    const-string v4, "Stopping reading timers for doc ID "

    .line 47
    .line 48
    const-string v5, "BookReadingTimerManager"

    .line 49
    .line 50
    .line 51
    invoke-static {v1, v4, v5}, Lsw9;->v(ILjava/lang/String;Ljava/lang/String;)V

    .line 52
    .line 53
    iput-boolean v2, v0, Lwi1;->d:Z

    .line 54
    .line 55
    iget-object v1, v0, Lwi1;->g:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v1, Lepj;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v1}, Lepj;->u()V

    .line 61
    .line 62
    iget-object v1, v0, Lwi1;->h:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v1, Losh;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v1}, Losh;->e()V

    .line 68
    .line 69
    .line 70
    invoke-static {}, Lbj0;->h()Lbj0;

    .line 71
    move-result-object v4

    .line 72
    .line 73
    .line 74
    invoke-virtual {v1}, Losh;->b()J

    .line 75
    move-result-wide v5

    .line 76
    long-to-double v5, v5

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    const-wide v7, 0x408f400000000000L    # 1000.0

    .line 82
    div-double/2addr v5, v7

    .line 83
    .line 84
    .line 85
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    .line 86
    move-result-wide v5

    .line 87
    long-to-int v1, v5

    .line 88
    int-to-long v5, v1

    .line 89
    .line 90
    iget-object v1, v4, Lbj0;->e:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v1, Landroid/content/SharedPreferences;

    .line 93
    .line 94
    const-wide/16 v7, 0x0

    .line 95
    .line 96
    const-string v4, "reading_time"

    .line 97
    .line 98
    .line 99
    invoke-interface {v1, v4, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 100
    move-result-wide v7

    .line 101
    .line 102
    const-wide/16 v9, 0xe10

    .line 103
    .line 104
    cmp-long v7, v7, v9

    .line 105
    .line 106
    if-gez v7, :cond_74

    .line 107
    .line 108
    .line 109
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 110
    move-result-object v1

    .line 111
    .line 112
    .line 113
    invoke-interface {v1, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 114
    .line 115
    .line 116
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 117
    .line 118
    :cond_74
    iget-object v1, v0, Lwi1;->e:Ljava/lang/Object;

    .line 119
    .line 120
    check-cast v1, Ljg1;

    .line 121
    .line 122
    iget-object v1, v1, Ljg1;->c:Losh;

    .line 123
    .line 124
    iget-boolean v4, v1, Losh;->c:Z

    .line 125
    .line 126
    const-string v5, "Timer"

    .line 127
    .line 128
    if-eqz v4, :cond_88

    .line 129
    .line 130
    .line 131
    invoke-virtual {v1}, Losh;->a()V

    .line 132
    .line 133
    iput-boolean v2, v1, Losh;->c:Z

    .line 134
    .line 135
    iput-boolean v3, v1, Losh;->d:Z

    .line 136
    goto :goto_8d

    .line 137
    .line 138
    :cond_88
    const-string v4, "Invoked pause() when the timer is not running"

    .line 139
    .line 140
    .line 141
    invoke-static {v5, v4}, Lu2j;->M(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    .line 143
    :goto_8d
    new-instance v4, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    const-string v6, "pause() with time lapse millis: "

    .line 146
    .line 147
    .line 148
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v1}, Losh;->b()J

    .line 152
    move-result-wide v6

    .line 153
    .line 154
    .line 155
    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 159
    move-result-object v1

    .line 160
    .line 161
    .line 162
    invoke-static {v5, v1}, Lu2j;->p0(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    .line 164
    iget-object v0, v0, Lwi1;->i:Ljava/io/Serializable;

    .line 165
    .line 166
    check-cast v0, Lj8h;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v0}, Lj8h;->getValue()Ljava/lang/Object;

    .line 170
    move-result-object v0

    .line 171
    .line 172
    check-cast v0, Ly7i;

    .line 173
    .line 174
    new-array v1, v3, [Ly7i;

    .line 175
    .line 176
    aput-object v0, v1, v2

    .line 177
    .line 178
    .line 179
    invoke-static {v1}, Lz7i;->c([Ly7i;)V

    .line 180
    .line 181
    :cond_b3
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->o0:Lwi1;

    .line 182
    .line 183
    iget-object v0, v0, Lwi1;->h:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v0, Losh;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v0}, Losh;->b()J

    .line 189
    move-result-wide v0

    .line 190
    .line 191
    .line 192
    const-wide/32 v2, 0x493e0

    .line 193
    .line 194
    cmp-long v0, v0, v2

    .line 195
    .line 196
    if-lez v0, :cond_e8

    .line 197
    .line 198
    .line 199
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 200
    move-result-object v0

    .line 201
    .line 202
    .line 203
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    .line 204
    move-result v0

    .line 205
    .line 206
    if-eqz v0, :cond_e8

    .line 207
    .line 208
    iget-boolean v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->V:Z

    .line 209
    .line 210
    if-nez v0, :cond_e8

    .line 211
    .line 212
    .line 213
    invoke-static {}, Lbj0;->h()Lbj0;

    .line 214
    move-result-object v0

    .line 215
    .line 216
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 217
    .line 218
    .line 219
    invoke-static {v1}, Lvd6;->C(Lscf;)Lcom/scribd/api/models/Document;

    .line 220
    move-result-object v1

    .line 221
    .line 222
    const-string v2, "exited_book"

    .line 223
    .line 224
    .line 225
    invoke-virtual {v0, v2, v1}, Lbj0;->A(Ljava/lang/String;Lcom/scribd/api/models/Document;)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 229
    move-result-object v0

    .line 230
    .line 231
    .line 232
    invoke-static {v0}, Lcom/scribd/app/rating_playstore/RatingDialogFragmentActivity;->k(Landroidx/fragment/app/FragmentActivity;)V

    .line 233
    .line 234
    .line 235
    :cond_e8
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y0()V

    .line 236
    .line 237
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->e0:Lxz3;

    .line 238
    .line 239
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v1}, Lscf;->k()I

    .line 243
    move-result v1

    .line 244
    .line 245
    .line 246
    invoke-virtual {v0, v1}, Lxz3;->E(I)V

    .line 247
    .line 248
    .line 249
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    .line 250
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 8

    .line 1
    .line 2
    .line 3
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 4
    .line 5
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 6
    .line 7
    iget p2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 8
    .line 9
    iget-object v0, p1, Lwce;->z:Lgy9;

    .line 10
    const/4 v1, 0x0

    .line 11
    .line 12
    .line 13
    invoke-interface {v0, v1}, Lxx9;->c(Ljava/util/concurrent/CancellationException;)V

    .line 14
    .line 15
    .line 16
    invoke-static {p1}, Lmqi;->a(Lfqi;)Lg54;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    new-instance v2, Lvce;

    .line 20
    const/4 v3, 0x4

    .line 21
    .line 22
    .line 23
    invoke-direct {v2, p1, p2, v1, v3}, Lvce;-><init>(Lwce;ILmw4;I)V

    .line 24
    const/4 p2, 0x3

    .line 25
    .line 26
    .line 27
    invoke-static {v0, v1, v1, v2, p2}, Lr1k;->y(Le05;Lkotlin/coroutines/CoroutineContext;Lj05;Lkotlin/jvm/functions/Function2;I)Laog;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    iput-object v0, p1, Lwce;->z:Lgy9;

    .line 31
    .line 32
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 33
    .line 34
    iget-object p1, p1, Lwce;->C:Ly4c;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Llva;

    .line 38
    move-result-object v0

    .line 39
    .line 40
    new-instance v2, Lpm6;

    .line 41
    const/4 v3, 0x5

    .line 42
    .line 43
    .line 44
    invoke-direct {v2, p0, v3}, Lpm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, v0, v2}, La0b;->e(Llva;Lkoc;)V

    .line 48
    .line 49
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 50
    .line 51
    .line 52
    const v0, 0x7f0a0262

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 56
    move-result-object p1

    .line 57
    .line 58
    check-cast p1, Landroidx/cardview/widget/CardView;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 62
    move-result-object v0

    .line 63
    .line 64
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 65
    .line 66
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 67
    .line 68
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 75
    move-result-object v0

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 79
    move-result-object v2

    .line 80
    .line 81
    .line 82
    invoke-static {v2}, Lf66;->b(Landroid/content/Context;)Lf66;

    .line 83
    move-result-object v2

    .line 84
    .line 85
    .line 86
    invoke-static {v0, p1, p0, v2}, Lx66;->a(Landroidx/fragment/app/FragmentActivity;Landroidx/cardview/widget/CardView;Lu66;Lf66;)Lx66;

    .line 87
    move-result-object p1

    .line 88
    .line 89
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l1:Lx66;

    .line 90
    .line 91
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->y:Lb2a;

    .line 92
    .line 93
    iget-object p1, p1, Lb2a;->o:Ly4c;

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Llva;

    .line 97
    move-result-object v0

    .line 98
    .line 99
    new-instance v2, Lpm6;

    .line 100
    const/4 v3, 0x0

    .line 101
    .line 102
    .line 103
    invoke-direct {v2, p0, v3}, Lpm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1, v0, v2}, La0b;->e(Llva;Lkoc;)V

    .line 107
    .line 108
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->y:Lb2a;

    .line 109
    .line 110
    iget-object p1, p1, Lb2a;->p:Ly4c;

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Llva;

    .line 114
    move-result-object v0

    .line 115
    .line 116
    new-instance v2, Lpm6;

    .line 117
    const/4 v4, 0x1

    .line 118
    .line 119
    .line 120
    invoke-direct {v2, p0, v4}, Lpm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p1, v0, v2}, La0b;->e(Llva;Lkoc;)V

    .line 124
    .line 125
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->y:Lb2a;

    .line 126
    .line 127
    iget-object p1, p1, Lb2a;->q:Ly4c;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Llva;

    .line 131
    move-result-object v0

    .line 132
    .line 133
    new-instance v2, Lpm6;

    .line 134
    const/4 v4, 0x2

    .line 135
    .line 136
    .line 137
    invoke-direct {v2, p0, v4}, Lpm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p1, v0, v2}, La0b;->e(Llva;Lkoc;)V

    .line 141
    .line 142
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->w:Lcom/scribd/app/viewer/JumpBackTab;

    .line 143
    .line 144
    new-instance v0, Lqm6;

    .line 145
    .line 146
    .line 147
    invoke-direct {v0, p0, v3}, Lqm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {p1, v0}, Lcom/scribd/app/viewer/JumpBackTab;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    .line 152
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 153
    .line 154
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 155
    .line 156
    .line 157
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    invoke-static {p1}, Lmqi;->a(Lfqi;)Lg54;

    .line 161
    move-result-object v2

    .line 162
    .line 163
    new-instance v4, Lvce;

    .line 164
    .line 165
    .line 166
    invoke-direct {v4, p1, v0, v1, v3}, Lvce;-><init>(Lwce;ILmw4;I)V

    .line 167
    .line 168
    .line 169
    invoke-static {v2, v1, v1, v4, p2}, Lr1k;->y(Le05;Lkotlin/coroutines/CoroutineContext;Lj05;Lkotlin/jvm/functions/Function2;I)Laog;

    .line 170
    .line 171
    iget-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->p0:Lwce;

    .line 172
    .line 173
    iget-object p1, p1, Lwce;->x:Ly4c;

    .line 174
    .line 175
    .line 176
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Llva;

    .line 177
    move-result-object v0

    .line 178
    .line 179
    new-instance v1, Lpm6;

    .line 180
    .line 181
    .line 182
    invoke-direct {v1, p0, p2}, Lpm6;-><init>(Lcom/scribd/app/viewer/DocumentViewFragment;I)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {p1, v0, v1}, La0b;->e(Llva;Lkoc;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->Q()V

    .line 189
    return-void
.end method

.method public final p(Landroid/view/View;)V
    .registers 10

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    instance-of v0, v0, Lcom/scribd/app/viewer/DocumentViewActivity;

    .line 7
    .line 8
    if-eqz v0, :cond_10

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 12
    move-result-object v0

    .line 13
    .line 14
    check-cast v0, Lcom/scribd/app/viewer/DocumentViewActivity;

    .line 15
    .line 16
    iget-boolean v0, v0, Lcom/scribd/app/viewer/DocumentViewActivity;->n:Z

    .line 17
    .line 18
    .line 19
    :cond_10
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 20
    move-result-object v0

    .line 21
    .line 22
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 26
    move-result-object p0

    .line 27
    .line 28
    check-cast p0, Landroidx/appcompat/app/AppCompatActivity;

    .line 29
    .line 30
    if-nez p0, :cond_25

    .line 31
    .line 32
    const-string p0, "activity null in updatePopupMarginsFor"

    .line 33
    .line 34
    .line 35
    invoke-static {p0}, Lu2j;->L(Ljava/lang/String;)V

    .line 36
    .line 37
    goto/16 :goto_ab

    .line 38
    .line 39
    .line 40
    :cond_25
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Lhb;

    .line 41
    move-result-object v1

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 45
    move-result-object v2

    .line 46
    .line 47
    .line 48
    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 49
    move-result-object v2

    .line 50
    .line 51
    new-instance v3, Landroid/graphics/Point;

    .line 52
    .line 53
    .line 54
    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2, v3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 58
    .line 59
    iget v3, v3, Landroid/graphics/Point;->x:I

    .line 60
    .line 61
    new-instance v4, Landroid/graphics/Point;

    .line 62
    .line 63
    .line 64
    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2, v4}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 68
    .line 69
    iget v2, v4, Landroid/graphics/Point;->x:I

    .line 70
    .line 71
    const/high16 v4, 0x40800000    # 4.0f

    .line 72
    .line 73
    if-ge v3, v2, :cond_50

    .line 74
    sub-int/2addr v2, v3

    .line 75
    .line 76
    .line 77
    invoke-static {v4, p0}, Ll5b;->g(FLandroid/content/Context;)I

    .line 78
    move-result v3

    .line 79
    add-int/2addr v3, v2

    .line 80
    goto :goto_54

    .line 81
    .line 82
    .line 83
    :cond_50
    invoke-static {v4, p0}, Ll5b;->g(FLandroid/content/Context;)I

    .line 84
    move-result v3

    .line 85
    :goto_54
    const/4 v2, 0x0

    .line 86
    .line 87
    if-eqz v1, :cond_5c

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1}, Lhb;->e()I

    .line 91
    move-result v1

    .line 92
    goto :goto_5d

    .line 93
    :cond_5c
    move v1, v2

    .line 94
    .line 95
    :goto_5d
    if-lez v1, :cond_60

    .line 96
    goto :goto_83

    .line 97
    .line 98
    :cond_60
    new-instance v1, Landroid/util/TypedValue;

    .line 99
    .line 100
    .line 101
    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 105
    move-result-object v4

    .line 106
    .line 107
    .line 108
    const v5, 0x10102eb

    .line 109
    const/4 v6, 0x1

    .line 110
    .line 111
    .line 112
    invoke-virtual {v4, v5, v1, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 113
    move-result v4

    .line 114
    .line 115
    if-eqz v4, :cond_82

    .line 116
    .line 117
    iget v1, v1, Landroid/util/TypedValue;->data:I

    .line 118
    .line 119
    .line 120
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 121
    move-result-object v4

    .line 122
    .line 123
    .line 124
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 125
    move-result-object v4

    .line 126
    .line 127
    .line 128
    invoke-static {v1, v4}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    .line 129
    move-result v1

    .line 130
    goto :goto_83

    .line 131
    :cond_82
    move v1, v2

    .line 132
    .line 133
    :goto_83
    const-string v4, "Amazon"

    .line 134
    .line 135
    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 139
    move-result v4

    .line 140
    .line 141
    if-nez v4, :cond_a8

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 145
    move-result-object v4

    .line 146
    .line 147
    const-string v5, "dimen"

    .line 148
    .line 149
    const-string v6, "android"

    .line 150
    .line 151
    const-string v7, "status_bar_height"

    .line 152
    .line 153
    .line 154
    invoke-virtual {v4, v7, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    move-result v4

    .line 156
    .line 157
    if-lez v4, :cond_a6

    .line 158
    .line 159
    .line 160
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    .line 161
    move-result-object p0

    .line 162
    .line 163
    .line 164
    invoke-virtual {p0, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 165
    move-result p0

    .line 166
    goto :goto_a7

    .line 167
    :cond_a6
    move p0, v2

    .line 168
    :goto_a7
    add-int/2addr v1, p0

    .line 169
    .line 170
    .line 171
    :cond_a8
    invoke-virtual {v0, v2, v1, v3, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 172
    .line 173
    .line 174
    :goto_ab
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    return-void
.end method

.method public p0(Z)V
    .registers 3

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->m0:Landroid/content/SharedPreferences;

    .line 3
    .line 4
    .line 5
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 6
    move-result-object p0

    .line 7
    .line 8
    const-string v0, "scrollVertically"

    .line 9
    .line 10
    .line 11
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 12
    move-result-object p0

    .line 13
    .line 14
    .line 15
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 16
    return-void
.end method

.method public final q(I)V
    .registers 7

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 8
    move-result-object v0

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 12
    move-result-object v0

    .line 13
    .line 14
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 15
    .line 16
    .line 17
    const v2, 0x7f0a05b8

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 21
    move-result-object v1

    .line 22
    const/4 v2, -0x1

    .line 23
    const/4 v3, 0x4

    .line 24
    .line 25
    if-ne p1, v2, :cond_21

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 29
    .line 30
    const/high16 p1, -0x40800000    # -1.0f

    .line 31
    .line 32
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 33
    goto :goto_55

    .line 34
    .line 35
    :cond_21
    mul-int/lit8 v2, p1, 0x2

    .line 36
    .line 37
    add-int/lit8 v2, v2, -0x64

    .line 38
    const/4 v4, 0x2

    .line 39
    .line 40
    .line 41
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    .line 42
    move-result v2

    .line 43
    int-to-float v2, v2

    .line 44
    .line 45
    const/high16 v4, 0x42c80000    # 100.0f

    .line 46
    div-float/2addr v2, v4

    .line 47
    .line 48
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 49
    .line 50
    .line 51
    const v2, 0x3f99999a    # 1.2f

    .line 52
    int-to-float p1, p1

    .line 53
    mul-float/2addr p1, v2

    .line 54
    .line 55
    const/high16 v2, 0x42700000    # 60.0f

    .line 56
    sub-float/2addr v2, p1

    .line 57
    const/4 p1, 0x0

    .line 58
    .line 59
    .line 60
    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    .line 61
    move-result v2

    .line 62
    .line 63
    cmpl-float p1, v2, p1

    .line 64
    .line 65
    if-lez p1, :cond_52

    .line 66
    const/4 p1, 0x0

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    .line 70
    .line 71
    const/high16 v3, 0x437f0000    # 255.0f

    .line 72
    mul-float/2addr v2, v3

    .line 73
    div-float/2addr v2, v4

    .line 74
    float-to-int v2, v2

    .line 75
    .line 76
    .line 77
    invoke-static {v2, p1, p1, p1}, Landroid/graphics/Color;->argb(IIII)I

    .line 78
    move-result p1

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 82
    goto :goto_55

    .line 83
    .line 84
    .line 85
    :cond_52
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 86
    .line 87
    .line 88
    :goto_55
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 89
    move-result-object p0

    .line 90
    .line 91
    .line 92
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 93
    move-result-object p0

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 97
    return-void
.end method

.method public final q0()V
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->C0()V

    .line 4
    .line 5
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x0

    .line 11
    .line 12
    if-eqz v1, :cond_1d

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 16
    move-result v1

    .line 17
    .line 18
    if-eqz v1, :cond_2b

    .line 19
    .line 20
    const/16 v1, 0x8

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 24
    .line 25
    iget-object v1, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->v:Landroid/view/animation/Animation;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 29
    goto :goto_2b

    .line 30
    .line 31
    .line 32
    :cond_1d
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 33
    move-result v1

    .line 34
    .line 35
    if-nez v1, :cond_2b

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 39
    .line 40
    iget-object v1, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->u:Landroid/view/animation/Animation;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 44
    .line 45
    .line 46
    :cond_2b
    :goto_2b
    invoke-virtual {v0}, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->g()Z

    .line 47
    move-result v0

    .line 48
    .line 49
    if-eqz v0, :cond_42

    .line 50
    .line 51
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Lfn6;->b()V

    .line 55
    .line 56
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->a0:Lcom/scribd/app/viewer/EdgeTouchEatingRelativeLayout;

    .line 57
    .line 58
    .line 59
    invoke-static {v0, v2}, Lspi;->i(Landroid/view/View;Z)V

    .line 60
    .line 61
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 62
    const/4 v0, 0x1

    .line 63
    .line 64
    .line 65
    invoke-static {p0, v0}, Lspi;->h(Landroid/view/View;Z)V

    .line 66
    return-void

    .line 67
    .line 68
    .line 69
    :cond_42
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->o()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->m0()V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->R()V

    .line 76
    .line 77
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 78
    .line 79
    .line 80
    invoke-static {p0, v2}, Lspi;->h(Landroid/view/View;Z)V

    .line 81
    return-void
.end method

.method public final r(Lxnh;)V
    .registers 9

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    check-cast v0, Lcom/scribd/app/viewer/DocumentViewActivity;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/scribd/app/ui/ScribdActionBarActivity;->getSupportActionBar()Lhb;

    .line 10
    move-result-object v1

    .line 11
    move-object v2, p1

    .line 12
    .line 13
    check-cast v2, Lznh;

    .line 14
    .line 15
    iget-object v2, v2, Lznh;->e:Ltnh;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v2}, Ltnh;->t()I

    .line 19
    move-result v2

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 23
    move-result-object v3

    .line 24
    .line 25
    .line 26
    const v4, 0x7f080370

    .line 27
    .line 28
    .line 29
    invoke-static {v4, v3, v2}, Ll6j;->A(ILandroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 30
    move-result-object v3

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, v3}, Lhb;->y(Landroid/graphics/drawable/Drawable;)V

    .line 34
    .line 35
    iget-object v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->X:Landroid/view/MenuItem;

    .line 36
    .line 37
    if-eqz v3, :cond_30

    .line 38
    .line 39
    .line 40
    invoke-interface {v3}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    .line 41
    move-result-object v4

    .line 42
    .line 43
    .line 44
    invoke-static {v4, v2}, Ll6j;->B(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 45
    move-result-object v4

    .line 46
    .line 47
    .line 48
    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 49
    .line 50
    :cond_30
    iget-object v3, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Y:Landroid/view/MenuItem;

    .line 51
    .line 52
    if-eqz v3, :cond_3f

    .line 53
    .line 54
    .line 55
    invoke-interface {v3}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    .line 56
    move-result-object v4

    .line 57
    .line 58
    .line 59
    invoke-static {v4, v2}, Ll6j;->B(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 60
    move-result-object v4

    .line 61
    .line 62
    .line 63
    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 64
    .line 65
    :cond_3f
    new-instance v3, Landroid/text/SpannableString;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1}, Lhb;->g()Ljava/lang/CharSequence;

    .line 69
    move-result-object v4

    .line 70
    .line 71
    .line 72
    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 73
    .line 74
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    .line 75
    .line 76
    .line 77
    invoke-direct {v4, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    .line 81
    move-result v2

    .line 82
    .line 83
    const/16 v5, 0x12

    .line 84
    const/4 v6, 0x0

    .line 85
    .line 86
    .line 87
    invoke-virtual {v3, v4, v6, v2, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1, v3}, Lhb;->C(Ljava/lang/CharSequence;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 94
    move-result-object v1

    .line 95
    .line 96
    check-cast p1, Lznh;

    .line 97
    .line 98
    iget-object v2, p1, Lznh;->b:Ltnh;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v2}, Ltnh;->t()I

    .line 102
    move-result v3

    .line 103
    .line 104
    .line 105
    invoke-virtual {v1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v2}, Ltnh;->t()I

    .line 109
    move-result v1

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0, v1}, Lcom/scribd/app/ui/ScribdActionBarActivity;->setToolbarBackgroundColor(I)V

    .line 113
    .line 114
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->W:Landroid/view/View;

    .line 115
    .line 116
    iget-object p1, p1, Lznh;->d:Ltnh;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p1}, Ltnh;->t()I

    .line 120
    move-result p1

    .line 121
    .line 122
    .line 123
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 124
    return-void
.end method

.method public r0()V
    .registers 1

    .line 1
    return-void
.end method

.method public final s(ZLfd4;)V
    .registers 9

    .line 1
    .line 2
    new-instance v0, Lbj0;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 6
    move-result-object v1

    .line 7
    .line 8
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 9
    .line 10
    new-instance v3, Lbs5;

    .line 11
    .line 12
    const/16 v4, 0x8

    .line 13
    const/4 v5, 0x0

    .line 14
    .line 15
    .line 16
    invoke-direct {v3, v4, p0, p2, v5}, Lbs5;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    .line 17
    .line 18
    .line 19
    invoke-direct {v0, v1, v2, p1, v3}, Lbj0;-><init>(Landroidx/fragment/app/FragmentActivity;Lscf;ZLbs5;)V

    .line 20
    .line 21
    new-instance p0, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    const-string p2, "checking DRM, docId = "

    .line 24
    .line 25
    .line 26
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v2}, Lscf;->k()I

    .line 30
    move-result p2

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const-string p2, "; isContentTruncated = "

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    move-result-object p0

    .line 46
    .line 47
    const-string p1, "DrmManager"

    .line 48
    .line 49
    .line 50
    invoke-static {p1, p0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2}, Lscf;->k()I

    .line 54
    move-result p0

    .line 55
    .line 56
    new-instance p1, Lunj;

    .line 57
    .line 58
    const/16 p2, 0xe

    .line 59
    .line 60
    .line 61
    invoke-direct {p1, p2, v0}, Lunj;-><init>(ILjava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-static {p0, p1}, Lzxd;->o(ILov6;)V

    .line 65
    return-void
.end method

.method public abstract s0()V
.end method

.method public abstract setTheme(Lxnh;)V
.end method

.method public abstract t()V
.end method

.method public final t0(I)V
    .registers 4

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 3
    .line 4
    iget v0, p0, Lfn6;->e:I

    .line 5
    const/4 v1, 0x4

    .line 6
    .line 7
    if-ne v0, v1, :cond_12

    .line 8
    .line 9
    iget-object p0, p0, Lfn6;->c:Lax3;

    .line 10
    .line 11
    iget-object p0, p0, Lax3;->g:Landroid/widget/TextView;

    .line 12
    .line 13
    .line 14
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 15
    move-result-object p1

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    :cond_12
    return-void
.end method

.method public final u()V
    .registers 5

    .line 1
    .line 2
    sget-object v0, Lbgi;->B:Lbgi;

    .line 3
    .line 4
    .line 5
    invoke-virtual {v0}, Lbgi;->k()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-nez v0, :cond_9

    .line 9
    return-void

    .line 10
    .line 11
    :cond_9
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 12
    .line 13
    new-instance v1, Lvt0;

    .line 14
    .line 15
    const/16 v2, 0x13

    .line 16
    .line 17
    .line 18
    invoke-direct {v1, v2}, Lvt0;-><init>(I)V

    .line 19
    .line 20
    new-instance v2, Ltm6;

    .line 21
    const/4 v3, 0x0

    .line 22
    .line 23
    .line 24
    invoke-direct {v2, p0, v0, v3}, Ltm6;-><init>(Ljava/lang/Object;II)V

    .line 25
    .line 26
    .line 27
    invoke-static {v0}, Lha7;->d(I)Lha7;

    .line 28
    move-result-object p0

    .line 29
    .line 30
    .line 31
    invoke-static {p0}, Ll30;->i(Lla7;)Ld30;

    .line 32
    move-result-object p0

    .line 33
    .line 34
    new-instance v0, Lh10;

    .line 35
    .line 36
    .line 37
    invoke-direct {v0, v3, v1, v2}, Lh10;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 38
    .line 39
    iput-object v0, p0, Ld30;->d:Lpse;

    .line 40
    .line 41
    .line 42
    invoke-static {p0, v3}, Ll30;->c(Ld30;Z)Lm60;

    .line 43
    return-void
.end method

.method public final u0()V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->y()Lznh;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->k0:Loxb;

    .line 7
    .line 8
    iget-object v1, v1, Loxb;->b:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Ljava/util/ArrayList;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 14
    move-result v1

    .line 15
    .line 16
    if-nez v1, :cond_6d

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    sget-object v1, Lznh;->O:Lznh;

    .line 22
    .line 23
    sget-object v2, Lznh;->Q:Lznh;

    .line 24
    .line 25
    sget-object v3, Lznh;->S:Lznh;

    .line 26
    .line 27
    .line 28
    filled-new-array {v1, v2, v3}, [Lznh;

    .line 29
    move-result-object v1

    .line 30
    .line 31
    .line 32
    invoke-static {v1}, Le94;->i([Ljava/lang/Object;)Ljava/util/List;

    .line 33
    move-result-object v1

    .line 34
    .line 35
    .line 36
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 37
    move-result v1

    .line 38
    .line 39
    if-eqz v1, :cond_2a

    .line 40
    .line 41
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->E:Landroid/graphics/drawable/Drawable;

    .line 42
    goto :goto_2c

    .line 43
    .line 44
    :cond_2a
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->D:Landroid/graphics/drawable/Drawable;

    .line 45
    .line 46
    :goto_2c
    iget-object v2, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->A:Landroid/graphics/drawable/LayerDrawable;

    .line 47
    .line 48
    .line 49
    const v3, 0x7f0a028b

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 53
    move-result-object v2

    .line 54
    .line 55
    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    .line 56
    .line 57
    iget-object v0, v0, Lznh;->b:Ltnh;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Ltnh;->t()I

    .line 61
    move-result v0

    .line 62
    .line 63
    .line 64
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 65
    .line 66
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->A:Landroid/graphics/drawable/LayerDrawable;

    .line 67
    .line 68
    .line 69
    const v2, 0x7f0a028c

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    .line 73
    .line 74
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 75
    .line 76
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->A:Landroid/graphics/drawable/LayerDrawable;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 80
    .line 81
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 82
    .line 83
    iget-object v1, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->i:Landroid/widget/TextView;

    .line 84
    .line 85
    iget-object v2, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->w:Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    .line 90
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->j:Landroid/widget/ImageView;

    .line 91
    .line 92
    .line 93
    const v1, 0x7f08047f

    .line 94
    .line 95
    .line 96
    invoke-static {v0, v1}, Lcom/fullstory/FS;->Resources_setImageResource(Landroid/widget/ImageView;I)V

    .line 97
    .line 98
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 99
    .line 100
    .line 101
    const v1, 0x7f13095f

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 105
    move-result-object p0

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 109
    return-void

    .line 110
    .line 111
    .line 112
    :cond_6d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    sget-object v1, Lznh;->O:Lznh;

    .line 115
    .line 116
    sget-object v2, Lznh;->Q:Lznh;

    .line 117
    .line 118
    sget-object v3, Lznh;->S:Lznh;

    .line 119
    .line 120
    .line 121
    filled-new-array {v1, v2, v3}, [Lznh;

    .line 122
    move-result-object v1

    .line 123
    .line 124
    .line 125
    invoke-static {v1}, Le94;->i([Ljava/lang/Object;)Ljava/util/List;

    .line 126
    move-result-object v1

    .line 127
    .line 128
    .line 129
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 130
    move-result v0

    .line 131
    .line 132
    if-eqz v0, :cond_87

    .line 133
    .line 134
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->B:Landroid/graphics/drawable/Drawable;

    .line 135
    goto :goto_89

    .line 136
    .line 137
    :cond_87
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->C:Landroid/graphics/drawable/Drawable;

    .line 138
    .line 139
    :goto_89
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 143
    .line 144
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->b0:Lcom/scribd/app/viewer/ReaderOverFlowMenu;

    .line 145
    .line 146
    iget-object v1, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->i:Landroid/widget/TextView;

    .line 147
    .line 148
    iget-object v2, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->x:Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    .line 153
    iget-object v0, v0, Lcom/scribd/app/viewer/AbstractOverFlowMenu;->j:Landroid/widget/ImageView;

    .line 154
    .line 155
    .line 156
    const v1, 0x7f080080

    .line 157
    .line 158
    .line 159
    invoke-static {v0, v1}, Lcom/fullstory/FS;->Resources_setImageResource(Landroid/widget/ImageView;I)V

    .line 160
    .line 161
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->Q:Landroid/widget/ImageView;

    .line 162
    .line 163
    .line 164
    const v1, 0x7f1301fb

    .line 165
    .line 166
    .line 167
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 168
    move-result-object p0

    .line 169
    .line 170
    .line 171
    invoke-virtual {v0, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 172
    return-void
.end method

.method public final v(ZLjava/lang/Integer;Landroid/content/Intent;)V
    .registers 6

    .line 1
    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    const-string v1, "finishActivity, deleteDocument = "

    .line 5
    .line 6
    .line 7
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v1, ", resultCode = "

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    move-result-object v0

    .line 23
    .line 24
    const-string v1, "DocumentViewFragment"

    .line 25
    .line 26
    .line 27
    invoke-static {v1, v0}, Lu2j;->D(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 31
    move-result-object v0

    .line 32
    .line 33
    if-nez v0, :cond_22

    .line 34
    return-void

    .line 35
    .line 36
    :cond_22
    if-eqz p1, :cond_2e

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 40
    move-result-object p1

    .line 41
    .line 42
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->H:I

    .line 43
    const/4 v1, 0x1

    .line 44
    .line 45
    .line 46
    invoke-static {p1, v0, v1}, Lwdb;->f(Landroid/content/Context;IZ)V

    .line 47
    .line 48
    .line 49
    :cond_2e
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 50
    move-result-object p1

    .line 51
    .line 52
    .line 53
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 54
    move-result p2

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 61
    move-result-object p0

    .line 62
    .line 63
    check-cast p0, Lcom/scribd/app/viewer/DocumentViewActivity;

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewActivity;->k()V

    .line 67
    return-void
.end method

.method public final v0()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->j0:Lv77;

    .line 3
    .line 4
    iget-object v1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->S()Z

    .line 8
    move-result v2

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->U()Z

    .line 12
    move-result p0

    .line 13
    .line 14
    iget-object v3, v0, Lv77;->a:Lcom/scribd/app/viewer/end_of_reading/EndOfReadingBanner;

    .line 15
    .line 16
    iget-object v4, v0, Lv77;->c:Lscf;

    .line 17
    .line 18
    if-eqz v4, :cond_3b

    .line 19
    .line 20
    .line 21
    invoke-virtual {v4}, Lscf;->u()Z

    .line 22
    move-result v4

    .line 23
    .line 24
    if-nez v4, :cond_20

    .line 25
    .line 26
    iget-object v4, v0, Lv77;->c:Lscf;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v4}, Lscf;->s()Z

    .line 30
    move-result v4

    .line 31
    .line 32
    if-eqz v4, :cond_3b

    .line 33
    .line 34
    :cond_20
    if-eqz v2, :cond_3b

    .line 35
    .line 36
    if-eqz p0, :cond_3b

    .line 37
    .line 38
    if-eqz v1, :cond_3b

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1}, Lj8;->A()Z

    .line 42
    move-result p0

    .line 43
    .line 44
    if-eqz p0, :cond_3b

    .line 45
    const/4 p0, 0x0

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V

    .line 49
    .line 50
    iget-object p0, v0, Lv77;->c:Lscf;

    .line 51
    .line 52
    .line 53
    invoke-static {p0}, Lvd6;->C(Lscf;)Lcom/scribd/api/models/Document;

    .line 54
    move-result-object p0

    .line 55
    const/4 v0, 0x1

    .line 56
    .line 57
    .line 58
    invoke-static {v0, p0}, Loz4;->c(ILcom/scribd/api/models/Document;)V

    .line 59
    return-void

    .line 60
    .line 61
    :cond_3b
    const/16 p0, 0x8

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V

    .line 65
    return-void
.end method

.method public final w()Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 4
    move-result-object p0

    .line 5
    .line 6
    const-string v0, "DocumentChaptersPageFragment"

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 10
    move-result-object p0

    .line 11
    .line 12
    check-cast p0, Lcom/scribd/app/viewer/chapters_and_annotations/DocumentAnnotationsPageFragment;

    .line 13
    return-object p0
.end method

.method public final w0(I)V
    .registers 4

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    iget-boolean v1, v0, Lscf;->j:Z

    .line 5
    .line 6
    if-eqz v1, :cond_10

    .line 7
    .line 8
    iget-object v0, v0, Lscf;->m:Lnk6;

    .line 9
    .line 10
    if-eqz v0, :cond_10

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lnk6;->isFullVersionAvailable()Z

    .line 14
    move-result v0

    .line 15
    .line 16
    if-nez v0, :cond_14

    .line 17
    .line 18
    :cond_10
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 19
    .line 20
    if-lez v0, :cond_2c

    .line 21
    .line 22
    :cond_14
    iget v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->L:I

    .line 23
    .line 24
    if-gtz v0, :cond_19

    .line 25
    goto :goto_2c

    .line 26
    .line 27
    :cond_19
    new-instance v0, Ls30;

    .line 28
    const/4 v1, 0x5

    .line 29
    .line 30
    .line 31
    invoke-direct {v0, p0, p1, v1}, Ls30;-><init>(Ljava/lang/Object;II)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 35
    move-result-object p1

    .line 36
    .line 37
    if-eqz p1, :cond_2c

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    .line 41
    move-result-object p0

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 45
    :cond_2c
    :goto_2c
    return-void
.end method

.method public abstract x()Ljava/util/List;
.end method

.method public final x0(Z)V
    .registers 4

    .line 1
    .line 2
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->g1:Lfn6;

    .line 3
    .line 4
    iget v0, p0, Lfn6;->e:I

    .line 5
    const/4 v1, 0x4

    .line 6
    .line 7
    if-eq v0, v1, :cond_12

    .line 8
    .line 9
    iget-object p0, p0, Lfn6;->b:Lkei;

    .line 10
    .line 11
    if-eqz p1, :cond_f

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lkei;->U1()V

    .line 15
    return-void

    .line 16
    .line 17
    .line 18
    :cond_f
    invoke-virtual {p0}, Ln5;->J1()V

    .line 19
    :cond_12
    return-void
.end method

.method public final y()Lznh;
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->t:Lsnh;

    .line 3
    .line 4
    iget-object p0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 5
    .line 6
    .line 7
    invoke-static {p0}, Lpdb;->j(Lscf;)Lqnh;

    .line 8
    move-result-object p0

    .line 9
    .line 10
    check-cast v0, Laoh;

    .line 11
    .line 12
    new-instance v1, Luhg;

    .line 13
    .line 14
    iget-object v0, v0, Laoh;->a:Ldoh;

    .line 15
    .line 16
    .line 17
    invoke-direct {v1, p0, v0}, Luhg;-><init>(Lwdb;Ldoh;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Luhg;->t()Lznh;

    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method

.method public abstract y0()V
.end method

.method public abstract z()Lzrd$a;
.end method

.method public final z0(Lnk6;)V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->I:Lscf;

    .line 3
    .line 4
    if-eqz v0, :cond_1e

    .line 5
    .line 6
    iput-object p1, v0, Lscf;->m:Lnk6;

    .line 7
    .line 8
    sget-object p1, Lbgi;->B:Lbgi;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Lbgi;->c()Lcom/scribd/api/models/UserAccountInfo;

    .line 12
    move-result-object p1

    .line 13
    .line 14
    .line 15
    invoke-static {v0, p1}, Lu61;->E(Lscf;Lcom/scribd/api/models/UserAccountInfo;)Lj8;

    .line 16
    move-result-object p1

    .line 17
    .line 18
    iput-object p1, p0, Lcom/scribd/app/viewer/DocumentViewFragment;->l0:Lj8;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->v0()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->M()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->B0()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Lcom/scribd/app/viewer/DocumentViewFragment;->D0()Z

    .line 31
    :cond_1e
    return-void
.end method
