#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4879 (The Stern Mystic); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4879(struct CardEffectArgs *args, s32 target, s32 unused1, s32 unused2)
{
    s32 side;
    s32 slot;
    s32 player;
    enum Action refresh_action;
    enum Action action;
    s32 state_action2;
    if (!args->negated) {
        side = 0;
        do {
            if (side != 0) {
                player = args->player;
            } else {
                player = OPPONENT(args->player);
            }
            slot = 0;
            do {
                if (GetMonsterCardNumber(player, slot) != 0) {
                    if (IsMonsterFaceUp(player, slot) == 0) {
                        if (args->player) {
                            refresh_action = ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD;
                        } else {
                            refresh_action = ACTION_REFRESH_SELECTED_CARD;
                        }
                        QueueActionParams(refresh_action, (u16)player, (u8)slot << 8);
                        if (player != 0) {
                            action = ACTION_PLAYER_1 | ACTION_FLIP_CARD;
                        } else {
                            action = ACTION_FLIP_CARD;
                        }
                        QueueActionParams(action, (u16)slot, 0);
                        QueueShowHandCard(args->player, GetCardLocationAtSlot(player, 0, slot));
                        if (player != 0) {
                            state_action2 = ACTION_PLAYER_1 | ACTION_FLIP_CARD;
                        } else {
                            state_action2 = ACTION_FLIP_CARD;
                        }
                        QueueActionParams(state_action2, (u16)slot, 0);
                    }
                }
                slot = slot + 1;
            } while (slot <= 10);
            side = side + 1;
        } while (side <= 1);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
