#include "global.h"
#include "audio_ids.h"
#include "structs/DuelEndScreen.h"
#include "structs/SaveData.h"

void DrawDuelResultsArrows(void);
void PlayMusic(enum Music song);
s32 FadeIn(s32 speed);

s32 FadeInDuelResults(void) {
    if (DuelEndScreen.final) PlayMusic(MUSIC_SONG_11);
    DrawDuelResultsArrows();
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
}
