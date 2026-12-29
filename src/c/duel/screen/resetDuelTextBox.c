#include "global.h"
#include "structs/DuelFieldState.h"

void SetUpDuelTextBox(u32);

void ResetDuelTextBox(void) {
    SetUpDuelTextBox(2);
    DuelFieldState.box_priority = 1;
    DuelFieldState.speaker &= SPEAKER_DUELIST | SPEAKER_PICTURE;
    DuelFieldState.text_ended = 0;
    DuelFieldState.text_page_done = 0;
    DuelFieldState.text_break = 0;
    DuelFieldState.text_width = 0;
    DuelFieldState.text_color = 15;
    DuelFieldState.scratch = 0;
    DuelFieldState.scratch_2 = 0;
}
