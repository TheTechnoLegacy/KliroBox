.class public Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final c:I

.field final p:Lcom/techno/technoui/settings/interfaces/ColorIndPreference;


# direct methods
.method constructor <init>(Lcom/techno/technoui/settings/interfaces/ColorIndPreference;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;->p:Lcom/techno/technoui/settings/interfaces/ColorIndPreference;

    iput p2, p0, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;->c:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;->p:Lcom/techno/technoui/settings/interfaces/ColorIndPreference;

    iget v1, p0, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;->c:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->pick(I)V

    return-void
.end method
