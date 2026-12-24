#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void LoadFieldLayout(void);
void F_08099A84(void);

/* changes the layout of the duel field; returns 1 when it is shown */
s32 ChangeFieldLayout(u16 layout) {
    switch (DuelFieldState.step) {
        case 0:
            REG_DISPCNT &= ~(DISPCNT_BG1 | DISPCNT_BG2);
            DuelFieldState.flags |= FIELD_CHANGING_LAYOUT;
            DuelFieldState.step++;
            break;
        case 1:
            DuelFieldState.step++;
            break;
        case 2:
            SysState.vblank_callback = NULL;
            REG_BG1VOFS = 0;
            REG_BG2VOFS = 0;
            if (layout > 2) layout = 0;
            DuelFieldState.layout = layout;
            ((struct SaveCard *)&SaveData)->unk_1_6 = layout;
            LoadFieldLayout();
            F_08099A84();
            DuelFieldState.step++;
            break;
        case 3:
            REG_DISPCNT |= DISPCNT_BG1 | DISPCNT_BG2;
            DuelFieldState.flags &= ~FIELD_CHANGING_LAYOUT;
            DuelFieldState.flags &= ~FIELD_ATTACKER_MARK_LOADED;
            DuelFieldState.step = 0;
            return 1;
    }
    return 0;
}
