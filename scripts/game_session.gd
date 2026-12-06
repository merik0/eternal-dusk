extends Node

## The active battle party is always three unique heroes selected from the six-hero roster.
var selected_heroes: Array[String] = ["kael", "lyra", "soren"]

const HEROES := [
	{"id":"kael","name":"Kael Veyr","title":"Yeminli Muhafız","role":"Savunma","style":"Koruma, savunma ve karşı saldırı"},
	{"id":"lyra","name":"Lyra Venn","title":"Yıldız Arşivcisi","role":"Destek / Büyü","style":"İyileştirme, güçlendirme ve kaynak desteği"},
	{"id":"soren","name":"Soren Ashfall","title":"Alacakaranlık Gezginı","role":"Çevik Saldırı","style":"Hız, açık yakalama ve bozma"},
	{"id":"eira","name":"Eira Solenne","title":"Buz Kehanetçisi","role":"Kontrol","style":"Yavaşlatma ve düşman sırasını bozma"},
	{"id":"dain","name":"Dain Orvek","title":"Demir Vahşi","role":"Ağır Saldırı","style":"Sersemletme baskısı ve güçlü darbeler"},
	{"id":"nym","name":"Nym Aurel","title":"Peçe Bekçisi","role":"Taktik","style":"İşaretleme, yanıltma ve takım komboları"}
]

func set_party(hero_ids: Array[String]) -> bool:
	if hero_ids.size() != 3:
		return false
	var unique_ids: Array[String] = []
	for hero_id in hero_ids:
		if not _is_valid_hero(hero_id) or unique_ids.has(hero_id):
			return false
		unique_ids.append(hero_id)
	selected_heroes = unique_ids
	return true

func _is_valid_hero(hero_id: String) -> bool:
	for hero in HEROES:
		if hero["id"] == hero_id:
			return true
	return false
