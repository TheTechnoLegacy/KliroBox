.class public final Lcom/techno/technoui/themes/common/quicksettings/QsUser;
.super Ljava/lang/Object;
.source "QsUser.java"

.field final static TILES:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/ref/WeakReference",
      "<",
      "Landroid/view/View;",
      ">;>;"
    }
  .end annotation
.end field

.field static volatile cachedName:Ljava/lang/String;

.field static volatile cachedPhoto:Landroid/graphics/Bitmap;

.field static volatile loading:Z

.field static prefL:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field static registered:Z

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 25
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static apply(Landroid/content/Context;Landroid/view/View;)V
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 5
  .prologue
  .line 30
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :L0
    move-object v0, p1
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 2
    if-ge v0, v1, :L1
  :L0
  .line 42
    return-void
  :L1
  .line 33
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :L2
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
  :L2
    move-object v0, p1
  .line 34
    check-cast v0, Landroid/view/ViewGroup;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 35
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V
  .line 36
    sget-object v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    monitor-enter v1
  :L3
  .line 37
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    new-instance v2, Ljava/lang/ref/WeakReference;
    invoke-direct { v2, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 38
    monitor-exit v1
  :L4
  .line 39
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->register(Landroid/content/Context;)V
  .line 40
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->show(Landroid/content/Context;Landroid/view/View;)V
  .line 41
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->reload(Landroid/content/Context;)V
    goto :L0
  :L5
  .line 38
    move-exception v0
  :L6
    monitor-exit v1
  :L7
    throw v0
.end method

.method static canReadContacts(Landroid/content/Context;)Z
  .registers 2
  .prologue
  .line 145
    const-string v0, "android.permission.READ_CONTACTS"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static myUserId()I
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v1, 0
  :L0
  .line 138
    const-class v0, Landroid/os/UserHandle;
    const-string v2, "myUserId"
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v2, 0
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
  :L1
    move-result v0
  :L2
  .line 140
    return v0
  :L3
  .line 139
    move-exception v0
    move v0, v1
  .line 140
    goto :L2
.end method

.method static name(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L14
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L11
  .catchall { :L4 .. :L5 } :L10
  .catch Ljava/lang/Throwable; { :L6 .. :L13 } :L11
  .registers 8
  .prologue
    const/4 v6, 0
  :L0
  .line 149
  .line 151
    const-string v0, "user"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
  .line 152
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const-string v2, "getUserName"
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/Object;
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  :L1
    move-object v6, v0
  :L2
  .line 157
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->canReadContacts(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L12
  .line 158
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/ContactsContract$Profile;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    const-string v4, "display_name"
    aput-object v4, v2, v3
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual/range { v0 .. v5 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
  :L3
    move-result-object v1
  .line 160
    if-eqz v1, :L9
  :L4
  .line 162
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v0
    if-eqz v0, :L8
    const/4 v0, 0
    invoke-interface { v1, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L8
    const/4 v0, 0
    invoke-interface { v1, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :L8
  .line 163
    const/4 v0, 0
    invoke-interface { v1, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
  :L5
    move-result-object v0
  :L6
  .line 166
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L7
  .line 174
    return-object v0
  :L8
  .line 166
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L9
    move-object v0, v6
  .line 174
    goto :L7
  :L10
  .line 166
    move-exception v0
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 167
    throw v0
  :L11
  .line 172
    move-exception v0
    goto :L9
  :L12
  .line 170
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "pm grant "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " android.permission.READ_CONTACTS"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
  :L13
    goto :L9
  :L14
  .line 153
    move-exception v0
    goto :L2
.end method

.method static photo(Landroid/content/Context;)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .catch Ljava/lang/Throwable; { :L4 .. :L6 } :L7
  .catch Ljava/lang/Throwable; { :L8 .. :L10 } :L13
  .catch Ljava/lang/Throwable; { :L11 .. :L12 } :L7
  .registers 8
  .prologue
  .line 178
    invoke-static { }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->myUserId()I
    move-result v1
  :L0
  .line 180
    const-string v0, "user"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
  .line 181
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-string v3, "getUserIcon"
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Class;
    const/4 v5, 0
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v6, v4, v5
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Bitmap;
  :L1
  .line 182
    if-eqz v0, :L4
  :L2
  .line 219
    return-object v0
  :L3
  .line 185
    move-exception v0
  :L4
  .line 189
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    const/4 v2, 3
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    const-string v4, "su"
    aput-object v4, v2, v3
    const/4 v3, 1
    const-string v4, "-c"
    aput-object v4, v2, v3
    const/4 v3, 2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "cat /data/system/users/"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "/photo.png"
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    aput-object v1, v2, v3
    invoke-virtual { v0, v2 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v0
  .line 190
    invoke-virtual { v0 }, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
  .line 191
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v2 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 192
    const/16 v3, 8192
    new-array v3, v3, [B
  :L5
  .line 194
    invoke-virtual { v1, v3 }, Ljava/io/InputStream;->read([B)I
    move-result v4
    if-lez v4, :L11
  .line 195
    const/4 v5, 0
    invoke-virtual { v2, v3, v5, v4 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
  :L6
    goto :L5
  :L7
  .line 204
    move-exception v0
  :L8
  .line 207
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->canReadContacts(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L14
  .line 208
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/ContactsContract$Profile;->CONTENT_URI:Landroid/net/Uri;
    const-string v2, "photo"
  .line 209
    invoke-static { v1, v2 }, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;
    move-result-object v1
    const/4 v2, 1
  .line 208
    invoke-static { v0, v1, v2 }, Landroid/provider/ContactsContract$Contacts;->openContactPhotoInputStream(Landroid/content/ContentResolver;Landroid/net/Uri;Z)Ljava/io/InputStream;
    move-result-object v0
  .line 210
    if-nez v0, :L9
  .line 211
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/ContactsContract$Profile;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Landroid/provider/ContactsContract$Contacts;->openContactPhotoInputStream(Landroid/content/ContentResolver;Landroid/net/Uri;Z)Ljava/io/InputStream;
    move-result-object v0
  :L9
  .line 213
    if-eqz v0, :L14
  .line 214
    invoke-static { v0 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
  :L10
    move-result-object v0
    goto :L2
  :L11
  .line 197
    invoke-virtual { v0 }, Ljava/lang/Process;->waitFor()I
  .line 198
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v0
    if-lez v0, :L8
  .line 199
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v2
    invoke-static { v0, v1, v2 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
  :L12
    move-result-object v0
  .line 200
    if-eqz v0, :L8
    goto/16 :L2
  :L13
  .line 217
    move-exception v0
  :L14
  .line 219
    const/4 v0, 0
    goto/16 :L2
.end method

.method static refreshAll(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 106
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser$5;-><init>(Landroid/content/Context;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 120
    return-void
.end method

.method static register(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L8
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L7
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L6
  .registers 7
  .prologue
    const/4 v1, 1
  .line 45
    sget-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->registered:Z
    if-eqz v0, :L1
  :L0
  .line 79
    return-void
  :L1
  .line 48
    sput-boolean v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->registered:Z
  :L2
  .line 50
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/ContactsContract$Profile;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    new-instance v3, Lcom/techno/technoui/themes/common/quicksettings/QsUser$1;
    new-instance v4, Landroid/os/Handler;
  .line 51
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v5
    invoke-direct { v4, v5 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { v3, v4, p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser$1;-><init>(Landroid/os/Handler;Landroid/content/Context;)V
  .line 50
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  :L3
  .line 60
    new-instance v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser$2;-><init>(Landroid/content/Context;)V
    new-instance v1, Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.USER_INFO_CHANGED"
    invoke-direct { v1, v2 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0, v1 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L4
  .line 69
    new-instance v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser$3;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->prefL:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
  .line 76
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->prefL:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  :L5
    goto :L0
  :L6
  .line 77
    move-exception v0
    goto :L0
  :L7
  .line 66
    move-exception v0
    goto :L4
  :L8
  .line 57
    move-exception v0
    goto :L3
.end method

.method static reload(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 82
    sget-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->loading:Z
    if-eqz v0, :L1
  :L0
  .line 103
    return-void
  :L1
  .line 85
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->loading:Z
  .line 86
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;-><init>(Landroid/content/Context;)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 102
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method static show(Landroid/content/Context;Landroid/view/View;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 123
    move-object v0, p1
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 124
    check-cast p1, Landroid/view/ViewGroup;
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 125
    sget-object v2, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedName:Ljava/lang/String;
    if-eqz v2, :L0
    sget-object v2, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedName:Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v2
    if-lez v2, :L0
  .line 126
    sget-object v2, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedName:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 128
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "qs_default_avatar"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
  .line 129
    if-nez v1, :L2
    sget-object v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedPhoto:Landroid/graphics/Bitmap;
    if-eqz v1, :L2
  .line 130
    sget-object v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedPhoto:Landroid/graphics/Bitmap;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  :L1
  .line 134
    return-void
  :L2
  .line 131
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;
    move-result-object v1
    instance-of v1, v1, Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L1
  .line 132
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L1
.end method
