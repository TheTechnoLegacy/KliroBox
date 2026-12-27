package com.techno.technoui.themes.lollipop.lockscreen;

/** Callback side of android-5.1.1_r1 PanelBar (the part PanelView talks to). */
public abstract class PanelBar51 {
    public static final boolean DEBUG = false;

    public abstract void onExpandingFinished();
    public abstract void onTrackingStarted(PanelView51 panel);
    public abstract void onTrackingStopped(PanelView51 panel, boolean expand);
    public abstract void onClosingFinished();
    public abstract void startOpeningPanel(PanelView51 panel);
    public abstract void panelExpansionChanged(PanelView51 panel, float frac, boolean expanded);
}
