/datum/component/heretic_blood
	var/marques = 0
	var/recipient_name

/datum/component/heretic_blood/Initialize(_marques, _recipient_name)
	if(!isliving(parent) || _marques <= 0 || !_recipient_name)
		return COMPONENT_INCOMPATIBLE
	marques = _marques
	recipient_name = _recipient_name

/datum/component/heretic_blood/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_death))

/datum/component/heretic_blood/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_LIVING_DEATH)

/datum/component/heretic_blood/proc/on_death(datum/source, gibbed)
	SIGNAL_HANDLER
	var/mob/living/heretic = parent
	INVOKE_ASYNC(src, PROC_REF(mail_marques), heretic.real_name)
	qdel(src)

/datum/component/heretic_blood/proc/mail_marques(heretic_name)
	var/obj/item/smallDelivery/package = new
	var/left = marques
	while(left > 0)
		var/stack = min(left, 20)
		new /obj/item/roguecoin/inqcoin(package, stack)
		left -= stack
	if(!deliver_mail(package, recipient_name, "Otava", "purge heretic blood"))
		qdel(package)
		return
	record_round_statistic(STATS_MARQUES_MADE, marques)
	var/mob/living/carbon/human/recipient = find_mail_human(recipient_name)
	if(recipient)
		to_chat(recipient, span_notice("[marques] marques have been mailed to you for the death of [heretic_name]."))
