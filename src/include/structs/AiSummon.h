#ifndef AI_SUMMON_H
#define AI_SUMMON_H

/* how the AI can summon a monster (BuildAiSummonList) */
enum AiSummonKind
{
    AI_SUMMON_NORMAL = 1,
    AI_SUMMON_ONE_TRIBUTE = 2,
    AI_SUMMON_TWO_TRIBUTES = 3,
    AI_SUMMON_RITUAL = 4,
    AI_SUMMON_FUSION = 5,
    AI_SUMMON_GRAVEYARD_FUSION = 6, /* with materials in the Graveyard */
    AI_SUMMON_BY_BANISHING = 7,
    AI_SUMMON_OWN_RULE = 8,  /* a Special Summon from the hand by the monster's own text */
    AI_SUMMON_BY_EFFECT = 9, /* by the effect of a Spell or Trap (AI_SUMMONING_CARD_CASES) */
} __attribute__((packed));

/* a summon the AI makes or tries out (PrepareAiSummon) */
struct AiSummon
{
    enum AiSummonKind kind;
    u8 location;
    u8 target; /* the card whose effect summons it, 0xFF none */
    u8 zone:3; /* the column of the monster zone it goes to */
    u8 material_count:4;
    u8 unused_3_7:1;
    u16 materials[16]; /* AI_MATERIAL */
};
ASSERT_SIZE(AiSummon, 0x24);

/* a card at `location` that is sent to `zone` for the summon */
#define AI_MATERIAL(location, zone) ((location) | (zone) << 8)

/* in a switch on the id of the card at `at`: it is material n of `summon`, bit n of `found` */
#define AI_MATERIAL_CASE(card, n, at, zone)           \
    case card:                                        \
        found |= MASK_BIT(n);                         \
        summon->materials[n] = AI_MATERIAL(at, zone); \
        break;

/* the Spells and Traps whose effects the AI uses to summon a monster */
#define AI_SUMMONING_CARD_CASES            \
    case CARD_MONSTER_REBORN:              \
    case CARD_PREMATURE_BURIAL:            \
    case CARD_CALL_OF_THE_HAUNTED:         \
    case CARD_AUTONOMOUS_ACTION_UNIT:      \
    case CARD_SOUL_RESURRECTION:           \
    case CARD_FULFILLMENT_OF_THE_CONTRACT: \
    case CARD_RE_FUSION:                   \
    case CARD_HERO_SIGNAL:

/* the monsters in its hand the AI looks at; both also has those of Level 7 and more */
enum AiLevels
{
    AI_LEVELS_1_TO_4 = 1,
    AI_LEVELS_5_AND_6 = 2,
    AI_LEVELS_ALL = AI_LEVELS_1_TO_4 | AI_LEVELS_5_AND_6,
};

/* sets `usable` if a monster of that Level is one of `levels` */
#define TEST_AI_LEVEL(level, levels, usable)            \
    switch (level) {                                    \
        case 0:                                         \
            break;                                      \
        case 1:                                         \
        case 2:                                         \
        case 3:                                         \
        case 4:                                         \
            if (levels & AI_LEVELS_1_TO_4) usable = 1;  \
            break;                                      \
        case 5:                                         \
        case 6:                                         \
            if (levels & AI_LEVELS_5_AND_6) usable = 1; \
            break;                                      \
        default:                                        \
            if (levels & AI_LEVELS_ALL) usable = 1;     \
            break;                                      \
    }

#endif
