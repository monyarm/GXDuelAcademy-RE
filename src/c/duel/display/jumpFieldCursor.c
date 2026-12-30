#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "game/duel.h"

void MoveFieldCursorTo(u32 place);
u16 GetCursorPlace(void);
s32 GetCardAtPlace(u16 place);
u16 TestCardFlagAt(u32 location, u32 flag);

/* moves the cursor to where the phase's next choice is: the Deck, the hand or the field, the next monster that can
   attack */
void JumpFieldCursor(void) {
    s32 i, turned;
    u16 next, here;

    switch (DUEL_FIELD->select.phase) {
        case PHASE_STANDBY:
        case PHASE_END:
        case 6:
            break;
        case PHASE_DRAW:
            MoveFieldCursorTo(ZONE_DECK);
            break;
        case PHASE_MAIN_1:
        case PHASE_MAIN_2:
            turned = 1 - DuelFieldState.jump_on_field;
            DuelFieldState.jump_on_field = turned;
            switch (DuelFieldState.jump_on_field) {
                case 0:
                    if (Duelist[0].hand_count != 0) MoveFieldCursorTo(ZONE_HAND);
                    break;
                case 1:
                    for (i = 0; i <= 4; i++) {
                        u16 place = FIELD_PLACE(0, ZONE_MONSTER, i);

                        if (GetCardAtPlace(place) != LOCATION_NONE) {
                            MoveFieldCursorTo(place);
                            return;
                        }
                    }
                    for (i = 0; i <= 4; i++) {
                        u16 column = FIELD_PLACE(0, 0, i);
                        u32 place = ZONE_SPELL_TRAP | column;

                        if (GetCardAtPlace(place) != LOCATION_NONE) {
                            MoveFieldCursorTo(place);
                            return;
                        }
                    }
                    break;
            }
            break;
        case PHASE_BATTLE:
            here = GetCursorPlace();
            if (TestCardFlagAt(GetCardAtPlace(here), CARD_FLAG_CAN_ATTACK)) {
                s32 column = LOCATION_SLOT(PLACE_INDEX(here));

                for (i = 0; i <= 4; i++) {
                    if (++column > 4) column -= 5;
                    next = FIELD_PLACE(0, ZONE_MONSTER, column);
                    if (TestCardFlagAt(GetCardAtPlace(next), CARD_FLAG_CAN_ATTACK)) {
                        MoveFieldCursorTo(next);
                        return;
                    }
                }
            } else {
                for (i = 0; i <= 4; i++) {
                    u16 place = FIELD_PLACE(0, ZONE_MONSTER, i);

                    if (TestCardFlagAt(GetCardAtPlace(place), CARD_FLAG_CAN_ATTACK)) {
                        MoveFieldCursorTo(place);
                        break;
                    }
                }
            }
            break;
    }
}
