#ifndef NEXUS_H
#define NEXUS_H

#ifdef __cplusplus
extern "C" {
#endif

const char* nexus_get_name();
const char* nexus_get_version();

void nexus_set_menu_visible(bool visible);
bool nexus_is_menu_visible();

#ifdef __cplusplus
}
#endif

#endif
