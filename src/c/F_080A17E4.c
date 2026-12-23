#include "global.h"

s32 DialogUpdateAndCheckBusy(void);

typedef struct
{
    u8 pad[0x1A4];
    union
    {
        u8 raw;
        struct
        {
            u8 b0:1;
            u8 b1:1;
            u8 b2:1;
            u8 b3:1;
            u8 b4:1;
            u8 b5:1;
            u8 b6:1;
            u8 b7:1;
        } bits;
    } f;
} UnkRam030030D0T;

extern UnkRam030030D0T RoomDialog;

void F_080A17E4(void) {
    if ((RoomDialog.f.raw & 2) && DialogUpdateAndCheckBusy()) {
        RoomDialog.f.bits.b1 = 0;
    }
}
