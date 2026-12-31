package com.techno.technoui.themes.common.assist;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;

public final class AssistIntent {
    private AssistIntent() {
    }

    /** SearchManager.getAssistIntent(): the ACTION_ASSIST activity, null when no assistant is installed */
    public static Intent get(Context c) {
        Intent i = new Intent(Intent.ACTION_ASSIST);
        ResolveInfo ri = c.getPackageManager().resolveActivity(i, 0);
        if (ri == null || ri.activityInfo == null) {
            return null;
        }
        i.setComponent(new ComponentName(ri.activityInfo.packageName, ri.activityInfo.name));
        return i;
    }
}
