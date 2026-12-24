#include "nexus.h"
#include <atomic>

static std::atomic<bool> menuVisible(false);

extern "C" {

const char* nexus_get_name() {
    return "Nexus Library";
}

const char* nexus_get_version() {
    return "1.0";
}

void nexus_set_menu_visible(bool visible) {
    menuVisible.store(visible);
}

bool nexus_is_menu_visible() {
    return menuVisible.load();
}

}
