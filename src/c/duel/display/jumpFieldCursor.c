#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "game/duel.h"

void F_08093FA4(u16 place);
u16 GetCursorPlace(void);
s32 GetCardAtPlace(u16 place);
u16 TestCardFlagAt(u32 location, u32 flag);

/* moves the cursor to where the phase's next choice is: the Deck, the hand or the field, the next monster that can
   attack */
void JumpFieldCursor(void) {
    s32 i, turned;
    u32 base;
    u16 place, next, here;

    switch (DUEL_FIELD->select.phase) {
        case PHASE_STANDBY:
        case PHASE_END:
        case 6:
            break;
        case PHASE_DRAW:
            F_08093FA4(ZONE_DECK);
            break;
        case PHASE_MAIN_1:
        case PHASE_MAIN_2:
            turned = 1 - DuelFieldState.unk_94_0;
            DuelFieldState.unk_94_0 = turned;
            switch (DuelFieldState.unk_94_0) {
                case 0:
                    if (Duelist[0].hand_count != 0) F_08093FA4(ZONE_HAND);
                    break;
                case 1:
                    for (i = 0; i <= 4; i++) {
                        place = i << 8;
                        if (GetCardAtPlace(place) != LOCATION_NONE) {
                            F_08093FA4(place);
                            return;
                        }
                    }
                    for (i = 0; i <= 4; i++) {
                        turned = i << 24;
                        base = ZONE_SPELL_TRAP << 16;
                        /* the OR in base: old_agbcc keeps its result in r0 then */
                        asm("orr %0, %1" : "+r"(base) : "r"(turned));
                        place = (u32)base >> 16;
                        if (GetCardAtPlace(place) != LOCATION_NONE) {
                            F_08093FA4(place);
                            return;
                        }
                    }
                    break;
            }
            break;
        case PHASE_BATTLE:
            here = GetCursorPlace();
            if (TestCardFlagAt(GetCardAtPlace(here), CARD_FLAG_CAN_ATTACK)) {
                s32 column = here >> 8 & 127;

                for (i = 0; i <= 4; i++) {
                    if (++column > 4) column -= 5;
                    next = column << 8;
                    if (TestCardFlagAt(GetCardAtPlace(next), CARD_FLAG_CAN_ATTACK)) {
                        F_08093FA4(next);
                        return;
                    }
                }
            } else {
                for (i = 0; i <= 4; i++) {
                    place = i << 8;
                    if (TestCardFlagAt(GetCardAtPlace(place), CARD_FLAG_CAN_ATTACK)) {
                        F_08093FA4(place);
                        break;
                    }
                }
            }
            break;
    }
}
