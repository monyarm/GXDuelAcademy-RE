#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5264 (Skull Lair); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5264(struct CardEffectArgs *args, u32 target) {
    s32 player;
    s32 slot;
    if (target == 0) {
        if (CanBanishFromGraveyard(args->player) != 0) {
            if (CountMonstersInGraveyard(args->player) != 0) {
                player = 0;
                do {
                    slot = 0;
                    do {
                        GetMonsterCardNumber(player, slot);
                        IsMonsterFaceUp(player, slot);
                        slot = slot + 1;
                    } while (slot <= 4);
                    player = player + 1;
                } while (player <= 1);
            }
        }
    }
    return 0;
}
