#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

static inline u32 CardSide(s32 location) {
    return LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT;
}

/* whether monster `a` goes before `b` in the AI's order: the player's before its own (`reversed`: its own
   first), then the weaker one.  Without a return at the end the answer there is the ATK of b, not 0.  Not used */
u32 GoesBeforeInAiOrder(s32 a, s32 b, u16 reversed) {
    if (CardSide(a) != CardSide(b)) {
        if (reversed) {
            if (CardSide(a) > CardSide(b)) return 1;
        } else {
            if (CardSide(a) < CardSide(b)) return 1;
        }
    }
    if ((u32)LOCATION_CARD(a).atk < LOCATION_CARD(b).atk) return 1;
}
