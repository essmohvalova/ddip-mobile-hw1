package main.kotlin.notes

import Identifiable

data class TextNoteModel(
    override val id: String,
    var name: String,
    var text: String
) : Identifiable