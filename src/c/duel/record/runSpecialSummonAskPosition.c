#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"
#include "structs/PromptState.h"

s32 IsFlipEffectMonster(u16 card);
void AskCardPositionDialogue(const char *question, u32 location, u32 face_up);
void ActionMoveCard(u32 location, u32 settings);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CheckExodiaNecross(void);
s32 FinishSummon(u32 player, u32 location, u32 kind, u32 flags);
void QueueActionParams(enum Action action, u16 a, u16 b);

#define CARD LOCATION_CARD(MonsterRecord.location)

/* a Special Summon in the position the player chooses; 1 when it is over */
s32 RunSpecialSummonAskPosition(void) {
    u32 tributes = MonsterRecord.tributes;
    u8 first = tributes;
    u8 second = HIGH_BYTE((u16)tributes);
    u8 third = HIGH_HALF(tributes);
    u16 destination = HIGH_BYTE((u16)HIGH_HALF(tributes)) ? CARD_MOVE_TRIBUTED | CARD_DESTINATION_REMOVED
                                                          : CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD;

    switch (MonsterRecord.step) {
        case 0:
            CleanupCardActions();
            if (first != LOCATION_NONE) SendCardToGraveyard(first, destination, LOCATION_NONE);
            if (second != LOCATION_NONE) SendCardToGraveyard(second, destination, LOCATION_NONE);
            if (third != LOCATION_NONE) SendCardToGraveyard(third, destination, LOCATION_NONE);
            ProcessCardActions();
            MonsterRecord.step++;
            return 0;
        case 1:
            if (MonsterRecord.player) {
                /* the AI takes Attack Position but for these */
                u16 card = CARD.card;

                PromptState.answer = 0;
                if (IsFlipEffectMonster(card)) PromptState.answer = 1;
                switch (card_number_to_id[card]) {
                    case CARD_KISEITAI:
                    case CARD_BLAST_SPHERE:
                        PromptState.answer = 1;
                        break;
                    case CARD_SLATE_WARRIOR:
                        PromptState.answer = 0;
                        break;
                }
                MonsterRecord.step++;
                return 0;
            }
            AskCardPositionDialogue(str_select_card_position, MonsterRecord.location, MonsterRecord.face_up);
            MonsterRecord.step++;
            return 0;
        case 2: {
            u32 zone;

            MonsterRecord.defense_position = PromptState.answer;
            if (!MonsterRecord.defense_position) MonsterRecord.face_up = 1;
            zone = FindFreeMonsterZone(MonsterRecord.player, 0);
            MonsterRecord.zone = zone;
            /* from the hand it goes to the opponent, who pays the tributes */
            if (card_number_to_id[CARD.card] == CARD_LAVA_GOLEM && MonsterRecord.flags & SUMMON_PROPER &&
                LOCATION_SLOT(CARD.zone) == ZONE_HAND && LOCATION_PLAYER(CARD.zone) == MonsterRecord.player) {
                ActionMoveCard(MonsterRecord.location,
                               CARD_PLACE(1 - MonsterRecord.player, ZONE_MONSTER,
                                          FindFreeMonsterZone(1 - MonsterRecord.player, 0),
                                          MonsterRecord.face_up, MonsterRecord.defense_position));
            } else {
                ActionMoveCard(MonsterRecord.location,
                               CARD_PLACE(MonsterRecord.player, ZONE_MONSTER, MonsterRecord.zone,
                                          MonsterRecord.face_up, MonsterRecord.defense_position));
            }
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_SET_CARD_FLAG),
                              MonsterRecord.location, CARD_FLAG_POSITION_FIXED);
            MonsterRecord.step++;
            return 0;
        }
        case 3:
            CheckExodiaNecross();
            MonsterRecord.step++;
            return 0;
        case 4:
            if (MonsterRecord.face_up)
                QueueActionParams(ACTION_SHOW_SUMMONED_MONSTER, MonsterRecord.location, 1);
            MonsterRecord.finish_step = 0;
            MonsterRecord.step++;
            return 0;
        case 5:
            if (!FinishSummon(MonsterRecord.player, MonsterRecord.location, MonsterRecord.kind,
                              MonsterRecord.flags))
                return 0;
            MonsterRecord.finish_step = 0;
            MonsterRecord.step++;
            return 0;
    }
    return 1;
}
