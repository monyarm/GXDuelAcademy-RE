#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/steps.h"

u16 F_0800BC30(void);
u16 F_0800BC40(void);
u16 F_0800BC50(void);
u16 F_0800BC60(void);
u16 F_08064B20(void);
u16 F_08063DC0(void);
u16 F_080652C0(void);
u16 F_08074A4C(void);
u16 F_08071E94(void);
u16 AiRunStep(void);
u16 F_08074AE8(void);
u16 F_08064388(void);
u16 F_08065BF8(void);
u16 F_08025CA8(void);
u16 F_08022C90(void);
u16 StateMachineBattlePhase(void);
u16 F_0806652C(void);
u16 F_08025D58(void);
u16 F_080048A8(void);
u16 F_0800496C(void);
u16 F_080049B0(void);

/* F_0800BC70 */
const StepFunc duel_end_steps[] = {
    F_0800BC30, F_0800BC40, F_0800BC50, F_0800BC60, NULL,
};

/* the event of each row of the activation settings, whose bit of the settings word it sets */
const u16 activation_setting_events[] = {
    DRAW_PHASE,
    STANDBY_PHASE,
    MAIN_PHASE_END,
    BATTLE_PHASE_END,
    END_PHASE,
    CARD_EFFECT_EVENT_SUMMONED,
    CARD_EFFECT_EVENT_FLIP_SUMMONED,
    CARD_EFFECT_EVENT_SPECIAL_SUMMONED,
    CARD_EFFECT_EVENT_MONSTER_SET,
    CARD_EFFECT_EVENT_SPELL_TRAP_SET,
    CARD_EFFECT_EVENT_POSITION_CHANGED,
    CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
    CARD_EFFECT_EVENT_EQUIPPED,
    CARD_EFFECT_EVENT_ATTACK_DECLARED,
    CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION,
    CARD_EFFECT_EVENT_DAMAGE,
};

/* F_08021F80 */
const StepFunc ai_phase_steps[] = {
    F_08064B20, F_08063DC0, F_080652C0, F_08074A4C, F_08071E94,
    AiRunStep,  F_08074AE8, F_08064388, F_08065BF8, NULL,
};

/* F_08026250; behind its end lies a list no code uses */
const StepFunc duel_phase_steps[] = {
    F_08025CA8, F_08022C90, F_08064B20, F_08063DC0, F_080652C0, StateMachineBattlePhase,
    F_08064388, F_08065BF8, F_0806652C, F_08025D58, NULL,       F_080048A8,
    F_0800496C, F_080049B0, NULL,
};
