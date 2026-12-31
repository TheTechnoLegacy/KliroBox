.class public Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;
.super Ljava/lang/Object;
.source "IcsTheme.java"

# interfaces
.implements Lcom/techno/technoui/themes/common/UiTheme;


# static fields
.field private static final PREF_USE_PANEL:Ljava/lang/String; = "use_notification_panel"


# instance fields
.field private fsNavHidden:Z

.field private fsStatusHidden:Z

.field private fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

.field private final fullscreenListener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

.field private imeShown:Z

.field private final keyInterceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

.field private lastNotifs:[Landroid/service/notification/StatusBarNotification;

.field private nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

.field private panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

.field private prefs:Landroid/content/SharedPreferences;

.field private final prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private service:Landroid/accessibilityservice/AccessibilityService;

.field private status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

.field private strip:Landroid/view/View;

.field private final tickerTexts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private final touchToPanel:Landroid/view/View$OnTouchListener;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreenListener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

    .line 78
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$2;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->touchToPanel:Landroid/view/View$OnTouchListener;

    .line 85
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 119
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    .line 122
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->keyInterceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;Z)Z
    .locals 0

    .prologue
    .line 22
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsStatusHidden:Z

    return p1
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;Z)Z
    .locals 0

    .prologue
    .line 22
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsNavHidden:Z

    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->applyBarVisibility()V

    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->applyPanelPreference()V

    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->rebuild()V

    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;Z)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->applyNotificationsMode(Z)V

    return-void
.end method

.method private applyBarVisibility()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    if-nez v0, :cond_1

    .line 72
    :cond_0
    :goto_0
    return-void

    .line 63
    :cond_1
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->strip:Landroid/view/View;

    if-eqz v3, :strip_done

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsStatusHidden:Z

    if-eqz v0, :strip_show

    const/16 v0, 0x8

    goto :strip_set

    :strip_show
    const/4 v0, 0x0

    :strip_set
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    :strip_done
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v0, :cond_2

    .line 64
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsStatusHidden:Z

    if-eqz v0, :cond_3

    # tablet: this window is the right half of the bottom system bar, so it only leaves in real full screen
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :not_tab

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsNavHidden:Z

    if-eqz v0, :cond_3

    :not_tab

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarHiddenInFullscreen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    .line 65
    :goto_1
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-direct {p0, v3, v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->setWindowHidden(Landroid/view/View;Z)V

    .line 66
    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    .line 68
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    if-eqz v0, :cond_0

    .line 69
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsNavHidden:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarHiddenInFullscreen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 70
    :goto_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->setWindowHidden(Landroid/view/View;Z)V

    goto :goto_0

    :cond_3
    move v0, v2

    .line 64
    goto :goto_1

    :cond_4
    move v1, v2

    .line 69
    goto :goto_2
.end method

.method private applyNotificationsMode(Z)V
    .locals 4

    .prologue
    .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    if-nez v0, :cond_0

    .line 242
    :goto_0
    return-void

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 235
    const-string v0, "off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v0, :cond_1

    .line 237
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v2, :cond_2

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v3, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V

    .line 238
    if-eqz p1, :cond_1

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->haltTicker()V

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "replace"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsHeadsUp;->apply(Landroid/content/Context;Z)V

    goto :goto_0

    .line 237
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->lastNotifs:[Landroid/service/notification/StatusBarNotification;

    goto :goto_1
.end method

.method private applyPanelPreference()V
    .locals 2

    .prologue
    .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-nez v0, :cond_1

    .line 116
    :cond_0
    :goto_0
    return-void

    .line 110
    :cond_1
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->usePanel()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->touchToPanel:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_0

    .line 113
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    goto :goto_0
.end method

.method private effectiveTicker(Landroid/service/notification/StatusBarNotification;Z)Ljava/lang/CharSequence;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 249
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    .line 250
    iget-object v2, v1, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v2, :cond_1

    iget-object v0, v1, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 258
    :cond_0
    :goto_0
    return-object v0

    .line 251
    :cond_1
    if-eqz p2, :cond_0

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->isHeadsUpCandidate(Landroid/service/notification/StatusBarNotification;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 253
    iget-object v1, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 254
    if-eqz v1, :cond_0

    .line 255
    const-string v0, "android.title"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 256
    const-string v2, "android.text"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 257
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 258
    :cond_2
    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0
.end method

.method private isHeadsUpCandidate(Landroid/service/notification/StatusBarNotification;)Z
    .locals 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 262
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v3

    .line 263
    iget v0, v3, Landroid/app/Notification;->flags:I

    and-int/lit16 v0, v0, 0x202

    if-eqz v0, :cond_0

    .line 278
    :goto_0
    return v2

    .line 266
    :cond_0
    sget-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    .line 267
    if-eqz v0, :cond_2

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    if-lt v4, v5, :cond_2

    .line 269
    :try_start_0
    invoke-virtual {v0}, Lcom/techno/technoui/UiNotificationListener;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v0

    .line 270
    new-instance v4, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v4}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    .line 271
    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v4}, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 272
    const-class v0, Landroid/service/notification/NotificationListenerService$Ranking;

    const-string v5, "getImportance"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    .line 273
    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 272
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 274
    const/4 v3, 0x4

    if-lt v0, v3, :cond_1

    move v0, v1

    :goto_1
    move v2, v0

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    .line 276
    :catch_0
    move-exception v0

    .line 278
    :cond_2
    iget v0, v3, Landroid/app/Notification;->priority:I

    if-lt v0, v1, :cond_3

    :goto_2
    move v2, v1

    goto :goto_0

    :cond_3
    move v1, v2

    goto :goto_2
.end method

.method private static keyOf(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private notificationsOff()Z
    .locals 2

    .prologue
    .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    if-eqz v0, :cond_0

    const-string v0, "off"

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private rebuild()V
    .locals 1

    .prologue
    .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    if-nez v0, :cond_0

    .line 169
    :goto_0
    return-void

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 167
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->detach()V

    .line 168
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->attach(Landroid/accessibilityservice/AccessibilityService;)V

    goto :goto_0
.end method

.method private setWindowHidden(Landroid/view/View;Z)V
    .locals 2

    .prologue
    .line 47
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 48
    if-eqz v0, :cond_0

    .line 49
    if-eqz p2, :cond_1

    const/4 v1, 0x0

    :goto_0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 50
    if-eqz p2, :cond_2

    .line 51
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 55
    :goto_1
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    :cond_0
    :goto_2
    if-eqz p2, :cond_3

    const/16 v0, 0x8

    :goto_3
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 59
    return-void

    .line 49
    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    .line 53
    :cond_2
    :try_start_1
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 57
    :catch_0
    move-exception v0

    goto :goto_2

    .line 58
    :cond_3
    const/4 v0, 0x0

    goto :goto_3
.end method

.method private stripAdd(Landroid/content/Context;)V
    .locals 9

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->stripRemove()V

    :try_start_0
    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v6, "status_bar_height"

    const-string v8, "dimen"

    const-string v1, "android"

    invoke-virtual {v7, v6, v8, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_0

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41c00000    # 24.0f

    mul-float/2addr v6, v8

    float-to-int v2, v6

    :goto_0
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v7, -0x1000000

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    iput-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->strip:Landroid/view/View;

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/16 v3, 0x7f0

    const/16 v4, 0x338

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v1, 0x30

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const-string v1, "IcsTopStrip"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v6, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private stripRemove()V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->strip:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->strip:Landroid/view/View;

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private usePanel()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 104
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "use_notification_panel"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 134
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 135
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    .line 136
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefs:Landroid/content/SharedPreferences;

    .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 140
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-direct {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->attach()V

    .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->lastNotifs:[Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->lastNotifs:[Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V

    .line 144
    :cond_0
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 145
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->keyInterceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v0}, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->watch(Landroid/view/View;Landroid/view/WindowManager;)V

    .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->imeShown:Z

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->setImeVisible(Z)V

    .line 150
    :cond_1
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 151
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-direct {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$Tap;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$Tap;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setTapListener(Ljava/lang/Runnable;)V

    .line 152
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->applyPanelPreference()V

    .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v0}, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->watch(Landroid/view/View;Landroid/view/WindowManager;)V

    .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->lastNotifs:[Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->notificationsOff()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->lastNotifs:[Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V

    .line 156
    :cond_2
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->stripAdd(Landroid/content/Context;)V

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->applyNotificationsMode(Z)V

    .line 158
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsStatusHidden:Z

    .line 159
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fsNavHidden:Z

    .line 160
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreenListener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->attach()V

    .line 162
    return-void
.end method

.method public detach()V
    .locals 3

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->stripRemove()V

    const/4 v2, 0x0

    .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    if-eqz v0, :cond_1

    .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->detach()V

    .line 176
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    .line 178
    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->detach()V

    .line 179
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 180
    :cond_3
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 181
    :cond_4
    :goto_1
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    .line 182
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    .line 183
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    .line 184
    return-void

    .line 180
    :catch_0
    move-exception v0

    goto :goto_1

    .line 179
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method public onConfigurationChanged()V
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    if-nez v0, :cond_0

    .line 191
    :goto_0
    return-void

    .line 189
    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->detach()V

    .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->attach(Landroid/accessibilityservice/AccessibilityService;)V

    goto :goto_0
.end method

.method public onImeVisibilityChanged(Z)V
    .locals 1

    .prologue
    .line 295
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->imeShown:Z

    .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->nav:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->setImeVisible(Z)V

    .line 297
    :cond_0
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 6

    .prologue
    .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 211
    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->keyOf(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v2

    .line 212
    const-string v0, "replace"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->effectiveTicker(Landroid/service/notification/StatusBarNotification;Z)Ljava/lang/CharSequence;

    move-result-object v3

    .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 215
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    const-string v2, "off"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 225
    :cond_0
    :goto_0
    return-void

    .line 219
    :cond_1
    if-nez v4, :cond_2

    .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-virtual {v0, p1, v3}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 221
    :cond_2
    invoke-static {v3, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->haltTicker()V

    .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-virtual {v0, p1, v3}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 2

    .prologue
    .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->keyOf(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->removeTickerEntry(Landroid/service/notification/StatusBarNotification;)V

    .line 286
    :cond_0
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
    .locals 5

    .prologue
    .line 195
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->lastNotifs:[Landroid/service/notification/StatusBarNotification;

    .line 196
    if-eqz p1, :cond_1

    .line 198
    array-length v1, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    aget-object v2, p1, v0

    .line 199
    invoke-static {v2}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->keyOf(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v3

    .line 200
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tickerTexts:Ljava/util/HashMap;

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    iget-object v2, v2, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 203
    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->status:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->notificationsOff()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v1, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V

    .line 204
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V

    .line 205
    :cond_3
    return-void

    :cond_4
    move-object v0, p1

    .line 203
    goto :goto_1
.end method

.method public onWindowsChanged()V
    .locals 1

    .prologue
    .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluate()V

    .line 291
    :cond_0
    return-void
.end method

.method public tapPanel()V
    .locals 2

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->usePanel()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expand()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    :cond_2
    return-void
.end method
