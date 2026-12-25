"""El juego de letras del MSX japones: de los bytes del juego a texto."""
ALTO = {0x86: "を", 0x87: "ぁ", 0x88: "ぃ", 0x89: "ぅ", 0x8A: "ぇ", 0x8B: "ぉ", 0x8C: "ゃ", 0x8D: "ゅ", 0x8E: "ょ", 0x8F: "っ", 0xA0: "　"}
ALTO.update({0x90: "ー"})
ALTO.update({0x91 + i: c for i, c in enumerate("あいうえおかきくけこさしすせそ")})
ALTO.update({0xE0 + i: c for i, c in enumerate("たちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわん")})
ALTO.update({0xA1 + i: c for i, c in enumerate("。「」、・ヲァィゥェォャュョッーアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワン゛゜")})
JUNTA = {}
for _b, _d in (("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホ", "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボ"),):
    JUNTA.update({(a, "゛"): c for a, c in zip(_b, _d)})
JUNTA.update({(a, "゜"): c for a, c in zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ")})
JUNTA[("ウ", "゛")] = "ヴ"


def lee(b):
    """Bytes a texto; junta el dakuten con su letra. Los codigos de control salen como <0A>."""
    out = []
    for x in b:
        c = chr(x) if 0x20 <= x < 0x7F else ALTO.get(x, "<%02X>" % x)
        if out and (out[-1], c) in JUNTA:
            out[-1] = JUNTA[(out[-1], c)]
        else:
            out.append(c)
    return "".join(out)
