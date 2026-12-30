#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void DrawDialogueWindow(void) {
    struct Dialogue *dialogue = SysState.dialogue;

    if (dialogue)
        DrawDialogueBoxRect(DIALOGUE_RECT(LOW_BYTE(dialogue->position), HIGH_BYTE(dialogue->position),
                                          LOW_BYTE(dialogue->size), HIGH_BYTE(dialogue->size)),
                            DIALOGUE_BOX_CLEAR, 0);
}
