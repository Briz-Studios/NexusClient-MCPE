.class public Lcom/mojang/minecraftpe/NexusUpdate$Btn;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private act:Landroid/app/Activity;
.field private url:Ljava/lang/String;
.field private close:Z

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Z)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/mojang/minecraftpe/NexusUpdate$Btn;->act:Landroid/app/Activity;
    iput-object p2, p0, Lcom/mojang/minecraftpe/NexusUpdate$Btn;->url:Ljava/lang/String;
    iput-boolean p3, p0, Lcom/mojang/minecraftpe/NexusUpdate$Btn;->close:Z
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    iget-boolean v0, p0, Lcom/mojang/minecraftpe/NexusUpdate$Btn;->close:Z
    if-nez v0, :dismiss
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusUpdate$Btn;->url:Ljava/lang/String;
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    const-string v2, "android.intent.action.VIEW"
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusUpdate$Btn;->act:Landroid/app/Activity;
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :dismiss
    sget-object v0, Lcom/mojang/minecraftpe/NexusUpdate$Client;->sDialog:Landroid/app/Dialog;
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :end
    return-void
.end method
