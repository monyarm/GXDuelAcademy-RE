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

#endif
