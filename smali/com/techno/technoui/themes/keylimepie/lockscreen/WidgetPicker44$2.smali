.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;
.super Landroid/widget/BaseAdapter;
.source "WidgetPicker44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->showPicker()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;

.field final synthetic val$kg:Ljava/util/List;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;Ljava/util/List;Landroid/content/pm/PackageManager;)V
  .registers 4
  .prologue
  .line 83
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$kg:Ljava/util/List;
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$pm:Landroid/content/pm/PackageManager;
    invoke-direct { p0 }, Landroid/widget/BaseAdapter;-><init>()V
    return-void
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$kg:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
  .registers 3
  .prologue
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$kg:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public getItemId(I)J
  .registers 4
  .prologue
  .line 91
    int-to-long v0, p1
    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 15
  .prologue
    const/4 v10, 0
    const/16 v7, 16
    const/4 v9, 2
    const/4 v8, -1
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$kg:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
  .line 95
    new-instance v1, Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 96
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v3, v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v2, v3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 97
    invoke-virtual { v2, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 98
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    const-string v4, "kgv_appwidget_item_bg"
    const-string v5, "drawable"
    invoke-virtual { v3, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
  .line 99
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v3, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v4, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v5, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v6
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 100
    new-instance v3, Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v4, v4, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v3, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 101
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 102
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v4, v0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->preview(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 103
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    const/16 v6, 140
    invoke-virtual { v5, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    const/16 v7, 80
    invoke-virtual { v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v6
    invoke-direct { v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 104
    new-instance v3, Landroid/widget/TextView;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v4, v4, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-direct { v3, v4 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 105
    const/high16 v4, 0x41900000
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 106
    invoke-virtual { v3, v8 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 107
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    const/16 v5, 24
    invoke-virtual { v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    const/16 v6, 8
    invoke-virtual { v5, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v5
    invoke-virtual { v3, v4, v10, v10, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 108
    const/16 v4, 83
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setGravity(I)V
  .line 109
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v4, v0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->lab(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/PackageManager;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 110
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 111
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -2
    invoke-direct { v0, v8, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 112
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v3, v9 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v4, v9 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v5, v9 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v6, v9 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->dp(I)I
    move-result v6
    invoke-virtual { v0, v3, v4, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
  .line 113
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 114
    return-object v1
.end method
