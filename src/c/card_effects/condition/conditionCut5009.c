#include "global.h"

// used only by cut card 5009 (Riryoku); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5009(void) {
    s32 monsters;
    monsters = CountMonstersInState(0, 1, 0);
    if ((s32)(monsters + CountMonstersInState(1, 1, 0)) <= 1) {
        return 0;
    } else {
        return 1;
    }
}
