.class public Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$1;
.super Ljava/lang/Object;
.source "NotificationSettingsActivity.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;


# direct methods
.method constructor <init>(Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;)V
    .locals 0

    .prologue
    .line 22
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .prologue
    .line 24
    const-string v0, "replace"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 25
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;

    invoke-static {v0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->access$000(Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;)V

    .line 27
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
