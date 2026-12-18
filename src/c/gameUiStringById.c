#include "global.h"
#include "structs/SysState.h"

extern u8 UnkRam_02004CC8;
typedef struct {
    u8 pad[0x1C8];
    u8 *field;
} SysStateStruct;

extern u8 *D_097F0C58[];
extern SysStateStruct SysState_ asm("SysState");
extern u16 REG_BG0CNT_[] asm("REG_BG0CNT");
extern u32 ui_string_offsets_en[];
extern u8 EVENT_DATA[];

u8 *LoadDuelistShortName(u32 idx);

u8 *F_080BB860(void);

u8 *GameUiStringById(u32 idx) {
    if (idx - 1 <= 0x11A9) {
        return (u8 *)(ui_string_offsets_en[idx] + (u32)EVENT_DATA);
    }
    return NULL;
}

u8 *F_080BB890(void);
