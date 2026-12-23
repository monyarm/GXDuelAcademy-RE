#include "global.h"
#include "game/textbox.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
extern struct
{
    u8 unk_0_0:1;
    u8 unk_0_1:1;
} UnkRam_0203B520;
u16 F_08087E6C(void);
u16 F_08087780(void) {
    u32 result;

    if (UnkRam_0203B520.unk_0_1) {
        F_080B5AA0();
        return 0;
    }
    if (CardListScreen.text_box_shown && RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadDuelUiGraphics080ad728();
        F_08086550();
    }
    F_08087454();
    result = F_08087E6C();
    if (result) {
        CardListScreen.unk_1818_0 = 0;
        REG_DISPCNT &= ~0x100;
    }
    F_080B3884();
    F_080B002C();
    F_080863F4();
    if (CardListParams.unk_0_0) {
        CardListParams.unk_0_0 = 0;
        F_080861A8();
    }
    return result;
}
