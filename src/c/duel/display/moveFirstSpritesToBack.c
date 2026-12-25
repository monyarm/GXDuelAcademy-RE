#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

#define ENTRY(i) (OAM_BUFFER->entries[i])

/* puts the first sprite, which two entries draw in the first layout, behind all others; the affine parameters between
   the entries stay where they are */
void MoveFirstSpritesToBack(void) {
    s32 i;

    switch (DuelFieldState.layout) {
        case 0:
            for (i = 0; i < OAM_BUFFER->count - 2; i += 2) {
                struct OamEntry first = ENTRY(i);
                struct OamEntry second = ENTRY(i + 1);
                u16 first_affine = ENTRY(i).affine;
                u16 second_affine = ENTRY(i + 1).affine;

                ENTRY(i) = ENTRY(i + 2);
                ENTRY(i + 1) = ENTRY(i + 3);
                ENTRY(i + 2) = first;
                ENTRY(i + 3) = second;
                ENTRY(i + 2).affine = ENTRY(i).affine;
                ENTRY(i + 3).affine = ENTRY(i + 1).affine;
                ENTRY(i).affine = first_affine;
                ENTRY(i + 1).affine = second_affine;
            }
            break;
        case 1:
        case 2:
            for (i = 0; i < OAM_BUFFER->count - 1; i++) {
                struct OamEntry first = ENTRY(i);
                u16 affine = ENTRY(i).affine;

                ENTRY(i) = ENTRY(i + 1);
                ENTRY(i + 1) = first;
                ENTRY(i + 1).affine = ENTRY(i).affine;
                ENTRY(i).affine = affine;
            }
            break;
    }
    DuelFieldState.flags &= ~FIELD_CARD_AT_BACK;
}
