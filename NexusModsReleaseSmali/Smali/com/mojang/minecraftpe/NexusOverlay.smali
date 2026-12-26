.class public Lcom/mojang/minecraftpe/NexusOverlay;
.super Landroid/view/View;
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnTouchListener;

.field private cps:Landroid/widget/TextView;
.field private taps:[J
.field private idx:I
.field private del:I
.field private delAt:J
.field private ox:F
.field private oy:F

.field private static me:Lcom/mojang/minecraftpe/NexusOverlay;
.field private act:Landroid/app/Activity;
.field private btn:Landroid/widget/Button;
.field private paint:Landroid/graphics/Paint;
.field private player:Landroid/media/MediaPlayer;
.field private bg:Landroid/media/MediaPlayer;
.field private tab:I
.field private bg:Landroid/graphics/drawable/GradientDrawable;
.field private box:Landroid/widget/LinearLayout;
.field private mode:I
.field private rgb:Z
.field private current:Ljava/lang/String;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    const/16 v0, 0x28
    new-array v0, v0, [J
    iput-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->taps:[J
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "mode"
    const/4 p1, 0x0
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->mode:I
    const-string v1, "rgb"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->rgb:Z
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->paint:Landroid/graphics/Paint;
    return-void
.end method

.method public static showNexus(Landroid/app/Activity;)V
    .locals 4
    sget-object v0, Lcom/mojang/minecraftpe/NexusOverlay;->me:Lcom/mojang/minecraftpe/NexusOverlay;
    if-eqz v0, :new
    iget-object v1, v0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    if-ne v1, p0, :new
    return-void
    :new
    new-instance v0, Lcom/mojang/minecraftpe/NexusOverlay;
    invoke-direct {v0, p0}, Lcom/mojang/minecraftpe/NexusOverlay;-><init>(Landroid/app/Activity;)V
    sput-object v0, Lcom/mojang/minecraftpe/NexusOverlay;->me:Lcom/mojang/minecraftpe/NexusOverlay;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    const-wide/16 v2, 0x7d0
    invoke-virtual {v1, v0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public run()V
    .locals 9
    :try_a
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->bg:Landroid/graphics/drawable/GradientDrawable;
    if-eqz v0, :first
    invoke-static {}, Lcom/mojang/minecraftpe/NexusOverlay;->hue()I
    move-result v1
    const/4 v2, 0x4
    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->invalidate()V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->tick()V
    const-wide/16 v1, 0x50
    invoke-virtual {p0, p0, v1, v2}, Lcom/mojang/minecraftpe/NexusOverlay;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
    :first
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v2
    if-nez v2, :ready
    const-wide/16 v3, 0x3e8
    invoke-virtual {v1, p0, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
    :ready
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object v3
    const/16 v4, 0x78
    const/16 v5, 0x318
    const/16 v6, 0x33
    invoke-static {v2, v4, v4, v5, v6}, Lcom/mojang/minecraftpe/NexusOverlay;->lp(Landroid/os/IBinder;IIII)Landroid/view/WindowManager$LayoutParams;
    move-result-object v7
    invoke-interface {v3, p0, v7}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v4, Landroid/widget/Button;
    invoke-direct {v4, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v5, "NEXUS"
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v4, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v4, p0}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    iput-object v4, p0, Lcom/mojang/minecraftpe/NexusOverlay;->btn:Landroid/widget/Button;
    const/4 v5, -0x2
    const v6, 0x40008
    const/16 v7, 0x33
    invoke-static {v2, v5, v5, v6, v7}, Lcom/mojang/minecraftpe/NexusOverlay;->lp(Landroid/os/IBinder;IIII)Landroid/view/WindowManager$LayoutParams;
    move-result-object v7
    const/16 v8, 0x50
    iput v8, v7, Landroid/view/WindowManager$LayoutParams;->x:I
    invoke-interface {v3, v4, v7}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->bgResume()V
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v6, -0x1983c513
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v6, 0x41400000
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    iput-object v5, p0, Lcom/mojang/minecraftpe/NexusOverlay;->bg:Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v5, -0x1
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v5, 0x41100000
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextSize(F)V
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setMinHeight(I)V
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setMinimumHeight(I)V
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setMinWidth(I)V
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setMinimumWidth(I)V
    const/16 v5, 0x10
    const/16 v6, 0x8
    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V
    invoke-virtual {p0, p0}, Lcom/mojang/minecraftpe/NexusOverlay;->post(Ljava/lang/Runnable;)Z
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v4
    const-string v5, "cps"
    const/4 v6, 0x0
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v5
    if-eqz v5, :try_b
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->toggleCps()V
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :err
    :err
    return-void
.end method

.method private static lp(Landroid/os/IBinder;IIII)Landroid/view/WindowManager$LayoutParams;
    .locals 6
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    move v1, p1
    move v2, p2
    const/16 v3, 0x3e8
    move v4, p3
    const/4 v5, -0x3
    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
    iput-object p0, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;
    iput p4, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
    return-object v0
.end method

.method private static hue()I
    .locals 4
    const/4 v0, 0x3
    new-array v0, v0, [F
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    long-to-int v1, v1
    div-int/lit8 v1, v1, 0xa
    rem-int/lit16 v1, v1, 0x168
    int-to-float v1, v1
    const/4 v2, 0x0
    aput v1, v0, v2
    const/high16 v1, 0x3f800000
    const/4 v2, 0x1
    aput v1, v0, v2
    const/4 v2, 0x2
    aput v1, v0, v2
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v0
    return v0
.end method

.method private add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    .locals 3
    new-instance v0, Landroid/widget/Button;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V
    invoke-direct {p0, v0, p3}, Lcom/mojang/minecraftpe/NexusOverlay;->style(Landroid/widget/Button;I)V
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 3
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    const-string v1, "nexus_music"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method private render()V
    .locals 9
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->box:Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    new-instance v5, Landroid/widget/HorizontalScrollView;
    invoke-direct {v5, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v3, "Mira"
    const/4 v4, 0x0
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Música"
    const/4 v4, 0x1
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Criador"
    const/4 v4, 0x2
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "HUD"
    const/4 v4, 0x3
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Studio"
    const/4 v4, 0x4
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Person"
    const/4 v4, 0x5
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Todos"
    const/4 v4, 0x6
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Créditos"
    const/4 v4, 0x7
    invoke-direct {p0, v1, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const/4 v4, 0x3
    iget v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->tab:I
    if-ne v1, v4, :nothud
    const-string v3, "CPS: ligar / desligar"
    const/16 v4, 0x1e
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    return-void
    :nothud
    const/4 v4, 0x4
    if-ne v1, v4, :notstud
    sget-boolean v5, Lcom/mojang/minecraftpe/NexusStudio;->recording:Z
    if-eqz v5, :rec_start
    const-string v3, "\u23F9 Encerrar gravação"
    goto :rec_add
    :rec_start
    const-string v3, "\u23FA Gravar tela"
    :rec_add
    const/16 v4, 0x30
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    sget-boolean v5, Lcom/mojang/minecraftpe/NexusStudio;->micOn:Z
    if-eqz v5, :mic_off
    const-string v3, "\uD83C\uDF99 Microfone: ligado"
    goto :mic_add
    :mic_off
    const-string v3, "\uD83C\uDF99 Microfone: desligado"
    :mic_add
    const/16 v4, 0x31
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    return-void
    :notstud
    const/4 v4, 0x5
    if-ne v1, v4, :notper
    const-string v3, "Roxo neon"
    const/16 v4, 0x50
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Azul"
    const/16 v4, 0x51
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Verde"
    const/16 v4, 0x52
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Vermelho"
    const/16 v4, 0x53
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Branco"
    const/16 v4, 0x54
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    return-void
    :notper
    const/4 v4, 0x7
    if-ne v1, v4, :notcred
    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "Nexus Client Mods\nBy Miguelrs2025__\n\nMúsica de fundo: \"Ambient wave\" por Erokia\nFreesound.org (link na aba abaixo)\n\n\"You are free to share (to copy, distribute and transmit) and to remix (to adapt and modify) as long as you credit the author of the sound and do not use the sound for commercial purposes\""
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v4, -0x1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v4, 0x18
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v3, "Abrir página do autor (Freesound)"
    const/16 v4, 0xa0
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    return-void
    :notcred
    const/4 v4, 0x6
    if-ne v1, v4, :nottodos
    const-string v3, "CPS: ligar / desligar"
    const/16 v4, 0x1e
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Importar música"
    const/16 v4, 0x14
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v3, "Música de fundo: ligar / desligar"
    const/16 v4, 0x90
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    return-void
    :nottodos
    if-nez v1, :notaim
    new-instance v1, Landroid/widget/GridLayout;
    invoke-direct {v1, v2}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x5
    invoke-virtual {v1, v3}, Landroid/widget/GridLayout;->setColumnCount(I)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v3, "🚫 Básica|✚ Cruz|● Ponto|◯ Círculo|⌖ Sniper|✕ Xis|□ Quadrado|🌈 RGB|Desativar mira"
    const-string v4, "\\|"
    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    :aim
    array-length v5, v3
    if-ge v4, v5, :end
    aget-object v5, v3, v4
    add-int/lit8 v6, v4, 0xa
    invoke-direct {p0, v1, v5, v6}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    add-int/lit8 v4, v4, 0x1
    goto :aim
    :notaim
    const/4 v3, 0x1
    if-ne v1, v3, :credit
    const-string v3, "＋ Importar música"
    const/16 v4, 0x14
    invoke-direct {p0, v0, v3, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v3, "n"
    const/4 v4, 0x0
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    :song
    if-ge v4, v5, :end
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v3, "f"
    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const-string v3, "?"
    invoke-interface {v1, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v7, "[.][^.]*$"
    const-string v8, ""
    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v8, "\n"
    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-direct {p0, v0, v7, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->row(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    add-int/lit8 v4, v4, 0x1
    goto :song
    :credit
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "Nexus Client Mods 1.0\nBy Miguelrs2025__\nCode: Gemini e Claude • Editado por miguelrs2025__\nCódigo aberto: ao distribuir, mantenha os créditos.\n\n:D"
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :end
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    invoke-direct {p0, p1}, Lcom/mojang/minecraftpe/NexusOverlay;->click(Landroid/view/View;)V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "mode"
    iget v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->mode:I
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v1, "rgb"
    iget-boolean v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->rgb:Z
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v1, "cps"
    iget-object v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->cps:Landroid/widget/TextView;
    const/4 v3, 0x0
    if-eqz v2, :off
    const/4 v3, 0x1
    :off
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->box:Landroid/widget/LinearLayout;
    if-eqz v0, :end
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->render()V
    :end
    return-void
.end method

.method private click(Landroid/view/View;)V
    .locals 8
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->btn:Landroid/widget/Button;
    if-ne p1, v0, :item
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/16 v2, 0xc
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    iput-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->box:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/ScrollView;
    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->render()V
    new-instance v3, Landroid/app/AlertDialog$Builder;
    invoke-direct {v3, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v4
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v3
    const/16 v5, 0x8
    invoke-virtual {v3, v5, v5}, Landroid/view/Window;->setFlags(II)V
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V
    check-cast v1, Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v4
    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v4
    invoke-virtual {v4}, Landroid/view/View;->getSystemUiVisibility()I
    move-result v4
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0, v4}, Landroid/view/View;->setSystemUiVisibility(I)V
    invoke-virtual {v3, v5}, Landroid/view/Window;->clearFlags(I)V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v4
    const-string v5, "theme"
    const/4 v6, 0x0
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    invoke-static {v5}, Lcom/mojang/minecraftpe/NexusOverlay;->palette(I)[I
    move-result-object v5
    const/4 v6, 0x0
    aget v4, v5, v6
    const/4 v6, 0x1
    aget v5, v5, v6
    invoke-static {v4, v5}, Lcom/mojang/minecraftpe/NexusOverlay;->shape(II)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I
    mul-int/lit8 v4, v4, 0x3
    div-int/lit8 v4, v4, 0x4
    mul-int/lit8 v4, v4, 0x6
    div-int/lit8 v4, v4, 0x5
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v5
    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I
    mul-int/lit8 v5, v5, 0x9
    div-int/lit8 v5, v5, 0xa
    invoke-virtual {v3, v4, v5}, Landroid/view/Window;->setLayout(II)V
    return-void
    :item
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 0x3e8
    if-lt v0, v1, :nodel
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    iget v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->del:I
    if-ne v0, v3, :first
    iget-wide v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->delAt:J
    sub-long v3, v1, v3
    const-wide/16 v1, 0x320
    cmp-long v5, v3, v1
    if-gtz v5, :again
    add-int/lit16 v0, v0, -0x3e8
    invoke-direct {p0, v0}, Lcom/mojang/minecraftpe/NexusOverlay;->remove(I)Z
    return-void
    :again
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    :first
    iput v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->del:I
    iput-wide v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->delAt:J
    return-void
    :nodel
    const/16 v1, 0xa0
    if-ne v0, v1, :nolink
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.VIEW"
    const-string v3, "https://freesound.org/people/Erokia/"
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    iget-object v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
    :nolink
    const/16 v1, 0x90
    if-ne v0, v1, :nobg
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->toggleBg()V
    return-void
    :nobg
    const/16 v1, 0x50
    if-lt v0, v1, :notheme
    const/16 v1, 0x55
    if-ge v0, v1, :notheme
    invoke-direct {p0, v0}, Lcom/mojang/minecraftpe/NexusOverlay;->theme(I)V
    return-void
    :notheme
    const/16 v1, 0x30
    if-ne v0, v1, :norec
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-static {v1}, Lcom/mojang/minecraftpe/NexusStudio;->studioRecord(Landroid/app/Activity;)V
    return-void
    :norec
    const/16 v1, 0x31
    if-ne v0, v1, :nomic
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-static {v1}, Lcom/mojang/minecraftpe/NexusStudio;->toggleMic(Landroid/app/Activity;)V
    return-void
    :nomic
    const/16 v1, 0x1e
    if-ne v0, v1, :nocps
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->toggleCps()V
    return-void
    :nocps
    const/16 v1, 0x8
    if-ge v0, v1, :n1
    iput v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->tab:I
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->render()V
    return-void
    :n1
    const/16 v1, 0x64
    if-ge v0, v1, :song
    const/16 v1, 0x14
    if-eq v0, v1, :pick
    add-int/lit8 v0, v0, -0xa
    if-eqz v0, :locked
    const/4 v1, 0x7
    if-ne v0, v1, :n2
    iget-boolean v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->rgb:Z
    xor-int/lit8 v0, v0, 0x1
    iput-boolean v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->rgb:Z
    return-void
    :n2
    const/16 v1, 0x8
    if-ne v0, v1, :set
    const/4 v0, 0x0
    :set
    iput v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->mode:I
    :locked
    return-void
    :pick
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "audio/*"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    const/16 v2, 0x1e61
    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
    :song
    add-int/lit8 v0, v0, -0x64
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "u"
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, ""
    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/mojang/minecraftpe/NexusOverlay;->play(Ljava/lang/String;)V
    return-void
.end method

.method private play(Ljava/lang/String;)V
    .locals 4
    :try_a
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->player:Landroid/media/MediaPlayer;
    if-eqz v0, :new
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->current:Ljava/lang/String;
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :drop
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z
    move-result v1
    if-eqz v1, :resume
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    return-void
    :resume
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    return-void
    :drop
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :new
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V
    iput-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->player:Landroid/media/MediaPlayer;
    iput-object p1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->current:Ljava/lang/String;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V
    const/4 v3, 0x1
    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "bgsong"
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :err
    return-void
    :err
    move-exception v0
    const/4 v1, 0x0
    iput-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->player:Landroid/media/MediaPlayer;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v2, 0x1
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public static onResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 10
    const/16 v0, 0x1e70
    if-ne p1, v0, :notstud2
    invoke-static {p0, p2, p3}, Lcom/mojang/minecraftpe/NexusStudio;->onProjection(Landroid/app/Activity;ILandroid/content/Intent;)V
    return-void
    :notstud2
    const/16 v0, 0x1e61
    if-ne p1, v0, :end
    const/4 v0, -0x1
    if-ne p2, v0, :end
    if-eqz p3, :end
    sget-object v0, Lcom/mojang/minecraftpe/NexusOverlay;->me:Lcom/mojang/minecraftpe/NexusOverlay;
    if-eqz v0, :end
    :try_a
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v5
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    const/4 v1, 0x1
    invoke-virtual {v4, v5, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    const/4 v6, 0x0
    const/4 v7, 0x0
    const/4 v8, 0x0
    const/4 v9, 0x0
    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z
    const-string v2, "_display_name"
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    invoke-direct {v0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "n"
    const/4 v4, 0x0
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v4
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v6
    const-string v7, "f"
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-interface {v1, v7, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v7, "u"
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-interface {v1, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    add-int/lit8 v4, v4, 0x1
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {v0}, Lcom/mojang/minecraftpe/NexusOverlay;->render()V
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :end
    :end
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    iget v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->mode:I
    if-nez v0, :go
    return-void
    :go
    iget-object v6, p0, Lcom/mojang/minecraftpe/NexusOverlay;->paint:Landroid/graphics/Paint;
    const/4 v1, -0x1
    iget-boolean v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->rgb:Z
    if-eqz v2, :color
    invoke-static {}, Lcom/mojang/minecraftpe/NexusOverlay;->hue()I
    move-result v1
    :color
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v1, 0x40800000
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    const/4 v2, 0x2
    if-ne v0, v2, :st
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    :st
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v7, 0x42700000
    const/high16 v8, 0x41a00000
    const/4 v1, 0x5
    if-ne v0, v1, :sq
    const/high16 v1, 0x42340000
    invoke-virtual {p1, v1, v7, v7}, Landroid/graphics/Canvas;->rotate(FFF)V
    goto :lines
    :sq
    const/4 v1, 0x6
    if-ne v0, v1, :notsq
    const/high16 v1, 0x42200000
    const/high16 v2, 0x42a00000
    move-object v0, p1
    move v3, v2
    move v4, v2
    move v2, v1
    move-object v5, v6
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    return-void
    :notsq
    const/4 v1, 0x1
    if-ne v0, v1, :notcross
    goto :lines
    :notcross
    if-ne v0, v2, :big
    const/high16 v8, 0x40c00000
    :big
    invoke-virtual {p1, v7, v7, v8, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const/4 v1, 0x4
    if-ne v0, v1, :end
    :lines
    move-object v0, p1
    const/high16 v1, 0x41f00000
    move v2, v7
    const/high16 v3, 0x42b40000
    move v4, v7
    move-object v5, v6
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    move v1, v7
    const/high16 v2, 0x41f00000
    move v3, v7
    const/high16 v4, 0x42b40000
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :end
    return-void
.end method

.method private tick()V
    .locals 9
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    const/4 v2, 0x2
    new-array v3, v2, [I
    new-array v4, v2, [I
    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationOnScreen([I)V
    invoke-virtual {p0, v4}, Lcom/mojang/minecraftpe/NexusOverlay;->getLocationOnScreen([I)V
    invoke-virtual {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/view/WindowManager$LayoutParams;
    const/4 v5, 0x0
    aget v6, v3, v5
    aget v7, v4, v5
    sub-int/2addr v6, v7
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I
    move-result v7
    div-int/lit8 v7, v7, 0x2
    add-int/2addr v6, v7
    add-int/lit8 v6, v6, -0x3c
    const/4 v5, 0x1
    aget v7, v3, v5
    aget v8, v4, v5
    sub-int/2addr v7, v8
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I
    move-result v8
    div-int/lit8 v8, v8, 0x2
    add-int/2addr v7, v8
    add-int/lit8 v7, v7, -0x3c
    if-nez v6, :move
    if-eqz v7, :count
    :move
    iget v8, v2, Landroid/view/WindowManager$LayoutParams;->x:I
    add-int/2addr v8, v6
    iput v8, v2, Landroid/view/WindowManager$LayoutParams;->x:I
    iget v8, v2, Landroid/view/WindowManager$LayoutParams;->y:I
    add-int/2addr v8, v7
    iput v8, v2, Landroid/view/WindowManager$LayoutParams;->y:I
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object v0
    move-object v1, p0
    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :count
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->cps:Landroid/widget/TextView;
    if-eqz v0, :end
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    iget-object v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->taps:[J
    const/4 v4, 0x0
    const/4 v5, 0x0
    :loop
    array-length v6, v3
    if-ge v4, v6, :show
    aget-wide v6, v3, v4
    sub-long v6, v1, v6
    const-wide/16 v1, 0x3e8
    cmp-long v8, v6, v1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    if-gez v8, :next
    add-int/lit8 v5, v5, 0x1
    :next
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :show
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "CPS: "
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :end
    return-void
.end method

.method private toggleCps()V
    .locals 8
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object v1
    iget-object v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->cps:Landroid/widget/TextView;
    if-eqz v2, :on
    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    const/4 v2, 0x0
    iput-object v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->cps:Landroid/widget/TextView;
    return-void
    :on
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "CPS: 0"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const v3, -0x60000000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V
    const/16 v3, 0x10
    const/16 v4, 0x8
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v3
    const/4 v4, -0x2
    const/16 v5, 0x8
    const/16 v6, 0x33
    invoke-static {v3, v4, v4, v5, v6}, Lcom/mojang/minecraftpe/NexusOverlay;->lp(Landroid/os/IBinder;IIII)Landroid/view/WindowManager$LayoutParams;
    move-result-object v3
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v4
    const-string v5, "cx"
    const/16 v6, 0x64
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->x:I
    const-string v5, "cy"
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->y:I
    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iput-object v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->cps:Landroid/widget/TextView;
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->btn:Landroid/widget/Button;
    if-ne p1, v1, :drag
    const/4 v1, 0x4
    if-ne v0, v1, :no
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->taps:[J
    iget v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->idx:I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v3
    aput-wide v3, v1, v2
    add-int/lit8 v2, v2, 0x1
    rem-int/lit8 v2, v2, 0x28
    iput v2, p0, Lcom/mojang/minecraftpe/NexusOverlay;->idx:I
    :no
    const/4 v0, 0x0
    return v0
    :drag
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/view/WindowManager$LayoutParams;
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    if-nez v0, :moving
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I
    int-to-float v4, v4
    sub-float/2addr v4, v2
    iput v4, p0, Lcom/mojang/minecraftpe/NexusOverlay;->ox:F
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I
    int-to-float v4, v4
    sub-float/2addr v4, v3
    iput v4, p0, Lcom/mojang/minecraftpe/NexusOverlay;->oy:F
    goto :yes
    :moving
    iget v4, p0, Lcom/mojang/minecraftpe/NexusOverlay;->ox:F
    add-float/2addr v2, v4
    float-to-int v2, v2
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I
    iget v4, p0, Lcom/mojang/minecraftpe/NexusOverlay;->oy:F
    add-float/2addr v3, v4
    float-to-int v3, v3
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object v0
    invoke-interface {v0, p1, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :yes
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v2, 0x1
    if-ne v0, v2, :keep
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "cx"
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v3, "cy"
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :keep
    const/4 v0, 0x1
    return v0
.end method

.method private static shape(II)Landroid/graphics/drawable/Drawable;
    .locals 3
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v1, 0x41a00000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v1, 0x3
    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    new-instance v1, Landroid/graphics/drawable/InsetDrawable;
    const/4 v2, 0x5
    invoke-direct {v1, v0, v2}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V
    return-object v1
.end method

.method private style(Landroid/widget/Button;I)V
    .locals 5
    const v0, 0xff2a0f4a
    const v1, 0xffb026ff
    add-int/lit8 v2, p2, -0xa
    iget v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->mode:I
    if-eqz v3, :a
    if-eq v2, v3, :on
    :a
    iget v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->tab:I
    if-eq p2, v3, :on
    const/16 v3, 0x11
    if-ne p2, v3, :b
    iget-boolean v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->rgb:Z
    if-nez v3, :on
    :b
    add-int/lit8 v2, p2, -0x64
    if-ltz v2, :draw
    goto :draw
    :on
    const v0, 0xffb026ff
    const v1, 0xffe0aaff
    :draw
    invoke-static {v0, v1}, Lcom/mojang/minecraftpe/NexusOverlay;->shape(II)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    mul-int/lit8 v0, v0, 0x8
    const/16 v1, 0x8
    if-ge p2, v1, :c
    div-int/lit8 v0, v0, 0x14
    goto :w
    :c
    const/16 v1, 0x13
    if-ge p2, v1, :end
    div-int/lit8 v0, v0, 0x32
    :w
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setWidth(I)V
    :end
    return-void
.end method

.method private remove(I)Z
    .locals 9
    move v0, p1
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "n"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    add-int/lit8 v3, v3, -0x1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    :loop
    if-ge v0, v3, :done
    add-int/lit8 v5, v0, 0x1
    const-string v2, "f"
    :copy
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v7, ""
    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v2, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v7, "u"
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    move-object v2, v7
    if-eqz v8, :copy
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->render()V
    const/4 v0, 0x1
    return v0
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 2
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V
    if-eqz p1, :end
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->player:Landroid/media/MediaPlayer;
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z
    move-result v1
    if-eqz v1, :end
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :end
    return-void
.end method

.method private row(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    .locals 6
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x2
    const/high16 v1, 0x3f800000
    invoke-direct {v3, v4, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v2, "Apagar 2x"
    add-int/lit16 v3, p3, 0x3e8
    invoke-direct {p0, v0, v2, v3}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    const-string v2, "▶ Tocar"
    iget-object v3, p0, Lcom/mojang/minecraftpe/NexusOverlay;->player:Landroid/media/MediaPlayer;
    if-eqz v3, :put
    invoke-virtual {v3}, Landroid/media/MediaPlayer;->isPlaying()Z
    move-result v3
    if-eqz v3, :put
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v3
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    const-string v5, "u"
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const-string v5, ""
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iget-object v4, p0, Lcom/mojang/minecraftpe/NexusOverlay;->current:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :put
    const-string v2, "⏸ Pausar"
    :put
    add-int/lit8 v3, p3, 0x64
    invoke-direct {p0, v0, v2, v3}, Lcom/mojang/minecraftpe/NexusOverlay;->add(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-void
.end method


.method private static palette(I)[I
    .locals 4
    const/4 v0, 0x2
    new-array v0, v0, [I
    if-eqz p0, :c0
    const/4 v1, 0x1
    if-eq p0, v1, :c1
    const/4 v1, 0x2
    if-eq p0, v1, :c2
    const/4 v1, 0x3
    if-eq p0, v1, :c3
    goto :c4
    :c0
    const v1, 0xff1a0b2e
    const v2, 0xffb026ff
    goto :out
    :c1
    const v1, 0xff0a1a2e
    const v2, 0xff00b4ff
    goto :out
    :c2
    const v1, 0xff0a2e14
    const v2, 0xff39ff14
    goto :out
    :c3
    const v1, 0xff2e0a0a
    const v2, 0xffff2e4d
    goto :out
    :c4
    const v1, 0xff1e1e1e
    const v2, 0xffffffff
    :out
    const/4 v3, 0x0
    aput v1, v0, v3
    const/4 v3, 0x1
    aput v2, v0, v3
    return-object v0
.end method

.method private theme(I)V
    .locals 3
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "theme"
    add-int/lit8 v2, p1, -0x50
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method


.method private prefsOn()Z
    .locals 2
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "bgon"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public bgStart()V
    .locals 5
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->bg:Landroid/media/MediaPlayer;
    if-nez v0, :ret
    :try_a
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusOverlay;->act:Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v3, "Minecraft-Ambient.mp3"
    new-instance v2, Ljava/io/File;
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z
    move-result v3
    if-eqz v3, :download
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V
    iput-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->bg:Landroid/media/MediaPlayer;
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V
    const/4 v3, 0x1
    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :ret
    goto :ret
    :download
    new-instance v0, Lcom/mojang/minecraftpe/NexusDownload;
    invoke-direct {v0, p0, v2}, Lcom/mojang/minecraftpe/NexusDownload;-><init>(Lcom/mojang/minecraftpe/NexusOverlay;Ljava/io/File;)V
    new-instance v1, Ljava/lang/Thread;
    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :ret
    return-void
.end method

.method private bgStop()V
    .locals 1
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->bg:Landroid/media/MediaPlayer;
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/mojang/minecraftpe/NexusOverlay;->bg:Landroid/media/MediaPlayer;
    :end
    return-void
.end method

.method private bgResume()V
    .locals 1
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefsOn()Z
    move-result v0
    if-eqz v0, :end
    invoke-virtual {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->bgStart()V
    :end
    return-void
.end method

.method private toggleBg()V
    .locals 3
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefsOn()Z
    move-result v2
    xor-int/lit8 v2, v2, 0x1
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "bgon"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    if-eqz v2, :off
    invoke-virtual {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->bgStart()V
    return-void
    :off
    invoke-direct {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->bgStop()V
    return-void
.end method
