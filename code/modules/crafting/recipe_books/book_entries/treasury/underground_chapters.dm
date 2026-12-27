/datum/book_entry/treasury_underground
	abstract_type = /datum/book_entry/treasury_underground
	category = "Underground"

/datum/book_entry/treasury_underground/black_market
	name = "01. The Black Market"

/datum/book_entry/treasury_underground/black_market/proc/smuggling_table()
	. = "<table><tr><th>Drug</th><th>Order Pay</th><th>Illegal</th></tr>"
	for(var/path in SMUGGLING_ORDER_MAX_AMOUNTS)
		var/obj/item/reagent_containers/drug = path
		. += "<tr><td>[capitalize(get_smuggled_drug_name(path))]</td><td>[initial(drug.smuggling_value)]m</td><td>[initial(drug.illegal_drug) ? "Yes" : "No"]</td></tr>"
	. += "</table>"

/datum/book_entry/treasury_underground/black_market/inner_book_html(mob/user)
	return {"
		<div>
		<p><b>BLACK MARKET:</b> Merchant letting you down? Stolen 100 cutleries from
		the Keep and have nothing to do with it but sneed? The Black Market is your
		friend! Just walk all the way across Azuria's famously safe Grove and Coast to
		a little island in the northeast, and dump your goods.</p>

		<h3>Brassface & Contraband Vendor</h3>
		<ul>
			<li>The bathhouse's contraband vendor. Locked at roundstart with the
			<code>nightman</code> key, which only the Bathmaster and Bathhouse Attendant
			carry. Anyone else needs the key or a successful lockpick.</li> <li>The
			public version, PURITY, is unlockable and sells only Drugs, Smokes, and
			Cosmetics allowed by the Ordinance. Anything flagged contraband appears on
			BRASSFACE only, and only to the proprietor jobs.</li> <li>Same interface as
			BRASSFACE. The difference is what categories are exposed and whether packs
			flagged as contraband are filtered.</li>
		</ul>

		<h3>Smuggling Orders</h3>
		<ul>
			<li>Smuggling order will cost [SMUGGLING_DEPOSIT_RATE * 100]% of its pay in deposit, which is lost if the order is turned in or seized or failed.</li>
			<li>Each dae, the first [SMUGGLING_QUIET_ORDERS_PER_DAY] finished smuggling orders will not raise threat. Each one after that will raise the threat in its region by [SMUGGLING_THREAT_BANDS] band, and the Steward, Clerk and Duke will be warned by letter.</li>
		</ul>
		[smuggling_table()]

		<h3>The Ordinance</h3>
		<ul>
			<p>The Church of Azuria and the Bathhouse have signed an agreement that the Bathhouse will not sell any items that violate the Ordinance, and that in exchange the Church shall not interfere with the Bathhouse's business, and take it under their protection. The Ordinance's details can be read in the 
			Meister, and can be revoked by either side for any or no reasons. While it is in force, part of the secret Bathhouse Vault's income is remitted to the Church alongside a small portion of sales. The agreement does not prohibit the Church from breaking it or interfering if the Bathhouse does not even bother to hide their violations or outright professes heresy.
			</p>
		</ul>


		<h3>The Bathhouse Tunnel</h3>
		<ul>
			<li>Underground route connecting the bathhouse to the merchant quarter. It is
			used to move contraband and wretches without crossing the public street.</li>
			<li>Bathhouse positions and merchant positions both have access. Patrol roles
			do not.</li>
		</ul>
		</div>
	"}
