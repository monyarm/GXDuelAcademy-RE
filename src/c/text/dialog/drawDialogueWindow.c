#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void DrawDialogueBoxRect(u32 position, u32, u32);

void DrawDialogueWindow(void) {
    struct Dialogue *dialogue = SysState.dialogue;

    if (dialogue)
        DrawDialogueBoxRect(DIALOGUE_RECT(LOW_BYTE(dialogue->position), HIGH_BYTE(dialogue->position),
                                          LOW_BYTE(dialogue->size), HIGH_BYTE(dialogue->size)),
                            0, 0);
}
