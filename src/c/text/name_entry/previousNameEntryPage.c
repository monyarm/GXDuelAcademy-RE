#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void UpdateNameEntryLetterPlace(void);
void DrawNameEntryPage(void);

void PreviousNameEntryPage(void) {
    if (NAME_ENTRY_SCREEN->page == 0) NAME_ENTRY_SCREEN->page = 15;
    else NAME_ENTRY_SCREEN->page--;
    UpdateNameEntryLetterPlace();
    DrawNameEntryPage();
    PlaySfx(SOUND_CURSOR);
}
