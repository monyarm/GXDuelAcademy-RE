#include "global.h"
#include "structs/SysState.h"

extern u32 ui_string_offsets_en[];
extern u8 EVENT_DATA[];

u8 *LoadDuelistShortName(u32 idx);

u8 *GetDialogueTiles(void);

u8 *GameUiStringById(u32 idx) {
    if (idx - 1 <= 0x11A9) {
        return (u8 *)(ui_string_offsets_en[idx] + (u32)EVENT_DATA);
    }
    return NULL;
}

u8 *GetDialogueMap(void);
