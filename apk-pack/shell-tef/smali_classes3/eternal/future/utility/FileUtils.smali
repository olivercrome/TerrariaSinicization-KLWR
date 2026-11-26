.class public Leternal/future/utility/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 9
    .param p0, "source"    # Ljava/io/File;
    .param p1, "target"    # Ljava/io/File;

    .line 112
    :try_start_0
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 113
    .local v7, "inputStream":Ljava/io/FileInputStream;
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 114
    .local v8, "outputStream":Ljava/io/FileOutputStream;
    invoke-virtual {v7}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .local v1, "inChannel":Ljava/nio/channels/FileChannel;
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v6

    .line 117
    .local v6, "outChannel":Ljava/nio/channels/FileChannel;
    const-wide/16 v2, 0x0

    :try_start_1
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v4

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 119
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V

    .line 120
    :cond_0
    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->close()V

    .line 121
    :cond_1
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 122
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 124
    const/4 v2, 0x1

    .line 127
    .end local v1    # "inChannel":Ljava/nio/channels/FileChannel;
    .end local v6    # "outChannel":Ljava/nio/channels/FileChannel;
    .end local v7    # "inputStream":Ljava/io/FileInputStream;
    .end local v8    # "outputStream":Ljava/io/FileOutputStream;
    :goto_0
    return v2

    .line 119
    .restart local v1    # "inChannel":Ljava/nio/channels/FileChannel;
    .restart local v6    # "outChannel":Ljava/nio/channels/FileChannel;
    .restart local v7    # "inputStream":Ljava/io/FileInputStream;
    .restart local v8    # "outputStream":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V

    .line 120
    :cond_2
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->close()V

    .line 121
    :cond_3
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 122
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 123
    throw v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 125
    .end local v1    # "inChannel":Ljava/nio/channels/FileChannel;
    .end local v6    # "outChannel":Ljava/nio/channels/FileChannel;
    .end local v7    # "inputStream":Ljava/io/FileInputStream;
    .end local v8    # "outputStream":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v0

    .line 126
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 127
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public static copyFileWithTimestamp(Ljava/io/File;Ljava/io/File;)V
    .locals 10
    .param p0, "sourcePath"    # Ljava/io/File;
    .param p1, "destPath"    # Ljava/io/File;

    .line 10
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 11
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    .line 12
    .local v6, "sourceLastWriteTime":J
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    .line 13
    .local v2, "destLastWriteTime":J
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 14
    .local v4, "sourceFileSize":J
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 16
    .local v0, "destFileSize":J
    cmp-long v8, v6, v2

    if-nez v8, :cond_0

    cmp-long v8, v4, v0

    if-eqz v8, :cond_1

    .line 17
    :cond_0
    invoke-static {p0, p1}, Leternal/future/utility/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 18
    invoke-virtual {p1, v6, v7}, Ljava/io/File;->setLastModified(J)Z

    .line 24
    .end local v0    # "destFileSize":J
    .end local v2    # "destLastWriteTime":J
    .end local v4    # "sourceFileSize":J
    .end local v6    # "sourceLastWriteTime":J
    :cond_1
    :goto_0
    return-void

    .line 21
    :cond_2
    invoke-static {p0, p1}, Leternal/future/utility/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 22
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {p1, v8, v9}, Ljava/io/File;->setLastModified(J)Z

    goto :goto_0
.end method

.method public static copyFilesFromTo(Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .param p0, "sourceDir"    # Ljava/io/File;
    .param p1, "destDir"    # Ljava/io/File;

    .line 27
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 47
    :cond_0
    return-void

    .line 31
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 32
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 35
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 36
    .local v1, "entries":[Ljava/io/File;
    if-eqz v1, :cond_0

    .line 37
    array-length v4, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v4, :cond_0

    aget-object v2, v1, v3

    .line 38
    .local v2, "entry":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    .local v0, "destPath":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 41
    invoke-static {v2, v0}, Leternal/future/utility/FileUtils;->copyFilesFromTo(Ljava/io/File;Ljava/io/File;)V

    .line 37
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 43
    :cond_3
    invoke-static {v2, v0}, Leternal/future/utility/FileUtils;->copyFileWithTimestamp(Ljava/io/File;Ljava/io/File;)V

    goto :goto_1
.end method

.method public static deleteDirectory(Ljava/io/File;)V
    .locals 5
    .param p0, "dir"    # Ljava/io/File;

    .line 74
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 75
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 76
    .local v0, "entries":[Ljava/io/File;
    if-eqz v0, :cond_0

    .line 77
    array-length v3, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v1, v0, v2

    .line 78
    .local v1, "entry":Ljava/io/File;
    invoke-static {v1}, Leternal/future/utility/FileUtils;->deleteDirectory(Ljava/io/File;)V

    .line 77
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 82
    .end local v0    # "entries":[Ljava/io/File;
    .end local v1    # "entry":Ljava/io/File;
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_1

    .line 83
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to delete file or directory: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 85
    :cond_1
    return-void
.end method

.method public static moveContent(Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .param p0, "sourceDir"    # Ljava/io/File;
    .param p1, "targetDir"    # Ljava/io/File;

    .line 52
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    .line 53
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Source must be a directory."

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 56
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 57
    invoke-static {p1}, Leternal/future/utility/FileUtils;->deleteDirectory(Ljava/io/File;)V

    .line 60
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_2

    .line 61
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Failed to create target directory."

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 64
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 65
    .local v0, "contents":[Ljava/io/File;
    if-eqz v0, :cond_3

    .line 66
    array-length v4, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v4, :cond_3

    aget-object v1, v0, v3

    .line 67
    .local v1, "source":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    .local v2, "target":Ljava/io/File;
    invoke-static {v1, v2}, Leternal/future/utility/FileUtils;->moveFileOrDir(Ljava/io/File;Ljava/io/File;)V

    .line 66
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 71
    .end local v1    # "source":Ljava/io/File;
    .end local v2    # "target":Ljava/io/File;
    :cond_3
    return-void
.end method

.method private static moveFileOrDir(Ljava/io/File;Ljava/io/File;)V
    .locals 7
    .param p0, "source"    # Ljava/io/File;
    .param p1, "target"    # Ljava/io/File;

    .line 88
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 89
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_1

    .line 90
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to create directory: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 108
    :cond_0
    :goto_0
    return-void

    .line 93
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 94
    .local v0, "contents":[Ljava/io/File;
    if-eqz v0, :cond_2

    .line 95
    array-length v4, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v4, :cond_2

    aget-object v1, v0, v3

    .line 96
    .local v1, "file":Ljava/io/File;
    new-instance v5, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v5}, Leternal/future/utility/FileUtils;->moveFileOrDir(Ljava/io/File;Ljava/io/File;)V

    .line 95
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 99
    .end local v1    # "file":Ljava/io/File;
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_0

    .line 100
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to delete directory: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 103
    .end local v0    # "contents":[Ljava/io/File;
    :cond_3
    invoke-static {p0, p1}, Leternal/future/utility/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result v2

    .line 104
    .local v2, "success":Z
    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_0

    .line 105
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to delete file: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method
