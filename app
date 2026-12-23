def add_tag():
    if list_notes.selectedItems():
        key = list_notes.selectedItems()[0].text()
        tag = field_tag.text()
        if not tag in notes[key]["etiquetas"]:
            notes[key]["etiquetas"].append(tag)
            list_tags.addItem(tag)
            field_tag.clear()
        with open("notes_data.json", "w") as file:
            json.dump(notes, file, sort_keys=True, ensure_ascii=False)
        print(notes)
    else:
        print("¡La nota para añadir una etiqueta no está seleccionada!


def del_tag():
    if list_tags.selectedItems():
        key = list_notes.selectedItems()[0].text()
        tag = list_tags.selectedItems()[0].text()
        notes[key]["etiquetas"].remove(tag)
        list_tags.clear()
        list_tags.addItems(notes[key]["etiquetas"])
        with open("notes_data.json", "w") as file:
            json.dump(notes, file, sort_keys=True, ensure_ascii=False)
    else:
        print("¡La etiqueta a ser eliminada no está seleccionada!")


def search_tag():
    print(button_tag_search.text())
    tag = field_tag.text()
    if button_tag_search.text() == "Buscar notas por etiqueta" and tag:
        print(tag)
        notes_filtered = {} #las notas con la etiqueta resaltada estarán aquí
        for note in notes:
            if tag in notes[note]["etiquetas"]: 
                notes_filtered[note]=notes[note]
        button_tag_search.setText("Restablecer búsqueda")
        list_notes.clear()
        list_tags.clear()
        list_notes.addItems(notes_filtered)
        print(button_tag_search.text())
    elif button_tag_search.text() == "Restablecer búsqueda":
        field_tag.clear()
        list_notes.clear()
        list_tags.clear()
        list_notes.addItems(notes)
        button_tag_search.setText("Buscar notas por etiqueta")
        print(button_tag_search.text())
    else:
        pass
    
