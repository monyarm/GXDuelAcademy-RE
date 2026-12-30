#include "global.h"
#include "game/gfx.h"
#include "structs/PackOpening.h"

extern const s16 sine_table[];
void DrawOpenedPackCard(u16 x, u16 y, u16 glow);
void DrawPackCard(u16 x, u16 y, u16 glow, u16 scale);

/* from one card to the next */
#define CARD_WIDTH 43

/* the cards lie on a wave */
#define WAVE_Y(angle) ((112 * 256 - sine_table[angle] * 48 >> 8) - 56)

/* the opened cards move one place to the right in `duration` frames; the oldest, at the end of the row, turns over (it
   gets narrow, then its back gets wide) and shrinks away */
void DrawFloatingPackCards(u16 count, u16 time, u16 duration) {
    s32 shift = 0;
    s32 i;
    s32 x, y;
    u16 scale;

    if (duration != 0) shift = time * CARD_WIDTH / duration;
    for (i = time != 0; i < count; i++) {
        u16 place = 4 - i;
        u16 glow = PackOpening.glow_slots[place];

        if (glow != NO_GLOW) {
            y = WAVE_Y(place * 16 + time * 16 / duration);
            DrawOpenedPackCard(place * CARD_WIDTH + 14 + shift, y, glow);
        }
    }
    if (time != 0) {
        x = 4 * CARD_WIDTH + 14;
        y = WAVE_Y(time * 16 / duration + 4 * 16);
        if (PackOpening.glow_slots[4] != NO_GLOW) {
            if (time < duration / 4) {
                scale = ((u16)(time * time * 2) << 9) / duration + 256;
                DrawPackCard(4 * CARD_WIDTH + 14, y, PackOpening.glow_slots[4], scale);
            } else if (time < duration / 2) {
                scale = duration / 2 - time;
                scale = ((u16)(scale * scale * 2) << 8) / duration + 256;
                AddScaledOamEntry(POSITION(x - (scale - 256) * 12 / scale, y), OBJ_64x64, OBJ_TILE(10, 2, 0),
                                  HALVES(scale, 256));
            } else {
                scale = ((u16)((time - duration / 2) * 4) << 9) / duration + 256;
                x -= (scale - 256) * 12 / scale;
                AddScaledOamEntry(POSITION(x, y), OBJ_64x64, OBJ_TILE(10, 2, 0), HALVES(scale, scale));
            }
        }
    }
}
