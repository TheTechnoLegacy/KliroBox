package com.techno.technoui.themes.common.assist;

/** What SearchPanelView needs from BaseStatusBar / SearchManager. */
public interface AssistBar {
    void hideSearchPanel();

    /** 0 = exclude the search panel, 1 = collapse everything (CommandQueue.FLAG_EXCLUDE_*) */
    void animateCollapsePanels(int flags);
}
