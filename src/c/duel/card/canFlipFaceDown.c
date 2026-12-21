#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/can_flip_face_down_cases.inc"

s32 CanFlipFaceDown(u16 card) {
    switch (card_number_to_id[card]) {
        CAN_FLIP_FACE_DOWN_CASES
        return 1;
    }
    return 0;
}
