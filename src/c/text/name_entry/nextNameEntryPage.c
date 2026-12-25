#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void UpdateNameEntryLetterPlace(void);
void DrawNameEntryPage(void);

void NextNameEntryPage(void) {
    if (NAME_ENTRY_SCREEN->page <= 14u) NAME_ENTRY_SCREEN->page++;
    else NAME_ENTRY_SCREEN->page = 0;
    UpdateNameEntryLetterPlace();
    DrawNameEntryPage();
    PlaySfx(SOUND_CURSOR);
}
