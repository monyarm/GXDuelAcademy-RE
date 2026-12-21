#include "global.h"
#include "game/card.h"
#include "card_ids.h"

s32 CanFlipFaceDown(u16 card) {
    switch (card_number_to_id[card]) { // clang-format off
        #include "card_predicates/can_flip_face_down_cases.inc"
        return 1;
    } // clang-format on
    return 0;
}
