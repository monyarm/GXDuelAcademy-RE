#include "global.h"
#include "game/duel.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void AskQuestion(const char *text);
s32 PickFieldLocation(enum PickMask mask);
u16 CanSwitchEquip(struct CardEffectArgs *args, u16 target);
void PlaySfx(enum Sound id);
void AddEffectTarget(struct CardEffectArgs *args, u32 location);
u32 GetMonsterCardNumber(u32 location, u32 b);
const char *GetCardNameFromOrdId(u32 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);

/* asks for an Equip Card, then for the monster to move it to */
s32 SelectTargetSwitchEquip(struct CardEffectArgs *args) {
    char text[128];
    const char *template;
    u32 location;

    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_equip_card_to_switch);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_SPELL_TRAP))) {
                location = DUEL_FIELD->select.picked_location;
                if (CanSwitchEquip(args, location)) {
                    PlaySfx(SOUND_CONFIRM);
                    AddEffectTarget(args, location);
                    EffectContext.select_target_step++;
                } else PlaySfx(SOUND_ERROR);
            }
            return 0;
        case 2:
            template = str_select_monster_to_switch_5_s_7_to;
            ReplaceStringInTemplate2(text, template,
                                     GetCardNameFromOrdId(GetMonsterCardNumber(args->targets[0], 0)));
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER));
            return 0;
        default:
            return 1;
    }
}
