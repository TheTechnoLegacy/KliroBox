.class public final Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
.super Ljava/lang/Object;
.source "WidgetPicker44.java"

.field final c:Landroid/content/Context;

.field final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field final parent:Landroid/widget/FrameLayout;

.field picker:Landroid/view/View;

.field final widgetHost:Landroid/appwidget/AppWidgetHost;

.method constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHost;)V
  .registers 5
  .prologue
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
  .line 29
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 30
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->parent:Landroid/widget/FrameLayout;
  .line 31
    iput-object p4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->widgetHost:Landroid/appwidget/AppWidgetHost;
  .line 32
    return-void
.end method

.method addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 4
  .prologue
  .line 43
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->parent:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 44
    return-void
.end method

.method addWidget(Landroid/appwidget/AppWidgetProviderInfo;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .registers 6
  .prologue
  .line 188
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->closePicker()V
  .line 189
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;
    if-eqz v0, :L1
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    const-string v1, "This widget needs setup: add it in Settings > Lock Screen > Choose widgets"
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  :L0
  .line 222
    return-void
  :L1
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v1
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->widgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I
    move-result v2
  .line 195
    const/4 v0, 0
  :L2
  .line 197
    iget-object v3, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;
    invoke-virtual { v1, v2, v3 }, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z
  :L3
    move-result v0
  :L4
  .line 201
    if-eqz v0, :L5
  .line 202
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->added(I)V
    goto :L0
  :L5
  .line 205
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    invoke-direct { v0, p0, v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;ILandroid/appwidget/AppWidgetProviderInfo;)V
  .line 221
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->start()V
    goto :L0
  :L6
  .line 198
    move-exception v1
    goto :L4
.end method

.method added(I)V
  .registers 6
  .prologue
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->ids(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 226
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->statusIndex(Landroid/content/Context;)I
    move-result v1
  .line 227
    const/4 v2, 0
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v0, v2, v3 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 228
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->save(Landroid/content/Context;Ljava/util/List;)V
  .line 229
    if-ltz v1, :L0
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    add-int/lit8 v1, v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->setStatusIndex(Landroid/content/Context;I)V
  :L0
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput p1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    instance-of v0, v0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    check-cast v0, Landroid/app/Activity;
    invoke-virtual { v0 }, Landroid/app/Activity;->recreate()V
  :L1
  .line 236
    return-void
.end method

.method closePicker()V
  .registers 2
  .prologue
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->picker:Landroid/view/View;
    if-eqz v0, :L0
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->picker:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->removeView(Landroid/view/View;)V
  .line 183
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->picker:Landroid/view/View;
  :L0
  .line 185
    return-void
.end method

.method dp(I)I
  .registers 4
  .prologue
  .line 35
    int-to-float v0, p1
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method lab(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/PackageManager;)Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 138
    invoke-virtual { p1, p2 }, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    move-result-object v0
  .line 139
    if-nez v0, :L1
    const-string v0, ""
  :L1
  .line 141
    return-object v0
  :L2
  .line 140
    move-exception v0
  .line 141
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;
    if-nez v0, :L3
    const-string v0, ""
    goto :L1
  :L3
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;
    goto :L1
.end method

.method post(Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->parent:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
  .line 52
    return-void
.end method

.method preview(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L8
  .registers 11
  .prologue
    const/4 v7, 1
    const/4 v6, 0
    const/4 v1, 0
  :L0
  .line 147
  .line 149
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 16
    if-lt v0, v2, :L12
    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->previewImage:I
    if-eqz v0, :L12
  .line 150
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;
    invoke-virtual { v0 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v0
    iget v2, p1, Landroid/appwidget/AppWidgetProviderInfo;->previewImage:I
    const/4 v3, 0
    invoke-virtual { p2, v0, v2, v3 }, Landroid/content/pm/PackageManager;->getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 156
    if-nez v0, :L5
  :L3
    iget v2, p1, Landroid/appwidget/AppWidgetProviderInfo;->icon:I
    if-eqz v2, :L5
  .line 157
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;
    invoke-virtual { v0 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v0
    iget v2, p1, Landroid/appwidget/AppWidgetProviderInfo;->icon:I
    const/4 v3, 0
    invoke-virtual { p2, v0, v2, v3 }, Landroid/content/pm/PackageManager;->getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
  :L4
    move-result-object v0
  :L5
  .line 162
    if-nez v0, :L9
  :L6
  .line 177
    return-object v1
  :L7
  .line 152
    move-exception v0
    move-object v0, v1
  .line 153
    goto :L2
  :L8
  .line 159
    move-exception v0
    move-object v0, v1
  .line 160
    goto :L5
  :L9
  .line 165
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
  .line 166
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 167
    const/16 v3, 140
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v3
  .line 168
    const/16 v4, 80
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v4
  .line 169
    if-lez v1, :L11
    if-lez v2, :L11
    if-gt v1, v3, :L10
    if-le v2, v4, :L11
  :L10
  .line 170
    int-to-float v3, v3
    int-to-float v5, v1
    div-float/2addr v3, v5
    int-to-float v4, v4
    int-to-float v5, v2
    div-float/2addr v4, v5
    invoke-static { v3, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v3
  .line 171
    int-to-float v1, v1
    mul-float/2addr v1, v3
    float-to-int v1, v1
    invoke-static { v7, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    int-to-float v2, v2
    mul-float/2addr v2, v3
    float-to-int v2, v2
    invoke-static { v7, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v1, v2, v3 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v2
  .line 172
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v2 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 173
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    invoke-virtual { v0, v6, v6, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 174
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 175
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-direct { v1, v0, v2 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    goto :L6
  :L11
    move-object v1, v0
  .line 177
    goto :L6
  :L12
    move-object v0, v1
    goto :L2
.end method

.method removeView(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->parent:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
  .line 48
    return-void
.end method

.method rid(Ljava/lang/String;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p1, p2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method showPicker()V
  .registers 13
  .prologue
    const/4 v7, 2
    const/4 v11, 0
    const/high16 v10, 0x3f800000
    const/4 v9, -1
    const/4 v8, 1
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->picker:Landroid/view/View;
    if-eqz v0, :L1
  :L0
  .line 134
    return-void
  :L1
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v0
  .line 60
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 61
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;
    move-result-object v0
  .line 62
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 63
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
  .line 64
    iget v4, v0, Landroid/appwidget/AppWidgetProviderInfo;->widgetCategory:I
    and-int/lit8 v4, v4, 2
    if-eqz v4, :L2
  .line 65
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 68
    invoke-static { }, Ljava/text/Collator;->getInstance()Ljava/text/Collator;
    move-result-object v0
  .line 69
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;
    invoke-direct { v3, p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;Ljava/text/Collator;Landroid/content/pm/PackageManager;)V
    invoke-static { v2, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 75
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v0, v3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 76
    invoke-virtual { v0, v8 }, Landroid/widget/FrameLayout;->setClickable(Z)V
  .line 77
    new-instance v3, Landroid/widget/LinearLayout;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v3, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 78
    invoke-virtual { v3, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 79
    const/4 v4, 6
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v4
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v5
    const/4 v6, 6
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v6
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v7
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 80
    new-instance v4, Landroid/widget/GridView;
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v4, v5 }, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V
  .line 81
    invoke-virtual { v4, v8 }, Landroid/widget/GridView;->setNumColumns(I)V
  .line 82
    new-instance v5, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v5, v11 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v4, v5 }, Landroid/widget/GridView;->setSelector(Landroid/graphics/drawable/Drawable;)V
  .line 83
    new-instance v5, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;
    invoke-direct { v5, p0, v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;Ljava/util/List;Landroid/content/pm/PackageManager;)V
    invoke-virtual { v4, v5 }, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V
  .line 117
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$3;
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;Ljava/util/List;)V
    invoke-virtual { v4, v1 }, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .line 122
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v9, v11, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 123
    iput v8, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 124
    invoke-virtual { v3, v4, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 126
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
  .line 127
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v4, 800
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v4
    invoke-static { v1, v4 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-direct { v2, v1, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 128
    iput v8, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 129
    invoke-virtual { v0, v3, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 130
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->picker:Landroid/view/View;
  .line 131
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v9, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 132
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 133
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v10 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto/16 :L0
.end method
