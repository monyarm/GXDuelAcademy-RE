#include "global.h"
#include "strings/system_string.h"

const char *GetTutorialDeckName(u16 index) {
    const char *name;

    switch (index) {
        case 0:
            name = attr_name_fire;
            break;
        case 4:
            name = str_custom;
            break;
        default:
            name = NULL;
    }
    return name;
}
