.class public Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
.super Landroid/app/Activity;
.source "LockWidgetsActivity.java"

.field final static REQ_BIND:I = 1

.field final static REQ_CONFIG:I = 2

.field host:Landroid/appwidget/AppWidgetHost;

.field list:Landroid/widget/LinearLayout;

.field mgr:Landroid/appwidget/AppWidgetManager;

.field pendingId:I

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 21
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
  .line 27
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    return-void
.end method

.method addItem(Landroid/appwidget/AppWidgetProviderInfo;)V
  .registers 6
  .prologue
    const/16 v3, 18
    const/4 v2, 0
  .line 112
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 113
    iget-object v1, p1, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 114
    const/high16 v1, 0x41900000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 115
    invoke-virtual { v0, v2, v3, v2, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 116
    new-instance v1, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;-><init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;Landroid/appwidget/AppWidgetProviderInfo;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 122
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 123
    return-void
.end method

.method afterBind()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 7
  .prologue
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->mgr:Landroid/appwidget/AppWidgetManager;
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v0, v1 }, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;
    move-result-object v0
  .line 183
    if-eqz v0, :L3
    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;
    if-eqz v0, :L3
  :L0
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    const/4 v3, 0
    const/4 v4, 2
    const/4 v5, 0
    move-object v1, p0
    invoke-virtual/range { v0 .. v5 }, Landroid/appwidget/AppWidgetHost;->startAppWidgetConfigureActivityForResult(Landroid/app/Activity;IIILandroid/os/Bundle;)V
  :L1
  .line 192
    return-void
  :L2
  .line 187
    move-exception v0
  :L3
  .line 191
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->done(Z)V
    goto :L1
.end method

.method askBind(Landroid/content/ComponentName;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  .prologue
  .line 170
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.appwidget.action.APPWIDGET_BIND"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 171
    const-string v1, "appWidgetId"
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 172
    const-string v1, "appWidgetProvider"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
  .line 174
    const/4 v1, 1
  :L0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->startActivityForResult(Landroid/content/Intent;I)V
  :L1
  .line 179
    return-void
  :L2
  .line 175
    move-exception v0
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v0, v1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  .line 177
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    goto :L1
.end method

.method done(Z)V
  .registers 4
  .prologue
  .line 195
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    if-ltz v0, :L0
  .line 196
    if-eqz p1, :L1
  .line 197
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->ids(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 198
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 199
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->save(Landroid/content/Context;Ljava/util/List;)V
  :L0
  .line 204
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
  .line 205
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->fill()V
  .line 206
    return-void
  :L1
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v0, v1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
    goto :L0
.end method

.method fill()V
  .registers 10
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    const-string v1, "ON THE LOCK SCREEN (swipe right from the clock)"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->header(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 57
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->ids(Landroid/content/Context;)Ljava/util/List;
    move-result-object v2
  .line 58
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 59
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 60
    const-string v1, "No widgets yet."
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 61
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 63
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 64
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->mgr:Landroid/appwidget/AppWidgetManager;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    invoke-virtual { v1, v4 }, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;
    move-result-object v1
  .line 65
    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct { v4, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 66
    const/16 v5, 16
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 67
    new-instance v5, Landroid/widget/TextView;
    invoke-direct { v5, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 68
    if-eqz v1, :L3
    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;
  :L2
    invoke-virtual { v5, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 69
    const/high16 v1, 0x41900000
    invoke-virtual { v5, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 70
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, 0
    const/4 v7, -2
    const/high16 v8, 0x3f800000
    invoke-direct { v1, v6, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v4, v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 71
    new-instance v1, Landroid/widget/Button;
    invoke-direct { v1, p0 }, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
  .line 72
    const-string v5, "Remove"
    invoke-virtual { v1, v5 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 73
    new-instance v5, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;
    invoke-direct { v5, p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;-><init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;Ljava/lang/Integer;)V
    invoke-virtual { v1, v5 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 83
    invoke-virtual { v4, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L1
  :L3
  .line 68
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Widget "
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v6, " (missing)"
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L2
  :L4
  .line 86
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 5
    if-lt v0, v1, :L6
  :L5
  .line 109
    return-void
  :L6
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->mgr:Landroid/appwidget/AppWidgetManager;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;
    move-result-object v0
  .line 90
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 91
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 92
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L7
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L9
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
  .line 93
    iget v4, v0, Landroid/appwidget/AppWidgetProviderInfo;->widgetCategory:I
    and-int/lit8 v4, v4, 2
    if-eqz v4, :L8
  .line 94
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L7
  :L8
  .line 96
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L7
  :L9
  .line 99
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L11
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    const-string v3, "ADD WIDGET"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->header(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 101
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L10
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
  .line 102
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->addItem(Landroid/appwidget/AppWidgetProviderInfo;)V
    goto :L10
  :L11
  .line 105
    iget-object v3, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L14
    const-string v0, "ADD WIDGET"
  :L12
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->header(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 106
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L13
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
  .line 107
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->addItem(Landroid/appwidget/AppWidgetProviderInfo;)V
    goto :L13
  :L14
  .line 105
    const-string v0, "OTHER WIDGETS (not made for the lock screen)"
    goto :L12
.end method

.method header(Ljava/lang/String;)Landroid/widget/TextView;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 46
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 47
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 48
    const/high16 v1, 0x41600000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 49
    const v1, -13388315
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 50
    const/16 v1, 24
    const/16 v2, 8
    invoke-virtual { v0, v3, v1, v3, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 51
    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v1, 0
    const/4 v3, -1
  .line 210
    if-ne p1, v0, :L2
  .line 211
    if-ne p2, v3, :L1
  .line 212
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->afterBind()V
  :L0
  .line 219
    return-void
  :L1
  .line 214
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->done(Z)V
    goto :L0
  :L2
  .line 216
    const/4 v2, 2
    if-ne p1, v2, :L0
  .line 217
    if-ne p2, v3, :L4
  :L3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->done(Z)V
    goto :L0
  :L4
    move v0, v1
    goto :L3
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 5
  .prologue
  .line 31
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 32
    const-string v0, "Lock screen widgets"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->setTitle(Ljava/lang/CharSequence;)V
  .line 33
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->host(Landroid/content/Context;)Landroid/appwidget/AppWidgetHost;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
  .line 34
    invoke-static { p0 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->mgr:Landroid/appwidget/AppWidgetManager;
  .line 35
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 36
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
  .line 37
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 38
    const/high16 v1, 0x41800000
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 39
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v1, v1, v1, v1 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 40
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 41
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->setContentView(Landroid/view/View;)V
  .line 42
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->fill()V
  .line 43
    return-void
.end method

.method start(Landroid/content/ComponentName;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L9
  .catch Ljava/lang/Throwable; { :L6 .. :L7 } :L8
  .registers 5
  .prologue
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
  .line 127
    const/4 v0, 0
  :L0
  .line 129
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->mgr:Landroid/appwidget/AppWidgetManager;
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v1, v2, p1 }, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z
  :L1
    move-result v0
  :L2
  .line 133
    if-nez v0, :L4
  .line 134
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
  .line 136
    new-instance v1, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;
    invoke-direct { v1, p0, v0, p1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;-><init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;ILandroid/content/ComponentName;)V
  .line 151
    invoke-virtual { v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->start()V
  :L3
  .line 167
    return-void
  :L4
  .line 154
    if-eqz v0, :L5
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->afterBind()V
    goto :L3
  :L5
  .line 157
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.appwidget.action.APPWIDGET_BIND"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 158
    const-string v1, "appWidgetId"
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 159
    const-string v1, "appWidgetProvider"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
  .line 161
    const/4 v1, 1
  :L6
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->startActivityForResult(Landroid/content/Intent;I)V
  :L7
    goto :L3
  :L8
  .line 162
    move-exception v0
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    invoke-virtual { v0, v1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  .line 164
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->pendingId:I
    goto :L3
  :L9
  .line 130
    move-exception v1
    goto :L2
.end method
