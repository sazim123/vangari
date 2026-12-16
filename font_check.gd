extends CanvasLayer

func _ready():
    # Test Bengali conjuncts that must render correctly
    var conjuncts = [
        "ক্ষ",  # ksh joint - consonant + sh+ya
        "জ্ঞ",  # jnya joint - consonant + ny+ya
        "ত্র",  # tr joint - consonant + t+t
        "কলা",  # kola - general Bengali text
        "মন্দির",  # mandir - general Bengali text
        "পোষাক",  # poshak - general Bengali text
    ]

    var title = RichTextLabel.new()
    title.anchor_sides = Control.ANCHOR_TOP_LEFT
    title.position = Vector2(10, 10)
    title.max_lines = 3
    title.text = "<b>বাংলা লিপি চেক (Bengali Script Check)</b>\n\nনিচে যুক্তাক্ষর এবং বাংলা শব্দ দেখানessione:"
    add_child(title)

    var container = VBoxContainer.new()
    container.anchor_sides = Control.ANCHOR_BOTTOM_LEFT
    container.separation = 8
    container.position = Vector2(10, 50)
    add_child(container)

    for i, text in enumerate(conjuncts):
        var lbl = RichTextLabel.new()
        lbl.text = text
        lbl.font_size_override = 32
        lbl.selectable = false
        container.add_child(lbl)

    # Also test some full words
    var words = ["নouri", "বাংলা", "দৌলতপুর", "হospital", "চাড়া"]
    for i, word in enumerate(words):
        var lbl2 = RichTextLabel.new()
        lbl2.text = word
        lbl2.font_size_override = 32
        lbl2.selectable = false
        container.add_child(lbl2)
