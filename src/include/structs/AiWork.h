#ifndef AI_WORK_H
#define AI_WORK_H

#include "structs/AiSummon.h"

struct AiWork
{
    /* the monsters with the highest ATK in Attack Position and with the highest DEF in Defense Position, by player:
       location | value << 16 */
    u32 best_attacker[2];
    u32 best_defender[2];
    u8 unused_10[0xB0];      /* 0x10..0xBF: never read or written (cleared with AiWork) */
    u16 summons[16];         /* 0xC0..0xDF: AiSummonList, location | kind << 8 (AddAiSummon) */
    u16 summon_count;        /* 0xE0: how many of AiSummonList are used */
    u8 unused_E2[2];
    struct AiSummon planned_summon; /* 0xE4..0x107: AiPlannedSummon */
    u16 spell_trap_slot;     /* 0x108: bits 5-9 hold the slot RunAiSpellActivation moves a Spell/Trap to */
    u8 unused_10A[0xA];
    /* 0x114..0x573F: AiSavedDuelists, a copy of both Duelists while the AI tries something out (SaveDuelistsForAi);
       FindStrongestAttackTarget also uses +0x7EE here (DuelState + 0xE3E) for the strongest attack target */
    u8 saved_duelists[0x562C];
    u8 battle_state[0x64];   /* 0x5740..0x57A3: AiBattleState, the attack WeighAttack tries out */
    u8 unused_57A4[4];
    u16 activation_location; /* 0x57A8: the hand card RunAiSpellActivation activates */
    u8 unused_57AA[6];
};
ASSERT_SIZE(AiWork, 0x57B0);

extern struct AiWork AiWork;

#endif
