.class public Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$2;
.super Ljava/lang/Object;
.source "NotificationSettingsActivity.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;

# instance fields
.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;

# direct methods
.method constructor <init>(Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;

    invoke-static {v0}, Lcom/techno/technoui/settings/interfaces/NotifTest;->post(Landroid/content/Context;)V

    const/4 v0, 0x1

    return v0
.end method
