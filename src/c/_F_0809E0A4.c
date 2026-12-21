#include "global.h"
#include "structs/RoomState.h"
void F_0809C8F8(void);
void F_0809CCD4(void);
void F_080A17E4(void);
void F_0809BFB8(void);
void F_080A7E04(void);
void F_0809E0A4(void) {
    if ((RoomState.unk_154 & 0x10) == 0) {
        F_0809C8F8();
        F_0809CCD4();
    }
    F_080A17E4();
    F_0809BFB8();
    F_080A7E04();
}
