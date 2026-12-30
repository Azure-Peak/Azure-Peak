/datum/book_entry/treasury_realm
	abstract_type = /datum/book_entry/treasury_realm
	category = "Steward"

/datum/book_entry/treasury_realm/budgets
	name = "01. Budgets, Warrants & Authority"

/datum/book_entry/treasury_realm/budgets/inner_book_html(mob/user)
	return {"
		<div>
		<h3>Treasury</h3> <p>The Crown's actual mammon balance. Used to pay wages,
		imports, deposits, and any other expenditure drawn through the Nerve Master
		(KEEP IT LOCKED!). Replenished by taxes, fines, rural taxes, direct deposit
		into the Nerve Master, exports, and fulfilling standing orders.</p>

		<h3>Burgher Pledge</h3> <p>Not actual coin, but a virtual pool pledged by the
		Burghers of the realm (off map). It refills daily while the Golden Bull
		stands. The refill scales with a flat base and the number of active people.
		Does not refill while the Bull is suspended.</p>

		<h3>Alderman's Warrant</h3> <p>An Alderman, elected by the City Assembly,
		gains a Defense Warrant. It is not actual currency. It is a spending ceiling
		against the Burgher Pledge:</p>
		<ul>
			<li><b>Defense Warrant</b> - a daily Pledge
			ceiling. Defense contracts issued by the Alderman burn Pledge authority up to
			this cap. The Steward's defense contracts work the same way. The Alderman
			can't spend the Treasury on defense and may not issue Requests.</li>
		</ul>
		<p>The ceiling refreshes at each session's resolution. Unspent authorisation does not carry over.</p>

		<h3>Crown Authority</h3> <p>The following titles share full Crown authority.
		They may petition regions, take a loan from the ATC, commission defense and
		blockade scrolls, and stamp contracts levy exempt with the signet:</p>
		<ul>
			<li>Steward, Clerk, Grand Duke, Hand, Marshal, Councillor, Prince/Princess.</li>
		</ul>
		<p>The Steward is the primary officer. The rest substitute when the Steward is
		absent, dead, or otherwise occupied. A Regent crowned at the Throne inherits
		the same authority for the duration of their regency.</p>
		</div>
	"}


/datum/book_entry/treasury_realm/defense
	name = "02. Defense, Blockades and the Vault"

/datum/book_entry/treasury_realm/defense/inner_book_html(mob/user)
	var/list/region_mults = list()
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		region_mults += "[TR.region_name] at x[TR.tp_budget_multiplier][TR.payout_multiplier != 1 ? " (and x[TR.payout_multiplier] on the reward)" : ""]"
	return {"
		<div>
		<p>Issued from the Contract Ledger:</p>

		<ul>
			<li><b>Defense contracts</b> - paid from the Pledge or the Treasury. They are
			posted to the Ledger or handed to a holder.</li> <li><b>Blockade Scrolls</b> -
			given to a fellowship of at least [BLOCKADE_FELLOWSHIP_REQUIREMENT]. It may
			be withdrawn from Your Postings like any defense contract.</li>
			<li><b>Requests</b> - the Steward alone may post up to
			[COMMISSION_REQUESTS_PER_DAY] unpaid contracts a day.</li>
		</ul>

		<h3>Issue Authority</h3> <p>See <i>Budgets, Warrants & Authority</i> for the
		full list of titles that may issue defense contracts.</p>

		<h3>Direct Contract vs Ledger:</h3> <p>A contract can be posted to the
		Contract Ledger, or given directly to a holder. Handing it directly to a
		holder is faster and more certain. It risks being ignored or wasted on someone
		who can't complete it. The Steward may not take and claim a scroll they have
		issued themselves. See <i>The Contract Ledger</i> for shared mechanics
		including expiry windows, the take cooldown, and losing the deposit on
		abandonment.</p>

		<h3>Bonus Pay</h3> <p>Either a defense contract or a Blockade Scroll may be
		issued with <b>Bonus Pay</b> at one of three levels: <b>None</b> (x1.0),
		<b>Light</b> (x[COMMISSION_BONUS_PAY_LIGHT_MULT]), or <b>Full</b>
		(x[COMMISSION_BONUS_PAY_MULT]). The chosen multiplier applies to both the
		draft cost and the holder's reward. Not available on Requests.</p>

		<h3>Levy Exemption</h3> <p>When the Steward issues a contract, they may mark
		it Levy Exempt. The holder then pays no Contract Levy on the reward. This
		costs the Crown only the foregone levy and is useful for sweetening offers to
		mercenaries or adventurers.</p>

		<p>The Steward also starts with a signet ring with unlimited uses. Any holder
		of Crown authority (see <i>Budgets, Warrants & Authority</i>) can stamp a
		contract (click it) to make it Levy Exempt after the fact. This is useful for
		bribes.</p>

		<h3>Region and Reward</h3> <p>Defense contracts pay out in proportion to the
		threat they spawn. Each threat region carries a <b>reward multiplier</b>
		(shown beside the region name when you issue one): [english_list(region_mults)].
		A Bounty in Terrorbog costs the same draft as a Bounty in Azure Basin. The
		Terrorbog contract pays the holder far more. The
		Steward can use this to steer adventurers toward regions the realm most needs
		cleared.</p>

		<p><b>Blockade Scrolls</b> costs [BLOCKADE_SCROLL_PLEDGE_COST]m
		draft regardless of region. The scroll pays a base of [BLOCKADE_SCROLL_REWARD]m
		times the same regional pay multiplier as other contracts. The blockade is the same strength
		everywhere. The actual threat varies with regional faction composition.
		Each person in range of the blockade (14 tiles) when the fight starts beyond <b>[BLOCKADE_FELLOWSHIP_REQUIREMENT]</b> will increase the threat by [QUEST_FELLOWSHIP_THREAT_PER_EXTRA_BLOCKADE * 100]%, up to a maximum of <b>[QUEST_FELLOWSHIP_SCALE_MAX]</b>. Each person past [BLOCKADE_FELLOWSHIP_REQUIREMENT] adds [QUEST_FELLOWSHIP_REWARD_PER_EXTRA * 100]% reward (multiplicative), but no more than +[(QUEST_FELLOWSHIP_REWARD_MULT_CAP - 1) * 100]%. The reward also rises with the added threat. Each person short of [BLOCKADE_FELLOWSHIP_REQUIREMENT] cuts the reward and the share of any hoard by [BLOCKADE_MISSING_DEFENDER_PAY_CUT * 100]%. This non-linear scaling is meant to encourage you to bring extra friends along for your blockade!
		Completing a blockade gives a triumph reward of [BLOCKADE_CLEAR_TRIUMPHS] to all participants in the fellowship.
		Every Steward and Clerk in the realm also gains [BLOCKADE_CLEAR_OFFICIAL_TRIUMPHS].
		</p>

		<p>A blockade block one subroute of a trade route and cuts the road to every
		region along it. Multiple blockades may exist at once. One scroll per
		blockade at a time. Mid round blockade will be announced a dae before.</p>

		<p>The Steward can hire an escort to get caravans through a blockaded road
		until the next day. The escort costs more the longer the blockade remains. Deals in a
		blockaded region are halved in size, and no tribute comes through.</p>

		<p>A Blockade Scroll may be withdrawn from Your Postings until the first attack
		begins. The attacks begin when the holder arrives. Each attack must be broken
		within [QUEST_STREAM_TIMER_DS / 600] minutes of spawning. There are warnings
		at [DisplayTimeText(QUEST_STREAM_WARN_FIRST)], [DisplayTimeText(QUEST_STREAM_WARN_SECOND)] and
		[DisplayTimeText(QUEST_STREAM_WARN_THIRD)] left.</p>

		<h3>The Keep's Vault</h3>
		<p>The Keep's Vault holds artifacts of great import to the Duchy. Each artifact inside will reduce the amount
		of threat generated by [THREAT_GROWTH_ARTIFACT_CUT_PCT]%, which starts at a default of [THREAT_GROWTH_BASE_PCT]%, down to a minimum of [THREAT_GROWTH_MIN_PCT]%. It will also
		generate a small amount of value ([KEEP_VAULT_ARTIFACT_PAY]m) every [DisplayTimeText(TREASURY_TICK_AMOUNT)].</p>
		<p>Each new artifact also pays [KEEP_VAULT_ARTIFACT_BONUS]m at once and lowers threat in the most dangerous region.</p>
		<p>[REGALIA_EXPLANATION]</p>
		<p>Regalia and sacred regalia pay [ARTIFACT_TAG_PAYOUT_MULT] times as much.</p>
		</div>
	"}


/datum/book_entry/treasury_realm/standing_orders
	name = "05. Of Standing Orders"

/datum/book_entry/treasury_realm/standing_orders/inner_book_html(mob/user)
	return {"
<div>
		<h3>Types</h3>
		<ul>
			<li><b>Regular</b> - rolled each dawn, more the more players are active .</li>
			<li><b>Warehouse</b> -
			for finished goods (equipment, potions, trophy heads). Settled from the
			export warehouse (Behind the Stewardry), not the stockpile.</li>
			<li><b>Petitioned</b> - spawned on demand by the Steward burning Burgher
			Pledge. See <b>Petitions</b> below.</li>
		</ul>

		<h3>Petitions</h3>
		<p>The Steward may burn Burgher Pledge to spawn a standing order on demand,
		picking a category and a target region that is not blockaded. Petitioned
		orders are tagged in the UI and pay [round(PETITION_TAX_MULT * 100)]% of a
		normal roll's payout. Daily quota: [PETITIONS_PER_DAY] per day. Each category
		contains several order templates. The Steward picks the category. The exact
		goods come from those templates.</p>

		<h3>Fulfillment</h3>
		<p>Orders are delivered by caravan from the Nerve Master. A caravan carries one
		order, one offer and one region's tribute along a route, and returns shortly before the next dawn.
		At the start of the week, a competent Steward would've sent caravans out earlier
		already. Therefore, the first few caravans are remembered caravans and will return
		within minutes of being sent out. Stockpile goods leave from the royal stockpile, and finished goods leave from the
		warehouse dock. The payout goes into the Treasury.</p>

		<p><b>Partial delivery:</b> an order can be delivered in parts. Each unit
		is paid in full and an order stay open until it expires.</p>

		<p><b>Extension:</b> Crown officials can spend Burgher Pledge at the Nerve
		Master to send a zad and keep an order open another dae.</p>

		<h3>Limits</h3>
		<p>Each region will have one order at a time. Blockaded regions can have orders but cannot be delivered to. Without petitions, there will be few orders for crafted goods, instead favoring normal commodities instead.</p>
		</div>
	"}


/datum/book_entry/treasury_realm/warehouse
	name = "06. Warehouse"

/datum/book_entry/treasury_realm/warehouse/inner_book_html(mob/user)
	return {"
		<div>
		<p>The Steward's Export Machine and the surrounding tiles accept finished
		goods that fulfill standing orders tagged for the warehouse.</p>

		<h3>Equipment Orders</h3> <p>Only an exact type match counts. Subtypes,
		variants, and heirlooms are not consumed. Only crafted goods will count. Hunt trophies are the exception.</p>

		<h3>Potion Orders</h3>
		<p>Swept by reagent and volume. Any container holding the right reagent counts, consumed from the top until the order is met.</p>
		</div>
	"}



/datum/book_entry/treasury_realm/insolvent
	name = "07. Insolvency, Sequestration and Loans"

/datum/book_entry/treasury_realm/insolvent/inner_book_html(mob/user)
	return {"
		<div>
		<p>The Crown becomes insolvent if it fails to meet payroll from the Treasury
		at dawn. Suspending payrolls by revoking Charters is possible. It angers the
		garrison and retinue (the largest mandatory outlays).</p>

		<p>Insolvency triggers in stages: first an advance without interest, then an
		optional ATC loan, and finally sequestration if the Crown fails again.</p>

		<h3>First Failure - Arrears</h3> <p>If the Treasury cannot meet the day's
		wages, the Burghers lend <b>[TREASURY_ARREARS_LOAN]m or the full shortfall,
		whichever is larger</b>, without interest. Wages pay normally for the day. The
		advance is registered as <b>arrears</b>. Until the debt is cleared, everything
		paid into the Treasury goes to the debt first.</p>

		<p>Charters and trade controls are unaffected. If revenue catches up before
		the next dawn's payroll, the debt is cleared and nothing else happens.</p>

		<h3>The ATC Loan</h3> <p>Before Day [ATC_LOAN_CLOSED_DAY], the Crown may take
		a loan from the ATC for <b>[ATC_LOAN_MIN_AMOUNT]m to
		[ATC_LOAN_MAX_AMOUNT]m</b>. The principal is paid into the Treasury
		immediately. Interest is a flat <b>[round(ATC_LOAN_INTEREST_RATE * 100)]%</b>
		of the principal: a [ATC_LOAN_MAX_AMOUNT]m loan becomes
		[round(ATC_LOAN_MAX_AMOUNT * (1 + ATC_LOAN_INTEREST_RATE))]m of debt. It is
		repaid from skimmed inflow. Only one loan can be taken at a time.</p>

		<p>Taking the loan is announced. <b>Until it is repaid, the Burghers will not
		cover a missed payroll.</b> Missing it by even one mammon sequesters the realm
		at once.</p>

		<p>From Day [ATC_LOAN_CLOSED_DAY] onward, no more loans can be taken.</p>

		<h3>Second Failure - Sequestration</h3>
		<p>If the Crown misses payroll on a second consecutive dawn (or once with an outstanding loan), the realm enters <b>sequestration</b>:</p>
		<ul>
			<li><b>The Treasury is reset to [BANKRUPTCY_OPERATING_FLOOR]m</b>. Anything
			above that is lost, and anything below is topped up.</li> <li><b>A debt of
			[BANKRUPTCY_DEBT_FLAT]m</b> is registered on top of any existing arrears or
			loan debt.</li> <li><b>All Crown salaries are suspended</b> until
			sequestration lifts.</li> <li><b>All Charters but the Golden Bull are
			suspended</b>. They cannot be restored until sequestration lifts (see below).
			The Golden Bull cannot be revoked.</li> <li><b>The Steward's commerce
			controls are locked</b>.</li>
		</ul>

		<p>The skim continues during sequestration. The Treasury may still refill up
		to the [BANKRUPTCY_OPERATING_FLOOR]m operating floor from inflow so trade
		keeps running. Anything above the floor goes to debt.</p>

		<h3>What the Steward Still Has</h3>
		<ul>
			<li><b>Tax authority</b>: poll levy, contract levy, headeater levy, import
			tariff, export duty. All may be set up to the cap. The Golden Bull still
			limits burghers.</li> <li><b>Fine authority</b>: subject to the usual rule of
			one fine per day and the Golden Bull cap on burghers.</li> <li><b>Burgher
			Pledge</b>: still refills daily since the Bull stands. Defense contracts and
			blockade scrolls may still be issued.</li> <li><b>Petitions for standing
			orders</b>: still available. Fulfillment coin flows through the skim.</li>
			<li><b>Standing orders and warehouse rolls</b>: continue as before. Payouts
			above the operating floor are skimmed against the debt.</li>
		</ul>

		<h3>Recovery</h3> <p>When the debt reaches zero, sequestration lifts. Salaries
		resume the next day. The Treasury is topped up to at least
		<b>[BANKRUPTCY_RECOVERY_RESET]m</b>.</p>

		<p>The Grand Duke or Regent can then restore the suspended Charters at the
		throne by speaking <b>revise charter</b>, one per day.</p>

		<h3>Repeat Sequestrations</h3> <p>The realm may enter sequestration multiple
		times in the same round. There is no protection against repeat failure. Each
		one adds fresh debt.</p>
		</div>
	"}


/datum/book_entry/treasury_realm/banditry
	name = "08. Banditry"

/datum/book_entry/treasury_realm/banditry/inner_book_html(mob/user)
	return {"
		<div>
		<p>Regions classified as <b>Dangerous</b> or <b>Bleak</b> drain the Treasury
		each dawn.</p>

		<h3>Banditry Drain</h3>
		<p>Per region, per dawn:</p>
		<ul>
			<li><b>Dangerous</b>: [BANDITRY_DRAIN_DANGEROUS_FLAT]m base +
			[BANDITRY_DRAIN_DANGEROUS_PER_PLAYER]m per active person.</li>
			<li><b>Bleak</b>: [BANDITRY_DRAIN_BLEAK_FLAT]m base +
			[BANDITRY_DRAIN_BLEAK_PER_PLAYER]m per active person.</li>
		</ul>

		<p>The total is shown on the Steward's Trade panel as <i>Projected Banditry
		Losses</i>, broken down by region into a base amount and an amount per
		head.</p>

		<h3>Banditry Hoard</h3> <p>Mammon that brigands steal from the Crown is kept
		in the region as a hoard. The Scouts Report and the Steward's panels show how
		much.
		</p>

		<p>A Hoard Recovery scroll recovers the hoard. The Steward can issue one. A
		fellowship can also stake one themselves. A Blockade scroll already targeting
		the region also recovers it. The Crown then taxes it. A region must reach a
		minimum of [HOARD_RECOVERY_HOARD_MINIMUM]m before a recovery scroll can be
		issued by a fellowship of [BLOCKADE_FELLOWSHIP_REQUIREMENT] or more.</p>

		<h3>The Floor and Banditry Debt</h3> <p>Banditry alone won't take the Treasury
		below <b>[BANDITRY_DEBT_FLOOR]m</b>. Anything beyond that is recorded as
		<b>banditry debt</b>. Until it is paid, a share of everything paid into the Treasury
		(stockpile earnings, taxes, levies, fines, loan repayments) is taken against it.</p>

		<h3>What You Can Do</h3> <p>Issue defense contracts and Blockade Scrolls against
		Dangerous and Bleak regions. Use levy exemption as bait. The retinue and
		garrison can also clear regions directly. The banditry drains fall with the
		region's threat. Banditry debt only shrinks as new income is earned and
		skimmed. The hoards can be reclaimed by clearing a Blockade or with a Hoard
		Recovery scroll.</p>
		</div>
	"}


/datum/book_entry/treasury_realm/books
	name = "09. The Books of the Treasury"

/datum/book_entry/treasury_realm/books/inner_book_html(mob/user)
	return {"
		<div>
		<p>Every movement of coin is written down twice: once where it came from and
		once where it went. This is called double-entry bookkeeping. Each entry has a
		<b>debit side</b> and a <b>credit side</b>, and the two must always match. If an
		entry somehow fails to balance, the entry is logged as an error; this shows up
		in the Reconciliation section in the Trial Balance sheet as <b>Drift</b>.</p>
		</div>

		<h3>Accounts</h3>
		<ul>
			<li><b>Assets</b> - what the Crown holds or is owed: the Crown Purse, Loans Receivable,
			Poll Levy Receivable, Interest Receivable and the Stockpile Inventory.</li>
			<li><b>Liabilities</b> - what the Crown owes: the ATC loan (if applicable),
			the Burghers' arrears advance, sequestration debt and brigand debt.</li>
			<li><b>Equity</b> - opening capital, and grants and adjustments (what is left when debts
			are cleared by decree rather than paid).</li>
			<li><b>Revenue</b> - each tax and levy, export sales, standing orders, the
			rural subsidy, fines, quality premiums and interest.</li>
			<li><b>Expenses</b> - wages, imports, stockpile purchases, contracts, brigand losses,
			tithe, loan losses and so on.</li>
			<li><b>Unclassified</b> - the catch-all. Coin that was not classified goes here. A large
			balance means entries are not being labeled.</li>
		</ul>

		<h3>The Journal</h3>
		<p>A numbered list of entries, newest first. Each shows who paid whom, the reason, the amount,
		and the accounts debited and credited beneath. Small identical entries in quick succession are
		merged into one with a count, such as (x3). "By" shows who caused the entry. "System"
		marks a bookkeeping adjustment such as an accrual, a stock count or a bankruptcy move. Where
		one side of an entry has no fund, such as a tax receipt, wages or imports, it is named after
		the account on the other side. "The Realm" is used only when there is nothing better to call
		it.</p>

		<h3>The General Ledger</h3>
		<p>The General Ledger displays accounts and every entry that affects them. This is the place to see
		where a given transaction might have originated from.</p>
	"}


/datum/book_entry/treasury_realm/statements
	name = "10. Statements and Reconciliation"

/datum/book_entry/treasury_realm/statements/inner_book_html(mob/user)
	return {"
		<div>
		<h3>Trial Balance</h3>
		<p>Every account that has seen activity, with its balance on the debit or credit side. The two
		totals match when the books are in order. Any Drift is marked on the sheet.</p>

		<h3>Income Statement</h3>
		<p>Revenue minus expenses, shown for the whole round, for today and for yesterday. The fiscal
		day begins at dawn, with "today" showing everything happening since then.</p>

		<h3>Balance Sheet</h3>
		<p>The Balance Sheet indicates what the Crown holds, set against what it owes and what is left over.
		Assets equal liabilities, plus equity, plus the surplus. Anything left over is shown as Unclassified.</p>

		<h3>Subsidiary</h3>
		<p>The Subsidiary tab holds detailed breakdowns of given totals, including open loans, receivables,
		what the Crown owes, the stockpile inventory by good, the payroll register, and a tax ledger with rates,
		amounts collected and amounts exempted.</p>

		<h3>Reconciliation</h3>
		<p>Compares the books with the real thing:</p>
		<ul>
			<li>The Crown Purse against the coin actually in the purse.</li>
			<li>The Crown's debt accounts against the treasury debt, and Brigand Debt against
			banditry debt.</li>
			<li>Poll Levy Receivable against the arrears owed, and Interest Receivable against the
			interest accrued on open loans.</li>
			<li>Total debits against total credits.</li>
		</ul>

		<p>A <b>drift</b> that is not zero means coin moved without being written down, or something
		was written down that never happened. Common causes are an admin editing a balance directly,
		an account vanishing without being closed out, or an entry refused as unbalanced.</p>
		</div>
	"}


/datum/book_entry/treasury_realm/accruals
	name = "11. Accruals, Receivables and Stock Counts"

/datum/book_entry/treasury_realm/accruals/inner_book_html(mob/user)
	return {"
		<div>
		<p>The books recognize some things when they are earned, not when coin changes hands.</p>
		</div>

		<h3>Poll Levy</h3>
		<ul>
			<li>A levy is counted as earned when it is enacted, whether or not the subject can pay it.</li>
			<li>What is not collected is carried as a <b>receivable</b> against the subject. It is drawn from their account whenever someone deposits in it and at dawn every day.</li>
			<li>Arrears that are forgiven (by the Steward, by an admin, or because the subject has
			left for good) are <b>written off</b> as an expense, "Poll Levy Written Off."</li>
		</ul>

		<h3>Loan Interest</h3>
		<ul>
			<li>Interest on loans the Crown has made is counted day by day, as a receivable and as
			income, before it is paid.</li>
			<li>Repayments go to principal first, then to interest.</li>
			<li>A forgiven or orphaned loan writes off the unpaid principal and the unpaid interest as
			Loan Losses.</li>
		</ul>

		<h3>The Stockpile</h3>
		<ul>
			<li>Coin paid for goods is an expense when it is paid: Stockpile Purchases, or Imports and
			Purchases.</li>
			<li>The goods on hand are counted as an asset, the <b>Stockpile Inventory</b>, valued at
			the Crown's current buying price per unit. The count is taken at dawn and whenever the
			Ledger is opened or refreshed.</li>
			<li>Each count moves the asset up or down to match the stock on hand, and the difference goes to
			<b>Stock Count Variance</b>. When goods are exported the stock falls, and the variance
			charges the cost of what left, alongside the Export Sales revenue. The charge appears at
			the next count, not at the moment of sale.</li>
		</ul>

		<h3>Debts</h3>
		<ul>
			<li>Brigand losses the purse can pay are an expense. What it cannot pay becomes
			<b>Brigand Debt</b>, and [round(BANDITRY_DEBT_SKIM_RATE * 100)]% of later receipts goes to
			paying it down.</li>
			<li>The ATC loan, the Burghers' arrears advance and sequestration debt are liabilities.
			They are repaid out of incoming money, in an order that depends on the Treasury's
			condition.</li>
		</ul>
	"}
