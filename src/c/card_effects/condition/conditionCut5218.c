#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* used only by cut card 5218 (Exchange); names from the Konami card id (YGOPRODeck) */
s32 ConditionCut5218(struct CardEffectArgs *args, s32 target) {
    if (Duelist[OPPONENT(args->player)].hand_count != 0) return (u16)ConditionHandNotEmpty(args, target);
    return 0;
}
