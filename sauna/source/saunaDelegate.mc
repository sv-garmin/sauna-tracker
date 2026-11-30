import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

// Button & touch handling (Fenix / Epix layout):
//   START (top-right)    -> start; while active, pause and open the finish menu
//   BACK  (bottom-right) -> switch phase while recording; resume from pause; exit when idle
//   MENU  (long-press)   -> open the finish menu while recording, or Settings when idle
//
// Touch on the main dashboard is ignored by default (so water drops or skin
// brushes cannot pause a session) and can be enabled via Settings -> Touch on
// touch-screen watches.
class saunaDelegate extends WatchUi.BehaviorDelegate {
    private var _activity as SaunaActivity;

    public function initialize(activity as SaunaActivity) {
        BehaviorDelegate.initialize();
        _activity = activity;
    }

    // Return false so KEY_ENTER / taps fall through to onKey() / onTap().
    public function onSelect() as Boolean {
        return false;
    }

    // Return false so KEY_ESC / right-swipes fall through to onKey() / onSwipe().
    public function onBack() as Boolean {
        return false;
    }

    public function onKey(keyEvent as WatchUi.KeyEvent) as Boolean {
        var key = keyEvent.getKey();
        if (key == WatchUi.KEY_ENTER) {
            return handleSelect();
        }
        if (key == WatchUi.KEY_ESC) {
            return handleBack();
        }
        return false;
    }

    public function onTap(clickEvent as WatchUi.ClickEvent) as Boolean {
        if (_activity.isTouchEnabled()) {
            return handleSelect();
        }
        return true;
    }

    public function onSwipe(swipeEvent as WatchUi.SwipeEvent) as Boolean {
        if (_activity.isTouchEnabled() && swipeEvent.getDirection() == WatchUi.SWIPE_RIGHT) {
            return handleBack();
        }
        return true;
    }

    public function onHold(clickEvent as WatchUi.ClickEvent) as Boolean {
        return true;
    }

    public function onMenu() as Boolean {
        if (_activity.isActive()) {
            openFinishMenu();
        } else {
            openSettingsMenu();
        }
        return true;
    }

    private function handleSelect() as Boolean {
        if (_activity.isActive()) {
            openFinishMenu(); // pauses, then offers Resume / Save / Discard
        } else {
            _activity.startOrResume();
            WatchUi.requestUpdate();
        }
        return true;
    }

    // BACK: contextual — switch phase while running, resume from pause, exit when idle.
    private function handleBack() as Boolean {
        var state = _activity.getState();
        if (state == STATE_RUNNING) {
            _activity.switchPhase();
            WatchUi.requestUpdate();
            return true;
        }
        if (state == STATE_PAUSED) {
            _activity.startOrResume();
            WatchUi.requestUpdate();
            return true;
        }
        return false; // STOPPED -> let the system exit the app
    }

    private function openFinishMenu() as Void {
        if (_activity.getState() == STATE_RUNNING) {
            _activity.pause();
        }
        var menu = new WatchUi.Menu2({ :title => "Sauna" });
        menu.addItem(new WatchUi.MenuItem("Resume", null, :resume, null));
        menu.addItem(new WatchUi.MenuItem("Save", "to Garmin Connect", :save, null));
        menu.addItem(new WatchUi.MenuItem("Discard", null, :discard, null));
        WatchUi.pushView(menu, new StopMenuDelegate(_activity), WatchUi.SLIDE_UP);
    }

    private function openSettingsMenu() as Void {
        var title = WatchUi.loadResource(Rez.Strings.SettingsTitle) as String;
        var vibrate = WatchUi.loadResource(Rez.Strings.VibrateItem) as String;
        var onLabel = WatchUi.loadResource(Rez.Strings.StateOn) as String;
        var offLabel = WatchUi.loadResource(Rez.Strings.StateOff) as String;
        var about = WatchUi.loadResource(Rez.Strings.AboutItem) as String;
        var menu = new WatchUi.Menu2({ :title => title });
        menu.addItem(new WatchUi.ToggleMenuItem(
            vibrate,
            { :enabled => onLabel, :disabled => offLabel },
            :vibrate,
            _activity.isVibrateEnabled(),
            null
        ));
        if (System.getDeviceSettings().isTouchScreen) {
            var touch = WatchUi.loadResource(Rez.Strings.TouchItem) as String;
            menu.addItem(new WatchUi.ToggleMenuItem(
                touch,
                { :enabled => onLabel, :disabled => offLabel },
                :touch,
                _activity.isTouchEnabled(),
                null
            ));
        }
        menu.addItem(new WatchUi.MenuItem(about, null, :about, null));
        WatchUi.pushView(menu, new SettingsMenuDelegate(_activity), WatchUi.SLIDE_UP);
    }
}
