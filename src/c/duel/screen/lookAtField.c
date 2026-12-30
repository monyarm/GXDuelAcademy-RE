#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

void MoveFieldCursor(void);
void UpdateDuelDisplay(void);

/* the player moves the cursor over the field; 1 once they press A or B */
s32 LookAtField(void) {
    s32 done = 0;

    if (DuelFieldState.activity == FIELD_ACTIVITY_NONE) {
        MoveFieldCursor();
        done = (SysState.keys_pressed & (KEY_A | KEY_B)) != 0;
    }
    UpdateDuelDisplay();
    return done;
}
