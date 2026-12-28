#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Mask of Brutality; Mask of the Accursed */
s32 SelectTargetEquipMask(struct CardEffectArgs *args, s32 target) {
    if (args->event == STANDBY_PHASE) {
        switch (args->origin) {
            case ORIGIN_UNK_5:
            case ORIGIN_FACE_UP:
                return 1;
        }
    }
    return (u16)SelectTargetEquip(args, target);
}
