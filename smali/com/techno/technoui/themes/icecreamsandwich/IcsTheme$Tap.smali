.class public Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$Tap;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final t:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$Tap;->t:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$Tap;->t:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->tapPanel()V

    return-void
.end method
