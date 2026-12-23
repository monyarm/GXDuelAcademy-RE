#include "global.h"
#include "audio_ids.h"
#include "structs/DuelEndScreen.h"
#include "structs/SaveData.h"

void DrawDuelResultsArrows(void);
void PlayMusic(u32 song);
s32 FadeIn(s32 speed);

/* fades the results of a duel in */
s32 FadeInDuelResults(void) {
    if (DuelEndScreen.final) PlayMusic(11);
    DrawDuelResultsArrows();
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
}
