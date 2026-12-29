#include "global.h"
#include "game/action.h"
#include "game/debug.h"
#include "game/duel.h"
#include "strings/duel_assertion_strings.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/ScriptedDuel.h"

const char *FindDeckEventText(u32 id);
void RecordNormalSummon(u32 player, u32 location, u32 tributes, u32 face_up);
void RequestDiscard(u32 player, u32 count, u32 unused, u32 by_opponent);
void ShowCardDetailsAt(u32 location);
void ShowDuelistSpeech(u32 speaker, const char *text);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);

/* runs the next command of the script; 0 at its end */
s32 RunScriptedDuelCommand(void) {
    s32 command, a, b, c;

    if (ScriptedDuel.script == NULL) return 0;
    command = ScriptedDuel.script[0];
    a = ScriptedDuel.script[1];
    b = ScriptedDuel.script[2];
    c = ScriptedDuel.script[3];
    switch (command) {
        case SCRIPT_END:
            return 0;
        case ACTION_DUELIST_SPEAKS: {
            const char *text = FindDeckEventText(b);

            if (text == NULL) AgbAssert(str_d_tut_script_c, 422, str_ltutormsg_is_not_null, 1);
            ShowDuelistSpeech(a, text);
            break;
        }
        case ACTION_POINT_TO_ZONE:
            QueueActionParam(ACTION_POINT_TO_ZONE, HALFWORD(LOCATION(a, b), c));
            break;
        case ACTION_CHANGE_FIELD:
        case ACTION_SHOW_SUMMON_FROM_HAND:
            QueueActionParams(command, a, 1);
            break;
        case SCRIPT_SHOW_CARD_DETAILS:
            ShowCardDetailsAt(a);
            break;
        case SCRIPT_ACTIVATE_CARD: {
            u32 location = a & 0xFF;
            u32 trigger;

            if (PLACE_ZONE(LOCATION_CARD(a).zone) == ZONE_HAND) {
                trigger = EFFECT_TRIGGER(0, 0, ORIGIN_HAND, 0);
                trigger |= location;
            } else {
                trigger = EFFECT_TRIGGER(0, 0, ORIGIN_SET, 0);
                trigger |= location;
            }
            TriggerCardEffectEventAtLocation(trigger, HALVES(b, c));
            break;
        }
        case SCRIPT_NORMAL_SUMMON:
            RecordNormalSummon(LOCATION_PLAYER(a), a, HALVES(b, LOCATION_NONE), c);
            break;
        case SCRIPT_DISCARD:
            RequestDiscard(a, b, 0, 0);
            break;
        case SCRIPT_SET_TURN_PLAYER:
            DUEL_FIELD->select.turn_player = a & 1;
            break;
        default:
            QueueActionParams3(command, a, b, c);
            break;
    }
    ScriptedDuel.script += 4;
    return 1;
}
