#include "global.h"
#include "audio_ids.h"
#include "game/objanime.h"
#include "structs/EndingScreen.h"

void DrawWingedKuribohCircle(u32 angle);

/* eight objects fly out of it in a circle, then the screen turns dark */
s32 CircleEndingKuriboh(void) {
    switch (EndingScreen.substep) {
        case 0:
            ObjAnimeUpdate(&EndingScreen.objects[0]);
            if (EndingScreen.objects[0].wait > 63) {
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_ALL | BLDCNT_BACKDROP;
                REG_BLDY = 0;
                EndingScreen.substep++;
                PlaySfx(SOUND_WINGED_KURIBOH);
            }
            return 0;
        case 1:
            ObjAnimeUpdate(&EndingScreen.objects[0]);
            EndingScreen.count++;
            DrawWingedKuribohCircle(EndingScreen.count >> 1);
            if (EndingScreen.count > 47) REG_BLDY = EndingScreen.count - 48;
            if (EndingScreen.count > 63) EndingScreen.substep++;
            return 0;
    }
    return 1;
}
