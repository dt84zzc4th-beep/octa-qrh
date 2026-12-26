# DIY kuchařka výroby (`octa-qrh` — Pilíř 4)

[English version](DIY-ASSEMBLY-COOKBOOK.md)

Tento návod promění digitální soubory z `octa-qrh` ve fyzický, odolný oktagonální pořadač do racku, zapečetěnou rodinnou obálku Break-Glass a ověřené obnovovací USB-A bez jediného tajemství.

---

## 1. Kompletní seznam materiálu (BOM) a nářadí

| Položka | Doporučená specifikace | Účel |
| :--- | :--- | :--- |
| Papír (příručky) | A5 (148 × 210 mm), 100–120 g/m² matný bílý | Admin QRH a Rodinný průvodce (neprosvítá) |
| Papír (obálka) | A4 (210 × 297 mm), 120–160 g/m² matný | Oboustranná Break-Glass obálka |
| Papír (kartička) | A4, 160–200 g/m² tvrdší karton | Vystřihovací Break-Glass karty 1 a 2 |
| Vnitřní vložka | Černý karton (≥200 g/m²) nebo alobal | Extra neprůhlednost uvnitř obálky |
| Laminovací fólie | A5 (154 × 216 mm), 80–125 µm **matná** | Proti odleskům, vlhkosti a opotřebení |
| Kroužky / vazba | 2× kovový otevírací kroužek (25–35 mm) nebo knihařské šrouby | Vazba ISO 838 (rozteč 80 mm) |
| Archivní pero | Voděodolný pigmentový liner (např. Micron 01/03) | Ruční vyplnění karet (nebledne, nemaže se) |
| Pečeť | Průhledná lepicí páska nebo destrukční samolepka | Zapečetění přes podpis na chlopni |
| USB-A disk | Značková 16–64 GB flashka (FAT32/exFAT) | Doplňkové offline médium bez tajemství |
| Filament pro 3D | PETG (doporučeno k teplým serverům) nebo PLA+ | Všech 6 dílů z `hardware-3d/` |
| Nářadí | Řezací podložka, ostrý skalpel, ocelové pravítko, děrovačka ISO 838, laminátor, silná LED baterka | Řezání, děrování, laminace a testování |

> **Pravidlo nula tajemství:** Skutečná hesla, privátní klíče ani záložní kódy nikdy netiskněte na tiskárně (řada tiskáren ukládá úlohy do paměti). Vytiskněte prázdné karty a vyplňujte je **výhradně ručně offline**.

---

## 2. Kalibrace tisku a oboustranný tisk

1. Tiskněte **vždy na `100 %` / „Skutečná velikost“** (nikdy „Přizpůsobit stránce“).
2. Na zkušebním výtisku změřte délku jedné odvěsny zkoseného rohu: musí být přesně **`20,0 mm`**.
3. **Směr otáčení při oboustranném tisku:**
   - A5 Admin QRH a Rodinný průvodce → **Otočit po delší hraně**.
   - A4 Break-Glass obálka → **Otočit po delší hraně** (horizontální symetrie zajistí, že anti-prosvítací rastr přesně kryje obě stěny kapsy).
4. **Laser vs. inkoust:** Barevný laser je rovnou odolný vůči vlhkosti. U inkoustové tiskárny použijte **pigmentový inkoust** a nechte listy 30 minut schnout před laminací.

---

## 3. Předřez rohů, laminace proti kroucení a finální ořez

> **Klíčové pořadí pro vodotěsný okraj:** Vždy **nejprve předřežte rohy samotného papíru na `20,0 mm` PŘED laminací**, pak list zalaminujte a teprve nakonec ořízněte vnější fólii na **`23,0 mm`**. Řezání obdélníkového zalaminovaného papíru rovnou na `23,0 mm` by prořízlo roh papíru a zničilo zatavený okraj!

### Krok A — Předřez rohů papíru (`20,0 mm`)
1. Do skalpelu nasaďte **novou ostrou čepel** (tupá čepel trhá papír i fólii).
2. Položte roh nelaminovaného listu A5 naplocho na řezací podložku. Překlopte **`01_corner_cut_jig`** (`lamination_offset = 0.0`, přesně `20,0 mm`) vzhůru nohama na roh tak, aby 2,2 mm vnější lem těsně objal obě hrany papíru.
3. Přitlačte na plochý úchop a veďte dva lehké tahy nožem podél 8 mm šikmého vodítka. Opakujte pro všechny 4 rohy.

### Krok B — Laminace proti kroucení (anti-curl protokol)
1. **Plné nahřátí:** Po rozsvícení kontrolky „Ready“ počkejte ještě 5 minut, ať se válce stabilizují.
2. **Středění přes `06_lamination_template`:** Vložte A5 fólii do vnějšího vybrání a předřezaný papír do vnitřního rámečku — získáte rovnoměrný **~3 mm zavařený okraj** kolem dokola.
3. **Zavařeným okrajem napřed:** Vždy vkládejte fólii rovně uzavřenou hranou napřed, nikdy bokem ani otevřeným koncem.
4. **Druhý průchod (volitelně):** U 125 µm fólií nebo tmavých ploch laseru pomůže druhý průchod proti „mléčným“ bublinkám.
5. **Chlazení pod zátěží (klíčové!):** Jakmile list vyjede z laminátoru, položte ho **horký na rovnou plochu pod těžkou knihu nebo skleněnou desku na 3–5 minut**, dokud zcela nevychladne.

## 4. Finální ořez rohů fólie (`23,0 mm` zatavený okraj)

1. Vyexportujte a vytiskněte druhou šablonu **`01_corner_cut_jig`** s parametrem `lamination_offset = 3.0` (`23,0 mm`).
2. Překlopte ji přes zalaminovaný roh a dvěma lehkými tahy odstřihněte přebytečný trojúhelník fólie. Zůstane rovnoměrný **~2,1 mm vodotěsný zatavený okraj** kolem papíru i podél 45° zkosení!
3. Volitelně: Ostré růžky fólie lehce srazte jemným smirkem (zrnitost 400).

---

## 5. Děrování a hřbetová vazba

1. Zarovnejte vytištěné čárkované terčíky (`y = 65 mm` a `145 mm`, **rozteč ISO 838 = 80 mm**) přesně na děrovačku — nebo je předznačte otvory v **`06_lamination_template`**.
2. Zalaminované listy děrujte po 1–2 kusech a průběžně vysypávejte zásobník děrovačky.
3. Na přední a zadní stranu svazku přidejte:
   - **`02_spine_plate_smooth`** (nízký hladký profil), **NEBO**
   - **`03_spine_plate_armored`** (pancéřovaná žebrovaná výztuha + pole pro 12 mm termotiskový štítek).
4. Navlékněte 2× kovový knihařský kroužek (25–35 mm) nebo knihařské šrouby. Vyzkoušejte, že listy hladce přetáčejí bez zadrhávání.

---

## 6. 3D tisk a upevnění k racku

Podrobnosti nastavení sliceru najdete v [`../hardware-3d/README.cs.md`](../hardware-3d/README.cs.md).

1. V blízkosti teplých serverů tiskněte z **PETG** (PLA může u teplého výfuku měknout už kolem 55 °C).
2. **`04_wall_mount_holster`** připevněte svisle 4× šroubem M4 se zápustnou hlavou **nebo** silnými stahovacími páskami přes boční otvory přímo na rám racku.
3. Do kroužků pořadače nacvakněte **`05_security_key_caddy`** pro vaše **USB-A bez tajemství** a případný FIDO2 klíč. Při přenášení je můžete zajistit malou silikonovou gumičkou.
   - **Bezpečnostní poznámka:** Nikdy nenechávejte svůj *jediný* FIDO2 klíč ve stejné místnosti jako běžící trezor hesel — záložní klíč držte odděleně v trezoru nebo mimo dům.

---

## 7. Složení obálky Break-Glass a povinný test baterkou

1. Vytiskněte `octa-qrh-envelope-cs.pdf` oboustranně (po delší hraně) a `octa-qrh-codecard-cs.pdf` jednostranně.
2. Vystřihněte podél **plných** vnějších čar a narýhujte **čárkované** ohyby tupou hranou nože podle pravítka.
3. Break-Glass karty 1 a 2 vyplňte **ručně** archivním perem mimo dosah kamer. Zkontrolujte čitelnost podle legendy znaků (`Ø / O / 1 / I / ℓ / Ƶ / 2`) a heslo do trezoru před zapečetěním reálně vyzkoušejte.
4. Karty složte **textem dovnitř** (volitelně je vložte do přeloženého černého kartonu ≥200 g/m² nebo alobalu).
5. **Povinný test prosvícení baterkou (ve tmě):**
   - Zhasněte všechna světla v místnosti.
   - Vložte složenou kartičku do ještě nezalepené obálky.
   - Přiložte nejsilnější LED svítilnu telefonu těsně z **obou stran**.
   - **PROŠLO:** Žádná silueta, čára ani obrys znaků není vidět.
   - **NEPROŠLO:** Vložte černý karton navíc a test opakujte do naprosté neprůhlednosti.
6. Pevně zalepte boční chlopně (30 s přitlačte), zavřete horní chlopeň, **podepište se s datem přímo přes hranu spoje** a podpis přelepte průhlednou lepicí páskou nebo destrukční pečetí.
7. Uložte do ohnivzdorného trezoru. Jednou za 12 měsíců zkontrolujte neporušenost pečeti.

---

## 8. Příprava USB-A disku bez tajemství

1. Naformátujte čistý USB-A disk jako **exFAT** nebo **FAT32** se jmenovkou `OCTA-QRH-USB-A`.
2. Vygenerujte strukturu přímo na připojený disk:
   ```sh
   python3 tools/generate_usb_a.py --output /cesta/k/usb --lang both --label OCTA-QRH-USB-A
   ```
3. Do `01_MANUALS_PDF/` nahrajte zkompilovaná PDF a do `03_PUBLIC_KEYS_ONLY/` **pouze veřejné** klíče (`*.pub`). Poté obnovte `99_CHECKSUMS/SHA256SUMS.txt` z repa `octa-qrh`:
   ```sh
   python3 tools/generate_usb_a.py --output /cesta/k/usb --refresh
   ```
4. Před zasunutím do `05_security_key_caddy` ověřte čistotu i integritu:
   ```sh
   python3 tools/generate_usb_a.py --output /cesta/k/usb --verify
   ```

---

**Licence:** CC BY-SA 4.0 ([`../LICENSE-CONTENT`](../LICENSE-CONTENT)).
