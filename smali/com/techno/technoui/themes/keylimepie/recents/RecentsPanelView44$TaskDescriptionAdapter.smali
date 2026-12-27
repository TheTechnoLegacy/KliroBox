.class public final Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
.super Landroid/widget/BaseAdapter;
.source "RecentsPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "TaskDescriptionAdapter"
.end annotation

.field private mInflater:Landroid/view/LayoutInflater;

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;

.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 124
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-direct { p0 }, Landroid/widget/BaseAdapter;-><init>()V
  .line 125
    invoke-static { p2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->mInflater:Landroid/view/LayoutInflater;
  .line 126
    return-void
.end method

.method public createView(Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->mInflater:Landroid/view/LayoutInflater;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$100(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)I
    move-result v1
    invoke-virtual { v0, v1, p1, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
  .line 142
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;-><init>()V
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "app_thumbnail"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
  .line 145
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "app_thumbnail_image"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getDefaultThumbnail()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-static { v0, v2, v3, v4, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$300(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "app_icon"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
  .line 150
    iget-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getDefaultIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "app_label"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "recents_callout_line"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "app_description"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->descriptionView:Landroid/widget/TextView;
  .line 155
    invoke-virtual { v1, v2 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 156
    return-object v1
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Ljava/util/ArrayList;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public getItem(I)Ljava/lang/Object;
  .registers 3
  .prologue
  .line 133
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    return-object v0
.end method

.method public getItemId(I)J
  .registers 4
  .prologue
  .line 137
    int-to-long v0, p1
    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 13
  .prologue
    const/4 v8, 0
    const/high16 v5, 0x3f800000
    const/4 v7, 1
    const/4 v6, 0
  .line 160
    if-nez p2, :L0
  .line 161
    invoke-virtual { p0, p3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->createView(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p2
  :L0
  .line 163
    invoke-virtual { p2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 166
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    sub-int/2addr v1, p1
    add-int/lit8 v2, v1, -1
  .line 168
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 170
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getLabel()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 171
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getLabel()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 172
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->isLoaded()Z
    move-result v3
    iput-boolean v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->loadedThumbnailAndIcon:Z
  .line 173
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->isLoaded()Z
    move-result v3
    if-eqz v3, :L1
  .line 174
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getThumbnail()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-static { v3, v0, v4, v7, v8 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$300(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .line 175
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-static { v3, v0, v4, v7, v8 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$400(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  :L1
  .line 177
    if-nez v2, :L5
  .line 178
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$500(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Z
    move-result v2
    if-eqz v2, :L5
  .line 179
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$600(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    move-result-object v2
  .line 180
    if-eqz v2, :L2
  .line 181
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 182
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setTranslationX(F)V
  .line 183
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setTranslationY(F)V
  .line 184
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v3, v5 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 185
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v3, v6 }, Landroid/widget/TextView;->setTranslationX(F)V
  .line 186
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v3, v6 }, Landroid/widget/TextView;->setTranslationY(F)V
  .line 187
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    if-eqz v3, :L2
  .line 188
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v3, v5 }, Landroid/view/View;->setAlpha(F)V
  .line 189
    iget-object v3, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v3, v6 }, Landroid/view/View;->setTranslationX(F)V
  .line 190
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v2, v6 }, Landroid/view/View;->setTranslationY(F)V
  :L2
  .line 193
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$602(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 194
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
  .line 195
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "dimen"
    const-string v5, "rk44_status_bar_recents_app_icon_translate_distance"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 194
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    neg-int v2, v2
  .line 196
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v3
  .line 197
    iget v3, v3, Landroid/content/res/Configuration;->orientation:I
    if-ne v3, v7, :L6
  .line 198
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getLayoutDirection()I
    move-result v3
    if-ne v3, v7, :L3
  .line 199
    neg-int v2, v2
  :L3
  .line 201
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 202
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    int-to-float v4, v2
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setTranslationX(F)V
  .line 203
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v3, v6 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 204
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    int-to-float v4, v2
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setTranslationX(F)V
  .line 205
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v3, v6 }, Landroid/view/View;->setAlpha(F)V
  .line 206
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    int-to-float v2, v2
    invoke-virtual { v3, v2 }, Landroid/view/View;->setTranslationX(F)V
  :L4
  .line 211
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$700(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Z
    move-result v2
    if-nez v2, :L5
  .line 212
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$800(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)V
  :L5
  .line 217
    iget-object v2, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v2, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 218
    iget-object v2, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-direct { v3, v4, p2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/view/View;)V
    invoke-virtual { v2, v3 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 219
    iput-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 220
    return-object p2
  :L6
  .line 208
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 209
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    int-to-float v2, v2
    invoke-virtual { v3, v2 }, Landroid/widget/ImageView;->setTranslationY(F)V
    goto :L4
.end method

.method public recycleView(Landroid/view/View;)V
  .registers 10
  .prologue
    const/4 v7, 4
    const/4 v6, 0
    const/high16 v5, 0x3f800000
    const/4 v4, 0
    const/4 v3, 0
  .line 224
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 225
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getDefaultThumbnail()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static { v1, v0, v2, v6, v6 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$300(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .line 226
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getDefaultIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 227
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v1, v7 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 228
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 229
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 230
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 231
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 232
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 233
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 234
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v1, v7 }, Landroid/view/View;->setVisibility(I)V
  .line 235
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v1, v5 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 236
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v1, v3 }, Landroid/widget/ImageView;->setTranslationX(F)V
  .line 237
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v1, v3 }, Landroid/widget/ImageView;->setTranslationY(F)V
  .line 238
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 239
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTranslationX(F)V
  .line 240
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTranslationY(F)V
  .line 241
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    if-eqz v1, :L0
  .line 242
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v1, v5 }, Landroid/view/View;->setAlpha(F)V
  .line 243
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v1, v3 }, Landroid/view/View;->setTranslationX(F)V
  .line 244
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v1, v3 }, Landroid/view/View;->setTranslationY(F)V
  .line 245
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  :L0
  .line 247
    iput-object v4, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 248
    iput-boolean v6, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->loadedThumbnailAndIcon:Z
  .line 249
    return-void
.end method
