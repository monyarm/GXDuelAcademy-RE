#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// used only by cut card 6284 (Deck Devastation Virus); names from the Konami card id (YGOPRODeck)
#ifdef REGION_JP
#define DARK_TEXT 0x3F20
#else
#define DARK_TEXT 0x3E1A
#endif
s32 CostCut6284(struct CardEffectArgs *args) {
    char template[256];
    char text[256];
    switch (EffectContext.cost_step) {
        case 0:
            ReplaceStringInTemplate2(template, str_select_5_s_7_monster_with_6_d_7_or_great,
                                     str_select_5_s_7_monster_with_6_d_7_or_great + DARK_TEXT);
            ReplaceStringInTemplate2(text, template, 2000);
            AskQuestion(text);
            EffectContext.cost_step++;
            break;
        case 1:
            if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if ((u32)LOCATION_U8_CARD(location).atk <= 1999 || !(u16)CardHasAttribute(location, 2)) {
                    PlaySfx(3);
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
