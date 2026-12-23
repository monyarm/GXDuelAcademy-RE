#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
extern struct
{
    u16 page:4;
    u16 unk_0_4:8;
    u16 unk_0_12:4;
    u8 unk_2[146];
} UnkRam_0202B4D0;
void F_080E3ED8(void *map);
void BgResetOffsets(void);
void F_08083970(void);
void F_08084758(void);
void F_08082824(void);

/* opens one of the three pages */
void F_08084328(u16 page) {
    FastClearMemory(&UnkRam_0202B4D0, sizeof(UnkRam_0202B4D0));
    FastClearMemory(&VRAM, 0x2000);
    F_080E3ED8(&ScreenWork);
    SysState.unk_1E4 = 0;
    BgResetOffsets();
    UnkRam_0202B4D0.page = page;
    switch (page) {
        case 0:
            F_08083970();
            break;
        case 1:
            F_08084758();
            break;
        case 2:
            F_08082824();
            break;
    }
    UnkRam_0202B4D0.unk_0_4 = 0;
}
