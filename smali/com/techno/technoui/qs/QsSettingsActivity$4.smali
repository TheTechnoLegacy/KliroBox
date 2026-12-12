.class Lcom/techno/technoui/qs/QsSettingsActivity$4;
.super Ljava/lang/Object;
.source "QsSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/qs/QsSettingsActivity;->add()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

.field final synthetic val$rest:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/techno/technoui/qs/QsSettingsActivity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 227
    iput-object p1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$4;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iput-object p2, p0, Lcom/techno/technoui/qs/QsSettingsActivity$4;->val$rest:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 229
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$4;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget-object v1, v0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$4;->val$rest:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$4;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    invoke-virtual {v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->save()V

    .line 231
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$4;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    invoke-virtual {v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->rebuild()V

    .line 232
    return-void
.end method
