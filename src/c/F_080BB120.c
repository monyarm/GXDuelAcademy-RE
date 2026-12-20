#include "global.h"
#include "strings/system_string.h"

extern u32 attr_name_fire;

s32 F_080BB120(u16 a0) {
    s32 v0;
    switch (a0) {
        case 0:
            v0 = &attr_name_fire;
            break;
        case 4:
            v0 = &str_custom;
            break;
        default:
            v0 = 0;
    }
    return v0;
}
