#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/TextState.h"
#include "game/steps.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

extern const StepFunc room_menu_steps[];
void F_080A65D8(void);
void SetExamCharacterExpression(u32);
void UpdateExamCharacter(void);

/* 1 once it has no step left */
s32 DispatchRoomMenuHandler(void) {
    struct Unk1DC *menu = SysState.unk_1DC;

    if (menu != NULL && room_menu_steps[menu->unk_53C] != NULL) {
        if (menu->unk_53C != 0 && menu->unk_53C != 16) F_080A65D8();
        if (room_menu_steps[menu->unk_53C]()) {
            menu->unk_53C++;
            menu->unk_53E = 0;
            menu->unk_544_6 = 0;
        }
        if (menu->unk_545_0) {
            SetExamCharacterExpression(menu->unk_545_0);
            menu->unk_545_0 = 0;
        }
        if (menu->unk_53C != 0 && menu->unk_53C != 16) UpdateExamCharacter();
        return 0;
    }
    return 1;
}
