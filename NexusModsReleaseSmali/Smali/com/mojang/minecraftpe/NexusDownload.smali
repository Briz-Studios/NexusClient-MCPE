.class public Lcom/mojang/minecraftpe/NexusDownload;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private ov:Lcom/mojang/minecraftpe/NexusOverlay;
.field private dest:Ljava/io/File;

.method public constructor <init>(Lcom/mojang/minecraftpe/NexusOverlay;Ljava/io/File;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/mojang/minecraftpe/NexusDownload;->ov:Lcom/mojang/minecraftpe/NexusOverlay;
    iput-object p2, p0, Lcom/mojang/minecraftpe/NexusDownload;->dest:Ljava/io/File;
    return-void
.end method

.method public run()V
    .locals 6
    :try_a
    new-instance v0, Ljava/net/URL;
    const-string v1, "https://www.dropbox.com/scl/fi/o7j9kjx3czpjmk8ko1mo4/Minecraft-Ambient.mp3?rlkey=dgp13k230x82u2dj4pocd4ujw&st=taavzf5z&dl=1"
    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/FileOutputStream;
    iget-object v3, p0, Lcom/mojang/minecraftpe/NexusDownload;->dest:Ljava/io/File;
    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v4, 0x1000
    new-array v3, v4, [B
    :loop
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I
    move-result v4
    if-lez v4, :done
    const/4 v5, 0x0
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    goto :loop
    :done
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_b
    .catch Ljava/lang/Throwable; {:try_a .. :try_b} :fail
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusDownload;->ov:Lcom/mojang/minecraftpe/NexusOverlay;
    invoke-virtual {v0}, Lcom/mojang/minecraftpe/NexusOverlay;->bgStart()V
    return-void
    :fail
    iget-object v0, p0, Lcom/mojang/minecraftpe/NexusDownload;->dest:Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    return-void
.end method
