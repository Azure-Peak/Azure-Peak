// Rural Subsidy: lowpop safety net. Full BASE with 0 active producers, tapering to FLOOR once
// REFERENCE_PRODUCERS worth of producer jobs (GLOB.producer_positions) are filled and active -
// scaling off producer headcount rather than raw pop so it doesn't undercut Steward relevance
// just because a round happens to be crowded with non-producer roles.
#define RURAL_SUBSIDY_BASE 200
#define RURAL_SUBSIDY_FLOOR 100
#define RURAL_SUBSIDY_REFERENCE_PRODUCERS 6
#define TREASURY_TICK_AMOUNT 6 MINUTES
#define KEEP_VAULT_ARTIFACT_PAY 12
#define KEEP_VAULT_ARTIFACT_BONUS 250
#define KEEP_VAULT_ARTIFACT_THREAT_BANDS 1

#define HERMES_FREE_COOLDOWN (5 MINUTES)
/// Stamped on player letters as the seal flag. Letters stamped with it do not show a sender.
#define MAILER_ANONYMOUS "Anonymous"

// Defines for the type of names being sent
#define MAIL_SIGN_REAL "real"
#define MAIL_SIGN_PEN "pen"
#define MAIL_SIGN_ANON "anon"

#define GHOST_LETTER_DELAY_MIN (5 MINUTES)
#define GHOST_LETTER_DELAY_MAX (10 MINUTES)
#define GHOST_LETTER_COOLDOWN (15 MINUTES)

#define ESCROW_OPEN_EXPIRY_DAYS 3
#define ESCROW_CLAIM_EXPIRY_DAYS 1
#define ESCROW_PARTIAL_HAIRCUT_PERCENT 20
#define ESCROW_PERCENT_MARGIN_MAX 500
#define ESCROW_NOTE_MAX_LENGTH 200
#define ESCROW_DURABILITY_FLOOR 0.8

#define SCRAPPER_BARK_INTERVAL (60 SECONDS)

#define SCRAPPER_RECYCLE_OK 1
#define SCRAPPER_RECYCLE_WORTHLESS 2
#define SCRAPPER_RECYCLE_FULL 3
#define SCRAPPER_RECYCLE_BROKE 4
