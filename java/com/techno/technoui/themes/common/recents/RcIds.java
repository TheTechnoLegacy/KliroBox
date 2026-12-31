package com.techno.technoui.themes.common.recents;

import java.util.HashMap;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Resolves real task ids (needed to find the snapshot files) for the MRU/usage based recents list. */
public final class RcIds {
    static void assign(List<RcItem> items) {
        try {
            HashMap<String, Integer> map = new HashMap<String, Integer>();
            String[] cmds = {"dumpsys activity recents", "dumpsys activity activities", "dumpsys activity"};
            String last = "";
            for (String cmd : cmds) {
                String out = RcStore.su(cmd);
                if (out == null) {
                    continue;
                }
                last = out;
                for (String[] t : RcStore.parseTasks(out)) {
                    if (!map.containsKey(t[1])) {
                        map.put(t[1], Integer.parseInt(t[0]));
                    }
                }
                // fallback formats: "taskId=123 ... cmp=pkg/Act" and "#123 ... A=...:pkg"
                Matcher m = Pattern.compile("(?:taskId=|Task\\{[0-9a-f]+ #)(\\d+)[^\\n]*?(?:cmp=|realActivity=|A=\\d+:|affinity=)([A-Za-z][\\w.]*)")
                        .matcher(out);
                while (m.find()) {
                    String pkg = m.group(2);
                    int slash = pkg.indexOf('/');
                    if (slash > 0) {
                        pkg = pkg.substring(0, slash);
                    }
                    if (!map.containsKey(pkg)) {
                        map.put(pkg, Integer.parseInt(m.group(1)));
                    }
                }
                Matcher m2 = Pattern.compile("taskId=(\\d+)").matcher(out);
                if (!map.isEmpty()) {
                    break;
                }
            }
            for (RcItem it : items) {
                Integer id = map.get(it.pkg);
                it.taskId = id == null ? -1 : id.intValue();
            }
            if (map.isEmpty()) {
                RcStore.lastDump = last.substring(0, Math.min(last.length(), 300)).replace('\n', '|');
            }
        } catch (Throwable t) {
            // keep ids as they are
        }
    }
}
