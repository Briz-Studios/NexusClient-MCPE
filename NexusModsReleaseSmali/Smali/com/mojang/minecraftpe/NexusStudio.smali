.class public Lcom/mojang/minecraftpe/NexusStudio;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/view/View$OnClickListener;

.field public static micOn:Z
.field public static recording:Z
.field private static proj:Landroid/media/projection/MediaProjection;
.field private static vd:Landroid/hardware/display/VirtualDisplay;
.field private static rec:Landroid/media/MediaRecorder;
.field private static last:Ljava/lang/String;
.field private static ctx:Landroid/app/Activity;
.field private static dlg:Landroid/app/AlertDialog;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static toggleMic(Landroid/app/Activity;)V
    .locals 4
    sget-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->micOn:Z
    xor-int/lit8 v0, v0, 0x1
    sput-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->micOn:Z
    if-eqz v0, :off
    const-string v1, "android.permission.RECORD_AUDIO"
    invoke-virtual {p0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :ok
    const/4 v2, 0x1
    new-array v3, v2, [Ljava/lang/String;
    const/4 v2, 0x0
    aput-object v1, v3, v2
    const/16 v2, 0x1e71
    invoke-virtual {p0, v3, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :ok
    const-string v1, "Microfone: ligado"
    goto :show
    :off
    const-string v1, "Microfone: desligado"
    :show
    const/4 v2, 0x1
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public static studioRecord(Landroid/app/Activity;)V
    .locals 6
    sget-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->recording:Z
    if-nez v0, :confirm
    const-string v1, "media_projection"
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/media/projection/MediaProjectionManager;
    invoke-virtual {v1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;
    move-result-object v1
    const/16 v2, 0x1e70
    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
    :confirm
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "Encerrar a gravação?"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v3, 0x41800000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v3, 0x28
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v3, "Sim"
    new-instance v4, Lcom/mojang/minecraftpe/NexusStudio;
    invoke-direct {v4}, Lcom/mojang/minecraftpe/NexusStudio;-><init>()V
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v3, "Não"
    const/4 v4, 0x0
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v1
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v4, 0xff140a24
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v4, 0x41c00000
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v4, 0x4
    const v5, 0xffa855f7
    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V
    const/4 v2, -0x1
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v3
    const v4, 0xffc084fc
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V
    const/4 v2, -0x2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v3
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    if-eqz v0, :dismiss
    invoke-static {}, Lcom/mojang/minecraftpe/NexusStudio;->stopRec()V
    :dismiss
    sget-object v0, Lcom/mojang/minecraftpe/NexusStudio;->dlg:Landroid/app/AlertDialog;
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :end
    return-void
.end method

.method private static shape(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v1, 0x41400000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v1, 0x3
    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    return-object v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    const/4 v0, -0x1
    if-ne p2, v0, :no
    invoke-static {}, Lcom/mojang/minecraftpe/NexusStudio;->stopRec()V
    :no
    return-void
.end method

.method public static stopRec()V
    .locals 3
    sget-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->recording:Z
    if-eqz v0, :end
    :try_a
    sget-object v0, Lcom/mojang/minecraftpe/NexusStudio;->rec:Landroid/media/MediaRecorder;
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    sget-object v0, Lcom/mojang/minecraftpe/NexusStudio;->vd:Landroid/hardware/display/VirtualDisplay;
    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    sget-object v0, Lcom/mojang/minecraftpe/NexusStudio;->proj:Landroid/media/projection/MediaProjection;
    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :err
    const-string v1, "Gravação salva em Movies/NexusStudio"
    goto :msg
    :err
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v1
    :msg
    const/4 v0, 0x0
    sput-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->recording:Z
    sput-object v0, Lcom/mojang/minecraftpe/NexusStudio;->rec:Landroid/media/MediaRecorder;
    sput-object v0, Lcom/mojang/minecraftpe/NexusStudio;->vd:Landroid/hardware/display/VirtualDisplay;
    sput-object v0, Lcom/mojang/minecraftpe/NexusStudio;->proj:Landroid/media/projection/MediaProjection;
    sget-object v0, Lcom/mojang/minecraftpe/NexusStudio;->ctx:Landroid/app/Activity;
    if-eqz v0, :end
    const/4 v2, 0x1
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :end
    return-void
.end method

.method public static onProjection(Landroid/app/Activity;ILandroid/content/Intent;)V
    .locals 13
    sput-object p0, Lcom/mojang/minecraftpe/NexusStudio;->ctx:Landroid/app/Activity;
    const/4 v0, -0x1
    if-ne p1, v0, :denied
    :try_a
    const-string v0, "media_projection"
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/projection/MediaProjectionManager;
    invoke-virtual {v0, p1, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;
    move-result-object v1
    sput-object v1, Lcom/mojang/minecraftpe/NexusStudio;->proj:Landroid/media/projection/MediaProjection;
    new-instance v2, Lcom/mojang/minecraftpe/NexusStudio$Cb;
    invoke-direct {v2}, Lcom/mojang/minecraftpe/NexusStudio$Cb;-><init>()V
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V
    new-instance v4, Landroid/media/MediaRecorder;
    invoke-direct {v4}, Landroid/media/MediaRecorder;-><init>()V
    sput-object v4, Lcom/mojang/minecraftpe/NexusStudio;->rec:Landroid/media/MediaRecorder;
    const/4 v5, 0x0
    sget-boolean v6, Lcom/mojang/minecraftpe/NexusStudio;->micOn:Z
    if-eqz v6, :novoice
    const-string v6, "android.permission.RECORD_AUDIO"
    invoke-virtual {p0, v6}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I
    move-result v6
    if-nez v6, :gotmic
    goto :novoice
    :gotmic
    const/4 v6, 0x1
    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setAudioSource(I)V
    const/4 v5, 0x1
    :novoice
    const/4 v6, 0x2
    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setVideoSource(I)V
    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setOutputFormat(I)V
    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V
    if-eqz v5, :noaud
    const/4 v6, 0x3
    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V
    :noaud
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v6
    iget v7, v6, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v8, v6, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v9, v6, Landroid/util/DisplayMetrics;->densityDpi:I
    and-int/lit8 v7, v7, -0x2
    and-int/lit8 v8, v8, -0x2
    invoke-virtual {v4, v7, v8}, Landroid/media/MediaRecorder;->setVideoSize(II)V
    const v10, 0x5b8d80
    invoke-virtual {v4, v10}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V
    const/16 v10, 0x1e
    invoke-virtual {v4, v10}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v10
    new-instance v11, Ljava/io/File;
    const-string v12, "Movies/NexusStudio"
    invoke-direct {v11, v10, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    move-object v10, v11
    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z
    const-string v11, "nexus_"
    const-string v12, ".mp4"
    invoke-static {v11, v12, v10}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    move-result-object v10
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v11
    sput-object v11, Lcom/mojang/minecraftpe/NexusStudio;->last:Ljava/lang/String;
    invoke-virtual {v4, v11}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V
    invoke-virtual {v4}, Landroid/media/MediaRecorder;->prepare()V
    invoke-virtual {v4}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;
    move-result-object v6
    move-object v0, v1
    const-string v1, "NexusStudio"
    move v2, v7
    move v3, v8
    move v4, v9
    sget v5, Landroid/hardware/display/DisplayManager;->VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR:I
    const/4 v7, 0x0
    const/4 v8, 0x0
    invoke-virtual/range {v0 .. v8}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;
    move-result-object v0
    sput-object v0, Lcom/mojang/minecraftpe/NexusStudio;->vd:Landroid/hardware/display/VirtualDisplay;
    sget-object v4, Lcom/mojang/minecraftpe/NexusStudio;->rec:Landroid/media/MediaRecorder;
    invoke-virtual {v4}, Landroid/media/MediaRecorder;->start()V
    const/4 v0, 0x1
    sput-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->recording:Z
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :bad
    return-void
    :bad
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x1
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    const/4 v0, 0x0
    sput-boolean v0, Lcom/mojang/minecraftpe/NexusStudio;->recording:Z
    return-void
    :denied
    return-void
.end method
