#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"
#include "structs/PromptState.h"
#include "structs/TokenRecord.h"

extern const struct TokenRecord token_records_lookup[];
void AskCardPositionDialogue(const char *question, u32 location, u32 face_up);
void QueueActionParams(enum Action action, u16 a, u16 b);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);

#define CARD  LOCATION_CARD(MonsterRecord.location)
#define TOKEN token_records_lookup[MonsterRecord.card - 1]

/* a Token in the position the player chooses; the question shows it with its values. 1 when it is over */
s32 RunTokenSummonAskPosition(void) {
    u32 token;

    switch (MonsterRecord.step) {
        case 0:
            token = MonsterRecord.card;
            CARD.card = token;
            CARD.race = (u8)TOKEN_RACE(TOKEN);
            CARD.attribute = TOKEN_ATTRIBUTE(TOKEN);
            CARD.level = TOKEN.level;
            CARD.atk = TOKEN.atk;
            CARD.def = TOKEN.def;
            AskCardPositionDialogue(str_select_card_position, MonsterRecord.location, MonsterRecord.face_up);
            MonsterRecord.step++;
            return 0;
        case 1:
            MonsterRecord.defense_position = PromptState.answer;
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_PLACE_TOKEN),
                              HALFWORD(MonsterRecord.location, (u8)MonsterRecord.card),
                              CARD_PLACE(MonsterRecord.zone_index, ZONE_MONSTER, MonsterRecord.zone, 1,
                                         MonsterRecord.defense_position));
            QueueActionParam(PLAYER_ACTION(MonsterRecord.player, ACTION_REFRESH_CARD_STATS),
                             MonsterRecord.location);
            MonsterRecord.step++;
            return 0;
    }
    TriggerCardEffectEvent(MonsterRecord.player, CARD_EFFECT_EVENT_SPECIAL_SUMMONED, MonsterRecord.location);
    return 1;
}
