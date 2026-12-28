import {Extension} from 'resource:///org/gnome/shell/extensions/extension.js';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';

export default class AppMenuBackgroundExtension extends Extension {
    enable() {
        Main.layoutManager.overviewGroup.add_style_class_name('app-menu-custom-background');
    }

    disable() {
        Main.layoutManager.overviewGroup.remove_style_class_name('app-menu-custom-background');
    }
}
