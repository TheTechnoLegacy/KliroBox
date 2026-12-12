.class Lcom/techno/technoui/ColorIndPreference$Sw;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final c:I

.field final p:Lcom/techno/technoui/ColorIndPreference;


# direct methods
.method constructor <init>(Lcom/techno/technoui/ColorIndPreference;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/ColorIndPreference$Sw;->p:Lcom/techno/technoui/ColorIndPreference;

    iput p2, p0, Lcom/techno/technoui/ColorIndPreference$Sw;->c:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/ColorIndPreference$Sw;->p:Lcom/techno/technoui/ColorIndPreference;

    iget v1, p0, Lcom/techno/technoui/ColorIndPreference$Sw;->c:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/ColorIndPreference;->pick(I)V

    return-void
.end method
