.class public Lcom/mojang/minecraftpe/NexusUpdate;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mLink:Ljava/lang/String;

.field private mRemote:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Landroid/app/Activity;)V
    .registers 4

    new-instance v0, Lcom/mojang/minecraftpe/NexusUpdate;

    invoke-direct {v0}, Lcom/mojang/minecraftpe/NexusUpdate;-><init>()V

    iput-object p0, v0, Lcom/mojang/minecraftpe/NexusUpdate;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .registers 12

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_b
    array-length v4, v1

    array-length v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    if-ge v3, v6, :cond_2d

    const/4 v7, 0x0

    if-ge v3, v4, :cond_1c

    aget-object v8, v1, v3

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    :cond_1c
    const/4 v8, 0x0

    if-ge v3, v5, :cond_25

    aget-object v9, v2, v3

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    :cond_25
    if-eq v7, v8, :cond_2a

    sub-int v0, v7, v8

    return v0

    :cond_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_2d
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const/4 v0, -0x1

    if-ne p2, v0, :cond_15

    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mLink:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "android.intent.action.VIEW"

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_15
    return-void
.end method

.method public run()V
    .registers 10

    :try_start_0
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://raw.githubusercontent.com/miguelrs2025/Nexus-api/refs/heads/main/versao.txt"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x1388

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_80

    const/16 v5, 0x7b

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/16 v6, 0x7d

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v5, :cond_80

    if-le v6, v5, :cond_80

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mRemote:Ljava/lang/String;

    const/16 v6, 0x22

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_80

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v8

    if-ltz v8, :cond_80

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mLink:Ljava/lang/String;

    iget-object v7, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mLink:Ljava/lang/String;

    if-eqz v7, :cond_80

    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iget-object v5, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mRemote:Ljava/lang/String;

    invoke-static {v5, v0}, Lcom/mojang/minecraftpe/NexusUpdate;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_80

    new-instance v2, Lcom/mojang/minecraftpe/NexusUpdate$Show;

    invoke-direct {v2, p0}, Lcom/mojang/minecraftpe/NexusUpdate$Show;-><init>(Lcom/mojang/minecraftpe/NexusUpdate;)V

    iget-object v3, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_80} :catch_81

    :cond_80
    return-void

    :catch_81
    return-void
.end method

.method public showDialog()V
    .registers 12
    new-instance v0, Landroid/app/Dialog;
    iget-object v1, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mActivity:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/mojang/minecraftpe/NexusUpdate$Client;->sDialog:Landroid/app/Dialog;
    const/4 v2, 0x1
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v4, 0x18
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const v4, 0xff1a0b2e
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Nova versão disponível: "
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v5, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mRemote:Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, "\n\nBaixe a versão mais recente pelo botão abaixo."
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Landroid/widget/TextView;
    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v6, -0x1
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "Baixar"
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v6, -0x1
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextColor(I)V
    const v6, 0xffb026ff
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackgroundColor(I)V
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V
    iget-object v7, p0, Lcom/mojang/minecraftpe/NexusUpdate;->mLink:Ljava/lang/String;
    const/4 v8, 0x0
    new-instance v6, Lcom/mojang/minecraftpe/NexusUpdate$Btn;
    invoke-direct {v6, v1, v7, v8}, Lcom/mojang/minecraftpe/NexusUpdate$Btn;-><init>(Landroid/app/Activity;Ljava/lang/String;Z)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "Fechar"
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v6, -0x1
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextColor(I)V
    const v6, 0xff2a0f4a
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackgroundColor(I)V
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V
    const/4 v7, 0x0
    const/4 v8, 0x1
    new-instance v6, Lcom/mojang/minecraftpe/NexusUpdate$Btn;
    invoke-direct {v6, v1, v7, v8}, Lcom/mojang/minecraftpe/NexusUpdate$Btn;-><init>(Landroid/app/Activity;Ljava/lang/String;Z)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    return-void
.end method

