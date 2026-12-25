# Las reglas

Las cuentas, tal como las hace el programa. *azar(a, b)* es un número cualquiera entre los dos.

## Los golpes

| | |
|---|---|
| **Aciertas** si | azar(1, 100) no pasa de tu agilidad + 50 |
| **Quitas** | azar(2, fuerza + 8 × número del arma) |
| Con cañones o láser | azar(1, 10 × transporte) + 30, a tres casillas; aciertas 80 de cada 100 |
| **Te aciertan** en el mundo si | azar(1, 255) es menor que 200 − aguante/2 − 8 × armadura |
| Te aciertan en la mazmorra si | azar(1, 255) es mayor que 56 + 8 × armadura + aguante/2 |
| Tu nivel | experiencia/1.000 + 1 |

La experiencia y el dinero no pasan de 9.999.

## Las armas

| | Arma | En pantalla | Alcance |
|---|---|---|---|
| 0 | brazos (sin arma) | うで | 1 |
| 1 | daga | ダガー | 1 |
| 2 | maza | メイス | 1 |
| 3 | hacha | アックス | 1 |
| 4 | cuerda y clavos | ロープ&amp;スパイクス | no golpea |
| 5 | espada | ソード | 1 |
| 6 | mandoble | グレートソード | 1 |
| 7 | arco y flechas | ボウ&amp;アロー | 3 |
| 8 | amuleto | アミュレット | no golpea |
| 9 | varita | ワンド | no golpea |
| 10 | bastón | スタッフ | no golpea |
| 11 | triángulo | トライアングル | 1 |
| 12 | pistola | ピストル | 3 |
| 13 | espada de luz | ライトソード | 1 |
| 14 | fáser | フェザー | 3 |
| 15 | bláster | ブラスター | 3 |

El número manda en todo: cuanto más alto, más daño y más caro.

## Las armaduras

Piel, cuero, malla, placas, traje espacial y traje reflectante, del 0 al 5.

## Los precios

*n* es el número de lo que compras.

| | Comprar | Vender |
|---|---|---|
| Arma | (255 − inteligencia) × n² / 256 + 5 | (carisma + 40) × n² / 256 + 1 |
| Armadura | (200 − inteligencia) / 4 × n | carisma / 4 × n |
| Hechizo | (200 − sabiduría) / 32 × n | |
| Transporte | (200 − inteligencia) / 5 × n² | |
| 10 raciones | 5 − inteligencia / 20 | |

Los transportes, por orden: caballo 1, carro 2, balsa 3, fragata 4, aeromóvil 5 y lanzadera 6.

## Los hechizos

| Hechizo | Qué hace |
|---|---|
| Prayer (rezo) | quita un monstruo de en medio, a veces; o sube a 15 la vida o la comida |
| Open (abrir) | abre un ataúd |
| Unlock (descerrajar) | abre un cofre |
| Magic Missile (proyectil mágico) | un proyectil: hasta tu inteligencia en daño |
| Steal (robar) | **nada**, y no se vende |
| Ladder Down (escalera abajo) | hace una escalera que baja |
| Ladder Up (escalera arriba) | hace una escalera que sube |
| Blink (traslado) | te lleva a otra casilla |
| Create (crear) | pone un campo de fuerza |
| Destroy (destruir) | lo quita |
| Kill (matar) | mata. **Menos a Mondain** |

A un clérigo no le fallan. A los demás, si azar(1, 100) llega a su sabiduría + 50. El Magic Missile quita 1,5 veces más con el amuleto, el doble con la varita y el triple con el bastón o el triángulo.

## Robar

Te pillan si azar(1, 255) es menor que 77; siendo ladrón, 38. Lo que sacas es una de las quince armas, una de las cinco armaduras, todas con la misma probabilidad, o de 2 a 31 raciones.

## Las mazmorras

| | |
|---|---|
| Experiencia | azar(2, piso² + 10) |
| Dinero | azar(2, 3 × piso + número del monstruo + 10) |
| Trampas | saltan si azar(1, 75) pasa de tu agilidad, y quitan lo que diga el piso |

*Leídas en el programa. Las demás páginas dicen lo que hemos visto pasar.*
