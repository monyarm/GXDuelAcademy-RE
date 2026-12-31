#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// used only by cut card 4667 (Crush Card Virus); names from the Konami card id (YGOPRODeck)
s32 CostCut4667(struct CardEffectArgs *args) {
    char template[256];
    char text[256];
    switch (EffectContext.cost_step) {
        case 0:
            ReplaceStringInTemplate2(template, str_select_5_s_7_monster_with_6_d_7_or_fewer, attr_name_dark);
            ReplaceNumberInTemplate(text, template, 1000);
            AskQuestion(text);
            EffectContext.cost_step++;
            break;
        case 1:
            if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (LOCATION_U8_CARD(location).atk > 1000 || !(u16)CardHasAttribute(location, ATTR_DARK)) {
                    PlaySfx(SOUND_ERROR);
                } else {
                    TributeCard(args->player, location, args->location);
                    return 1;
                }
            }
            if (SysState.keys_pressed & KEY_B) EffectContext.cost_step--;
            break;
    }
    return 0;
}
