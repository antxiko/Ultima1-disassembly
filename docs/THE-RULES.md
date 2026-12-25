# The rules

The sums, just as the program does them. *random(a, b)* is any number between the two.

## The blows

| | |
|---|---|
| **You hit** if | random(1, 100) is no more than your agility + 50 |
| **You take off** | random(2, strength + 8 × weapon number) |
| With cannons or laser | random(1, 10 × transport) + 30, at three squares; you hit 80 in 100 |
| **They hit you** in the world if | random(1, 255) is less than 200 − stamina/2 − 8 × armour |
| They hit you in the dungeon if | random(1, 255) is more than 56 + 8 × armour + stamina/2 |
| Your level | experience/1,000 + 1 |

Experience and money do not go over 9,999.

## The weapons

| | Weapon | On screen | Range |
|---|---|---|---|
| 0 | arms (no weapon) | うで | 1 |
| 1 | dagger | ダガー | 1 |
| 2 | mace | メイス | 1 |
| 3 | axe | アックス | 1 |
| 4 | rope & spikes | ロープ&amp;スパイクス | does not hit |
| 5 | sword | ソード | 1 |
| 6 | great sword | グレートソード | 1 |
| 7 | bow & arrows | ボウ&amp;アロー | 3 |
| 8 | amulet | アミュレット | does not hit |
| 9 | wand | ワンド | does not hit |
| 10 | staff | スタッフ | does not hit |
| 11 | triangle | トライアングル | 1 |
| 12 | pistol | ピストル | 3 |
| 13 | light sword | ライトソード | 1 |
| 14 | phazor | フェザー | 3 |
| 15 | blaster | ブラスター | 3 |

The number rules everything: the higher, the more damage and the dearer.

## The armour

Skin, leather, chain, plate, vacuum suit and reflect suit, from 0 to 5.

## The prices

*n* is the number of what you buy.

| | Buying | Selling |
|---|---|---|
| Weapon | (255 − intelligence) × n² / 256 + 5 | (charisma + 40) × n² / 256 + 1 |
| Armour | (200 − intelligence) / 4 × n | charisma / 4 × n |
| Spell | (200 − wisdom) / 32 × n | |
| Transport | (200 − intelligence) / 5 × n² | |
| 10 rations | 5 − intelligence / 20 | |

The transports, in order: horse 1, cart 2, raft 3, frigate 4, aircar 5 and shuttle 6.

## The spells

| Spell | What it does |
|---|---|
| Prayer | sometimes removes a monster; or brings life or food up to 15 |
| Open | opens a coffin |
| Unlock | opens a chest |
| Magic Missile | a missile: up to your intelligence in damage |
| Steal | **nothing**, and it is not sold |
| Ladder Down | makes a ladder down |
| Ladder Up | makes a ladder up |
| Blink | takes you to another square |
| Create | makes a force field |
| Destroy | removes one |
| Kill | kills. **Except Mondain** |

A cleric's do not fail. The others' do, if random(1, 100) reaches their wisdom + 50. Magic Missile takes off 1.5 times more with the amulet, twice with the wand and three times with the staff or the triangle.

## Stealing

You get caught if random(1, 255) is less than 77; being a thief, 38. What you get is one of the fifteen weapons, one of the five armours, all with the same odds, or from 2 to 31 rations.

## The dungeons

| | |
|---|---|
| Experience | random(2, floor² + 10) |
| Money | random(2, 3 × floor + monster number + 10) |
| Traps | go off if random(1, 75) is more than your agility, and take off as much as the floor says |

*Read in the program. The other pages say what we have seen happen.*
