#ifndef AI_WORK_H
#define AI_WORK_H

#include "structs/AiSummon.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

/* the copy of the duel that SaveDuelistsForAi makes before the AI tries something out: TargetSelect up to its turn */
struct SavedDuelists
{
    struct Duelist duelists[2];
    u8 select[0x1C];
};
ASSERT_SIZE(SavedDuelists, 0x562C);

struct AiWork
{
    /* the monsters with the highest ATK in Attack Position and with the highest DEF in Defense Position, by player:
       location | value << 16 */
    u32 best_attacker[2];
    u32 best_defender[2];
    u8 unused_10[0xB0];
    u16 summons[16]; /* AiSummonList: location | enum AiSummonKind << 8 (AddAiSummon) */
    u16 summon_count;
    u8 unused_E2[2];
    struct AiSummon planned_summon; /* AiPlannedSummon */
    u16 unused_108_0:5;
    u16 spell_trap_slot:5; /* RunAiSpellActivation moves the card to it */
    u16 unused_108_10:6;
    u8 unused_10A[0xA];
    struct SavedDuelists saved_duelists;
    struct BattleState battle_state; /* AiBattleState */
    u8 unused_57A4[4];
    u16 activation_location; /* the hand card RunAiSpellActivation activates */
    u8 unused_57AA[6];
};
ASSERT_SIZE(AiWork, 0x57B0);

extern struct AiWork AiWork;
extern struct SavedDuelists AiSavedDuelists;

#endif
