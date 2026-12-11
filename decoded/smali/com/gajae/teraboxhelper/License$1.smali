.class Lcom/gajae/teraboxhelper/License$1;
.super Ljava/lang/Object;
.source "License.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/License;->checkOnline(Landroid/content/Context;Lcom/gajae/teraboxhelper/License$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$cb:Lcom/gajae/teraboxhelper/License$Result;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$main:Landroid/os/Handler;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;Lcom/gajae/teraboxhelper/License$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$1;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lcom/gajae/teraboxhelper/License$1;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lcom/gajae/teraboxhelper/License$1;->val$main:Landroid/os/Handler;

    iput-object p4, p0, Lcom/gajae/teraboxhelper/License$1;->val$cb:Lcom/gajae/teraboxhelper/License$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "HTTP "

    const-string v1, "https://terabox-license.terabox-jiu.workers.dev/check?key="

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 100
    :try_start_0
    new-instance v4, Ljava/net/URL;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gajae/teraboxhelper/License$1;->val$key:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v4, 0x1f40

    .line 102
    :try_start_1
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 103
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 104
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 105
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x190

    if-lt v4, v5, :cond_0

    .line 106
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    :goto_0
    const-string v6, ""

    if-nez v5, :cond_1

    move-object v5, v6

    goto :goto_1

    :cond_1
    :try_start_2
    invoke-static {v5}, Lcom/gajae/teraboxhelper/License;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    const/16 v7, 0xc8

    if-ne v4, v7, :cond_2

    .line 109
    const-string v0, " "

    invoke-virtual {v5, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "\"registered\":true"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    goto :goto_2

    .line 111
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    if-eqz v1, :cond_4

    .line 117
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v3, v1

    goto :goto_5

    :catch_0
    move-exception v0

    move-object v3, v1

    goto :goto_3

    :catchall_1
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    .line 114
    :goto_3
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_3

    .line 117
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    move-object v3, v0

    :cond_4
    :goto_4
    if-eqz v2, :cond_5

    .line 121
    iget-object v0, p0, Lcom/gajae/teraboxhelper/License$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/License;->access$100(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "licensed_key"

    iget-object v4, p0, Lcom/gajae/teraboxhelper/License$1;->val$key:Ljava/lang/String;

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    :cond_5
    iget-object v0, p0, Lcom/gajae/teraboxhelper/License$1;->val$main:Landroid/os/Handler;

    new-instance v1, Lcom/gajae/teraboxhelper/License$1$1;

    iget-object v4, p0, Lcom/gajae/teraboxhelper/License$1;->val$cb:Lcom/gajae/teraboxhelper/License$Result;

    invoke-direct {v1, p0, v4, v2, v3}, Lcom/gajae/teraboxhelper/License$1$1;-><init>(Lcom/gajae/teraboxhelper/License$1;Lcom/gajae/teraboxhelper/License$Result;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :goto_5
    if-eqz v3, :cond_6

    .line 117
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 119
    :cond_6
    throw v0
.end method
