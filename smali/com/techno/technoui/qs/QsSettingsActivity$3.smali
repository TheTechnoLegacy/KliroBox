.class Lcom/techno/technoui/qs/QsSettingsActivity$3;
.super Ljava/lang/Object;
.source "QsSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/qs/QsSettingsActivity;->menu(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

.field final synthetic val$pos:I


# direct methods
.method constructor <init>(Lcom/techno/technoui/qs/QsSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 198
    iput-object p1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iput p2, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->val$pos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 200
    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    .line 201
    iget-object v1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget-object v1, v1, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    .line 202
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget-object v0, v0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    iget v1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->val$pos:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 211
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    invoke-virtual {v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->save()V

    .line 212
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    invoke-virtual {v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->rebuild()V

    .line 213
    return-void

    .line 205
    :cond_1
    iget v1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->val$pos:I

    if-nez p2, :cond_2

    const/4 v0, -0x1

    :cond_2
    add-int/2addr v1, v0

    .line 206
    if-ltz v1, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget-object v0, v0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget-object v0, v0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    iget v2, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->val$pos:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 208
    iget-object v2, p0, Lcom/techno/technoui/qs/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget-object v2, v2, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v2, v1, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_0
.end method
