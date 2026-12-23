#include "global.h"
#include "strings/system_string.h"

extern const char rank_title_king_of_games[];
extern const char rank_title_prince_of_games[];
extern const char rank_title_celebrity_duelist[];
extern const char rank_title_elite_duelist[];
extern const char rank_title_honored_duelist[];
extern const char rank_title_shrewd_duelist[];
extern const char rank_title_superior_duelist[];
extern const char rank_title_calm_duelist[];
extern const char rank_title_fiery_duelist[];
extern const char rank_title_average_duelist[];
extern const char rank_title_novice_duelist[];
extern const char rank_title_apprentice_duelist[];
extern const char rank_title_dropout_boy[];

/* GetRankTitle; the first one is the first system string */
const char *const rank_titles[] = {
    system_strings,
    rank_title_king_of_games,
    rank_title_prince_of_games,
    rank_title_celebrity_duelist,
    rank_title_elite_duelist,
    rank_title_honored_duelist,
    rank_title_shrewd_duelist,
    rank_title_superior_duelist,
    rank_title_calm_duelist,
    rank_title_fiery_duelist,
    rank_title_average_duelist,
    rank_title_novice_duelist,
    rank_title_apprentice_duelist,
    rank_title_dropout_boy,
};
