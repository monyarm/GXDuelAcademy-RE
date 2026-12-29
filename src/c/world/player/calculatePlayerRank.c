#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

s32 CountRightExamQuestions(void);
s32 CountWonTimedDuels(void);
s32 GetDuelStatByType(u32 character, enum DuelStat stat);
s32 CountCollectedCards(u32 kind);
s32 HasWonFirst50Puzzles(void);
extern const u16 card_total_number;

#define ALL_CHARACTERS    0 /* the record of all duels */
#define WINS(character)   GetDuelStatByType(character, DUEL_STAT_WINS)
#define BEATEN(character) (WINS(character) >= 10)

static inline u32 HasEveryCard(void) {
    return CountCollectedCards(0) == card_total_number;
}
/* a rank also needs what all ranks below it need */
enum Rank CalculatePlayerRank(void)
{
    u32 questions = CountRightExamQuestions();
    u32 timed_wins = CountWonTimedDuels();
    u32 wins = WINS(ALL_CHARACTERS);
    u32 all_cards;
    u16 earned;
    s32 rank;

    /* nothing uses these two */
    Div(wins * 1000, GetDuelStatByType(ALL_CHARACTERS, DUEL_STAT_DUELS));
    Div(questions * 1000, 200);
    all_cards = HasEveryCard();
    earned = 0;
    if (all_cards == 1 && timed_wins == 100 && questions >= 120 && wins >= 200 && BEATEN(CHARACTER_JADEN) &&
        BEATEN(CHARACTER_SYRUS) && BEATEN(CHARACTER_CHUMLEY) && BEATEN(CHARACTER_BASTION) &&
        BEATEN(CHARACTER_ALEXIS) && BEATEN(CHARACTER_CHAZZ) && BEATEN(CHARACTER_ZANE) &&
        BEATEN(CHARACTER_CROWLER) && BEATEN(CHARACTER_BANNER) && BEATEN(CHARACTER_FONTAINE) &&
        BEATEN(CHARACTER_SARTYR) && BEATEN(CHARACTER_BRIER) && BEATEN(CHARACTER_BEAUREGARD) &&
        BEATEN(CHARACTER_DIMITRI) && BEATEN(CHARACTER_DAMON) &&
        WINS(CHARACTER_TORREY) + WINS(CHARACTER_PSYCHO_TORREY) >= 10 &&
        WINS(CHARACTER_BLAIR) + WINS(CHARACTER_BLAIR_1) >= 10 && BEATEN(CHARACTER_GERARD))
        earned |= MASK_BIT(RANK_KING_OF_GAMES);
    if (all_cards == 1 && timed_wins == 100 && questions >= 80 && wins >= 100)
        earned |= MASK_BIT(RANK_PRINCE_OF_GAMES);
    if (all_cards == 1) earned |= MASK_BIT(RANK_CELEBRITY_DUELIST);
    if (timed_wins == 100) earned |= MASK_BIT(RANK_ELITE_DUELIST);
    if (questions >= 40) earned |= MASK_BIT(RANK_HONORED_DUELIST);
    if (wins >= 100) earned |= MASK_BIT(RANK_SHREWD_DUELIST);
    if (wins >= 50 && timed_wins >= 50) earned |= MASK_BIT(RANK_SUPERIOR_DUELIST);
    if (timed_wins >= 25) earned |= MASK_BIT(RANK_CALM_DUELIST);
    if (wins >= 30) earned |= MASK_BIT(RANK_FIERY_DUELIST);
    if (wins >= 10) earned |= MASK_BIT(RANK_AVERAGE_DUELIST);
    if (wins >= 10) earned |= MASK_BIT(RANK_NOVICE_DUELIST);
    if (HasWonFirst50Puzzles()) earned |= MASK_BIT(RANK_NOVICE_DUELIST);
    earned |= MASK_BIT(RANK_APPRENTICE_DUELIST);
    for (rank = RANK_KING_OF_GAMES; rank < RANK_APPRENTICE_DUELIST; rank++) {
        u32 reached = 1;
        s32 below;

        for (below = rank; below < RANK_APPRENTICE_DUELIST && reached; below++) {
            u32 bit = MASK_BIT(below);

            if (!(earned & bit)) reached = 0;
        }
        if (reached) return rank;
    }
    return RANK_APPRENTICE_DUELIST;
}
