SUPER MARIO 64 - LANGUAGES / IDIOMAS
====================================
(Espanol mas abajo / Spanish below)

ENGLISH
-------
Each language is one text file ending in .json in this folder:
   en.json = English      es.json = Spanish
The first time you start the port, a menu asks which one you want. Your choice is
saved in  roms/ports/sm64/language_set.txt  and the menu does not appear again.

TO CHOOSE AGAIN
Delete this file from the SD card (same place on TreeFrogUI and on X7 Game):
   roms/ports/sm64/language_set.txt

TO ADD A LANGUAGE
1. Make a copy of en.json and name it after the language: pl.json, fr.json, ru.json,
   ja.json, zh-CN.json... Full names work too: polish.json, Polski.json, POLACO.json.
   More than 190 languages are recognized by code or by name. If the name is not
   recognized the file still works: it is shown with the name written in "_language".
2. In "_language" write the name to show in the menu.
3. Translate ONLY the text on the RIGHT side of each line, between the quotes.
   Do not change the left side: the port uses it to find each text.
   Keep the quotes, the colon and the comma at the end of each line.
4. Save as UTF-8, copy it here, delete language_set.txt and start the port.

ASKING AN AI TO DO IT: attach en.json and paste this:
   "Translate the values of this JSON file to <LANGUAGE>. Do not change the keys
   (left side), the order or the symbols. Keep the translations about as short as
   the originals. Set _language to the name of the language. Give me back the
   complete file, valid JSON, UTF-8."

IN THIS PORT
The messages (DIALOG_000...), levels (COURSE_01...) and stars (STAR_01_1...) are found
by number. In en.json they are empty: empty means "the text of your ROM". To translate
them start from es.json. Keep these symbols:
   [A] [B] [Z] [R] [C]^ [C]| [C]< [C]>  buttons     [%]  stars that are missing
   {Yes|No}  the two answers, always at the end
The game breaks the lines of the messages by itself.

ALPHABETS
Latin, Greek and Cyrillic work. Each language can use up to 150 letters that the game
does not have, so Chinese or Japanese (kanji) usually do not fit: the texts that need
more letters stay in English. Do not delete font.bin.

IF IT DOES NOT LOAD
The menu shows the file in red with the line of the mistake (almost always a missing
comma or quote). The log file of the port says it too.


ESPANOL
-------
Cada idioma es un archivo de texto terminado en .json en esta carpeta:
   en.json = ingles       es.json = espanol
La primera vez que abres el port, un menu pregunta cual quieres. Tu eleccion se
guarda en  roms/ports/sm64/language_set.txt  y el menu ya no vuelve a salir.

PARA ELEGIR OTRA VEZ
Borra este archivo de la SD (es el mismo lugar en TreeFrogUI y en X7 Game):
   roms/ports/sm64/language_set.txt

PARA AGREGAR UN IDIOMA
1. Copia en.json (o es.json) y ponle el nombre del idioma: pl.json, fr.json, ru.json,
   ja.json, zh-CN.json... Tambien valen los nombres completos: polaco.json,
   Polski.json, POLISH.json. Reconoce mas de 190 idiomas por codigo o por nombre. Si
   no reconoce el nombre, el archivo funciona igual: sale como diga "_language".
2. En "_language" escribe el nombre que saldra en el menu.
3. Traduce SOLO el texto de la DERECHA de cada renglon, entre las comillas.
   No cambies el de la izquierda: el port lo usa para encontrar cada texto.
   Deja las comillas, los dos puntos y la coma del final.
4. Guardalo como UTF-8, copialo aqui, borra language_set.txt y abre el port.

PARA PEDIRSELO A UNA IA: adjunta en.json y pega esto:
   "Traduce los valores de este archivo JSON al <IDIOMA>. No cambies las claves (lado
   izquierdo), el orden ni los simbolos. Que las traducciones sean mas o menos igual
   de cortas que las originales. En _language pon el nombre del idioma. Devuelveme el
   archivo completo, JSON valido, en UTF-8."

EN ESTE PORT
Los mensajes (DIALOG_000...), los niveles (COURSE_01...) y las estrellas (STAR_01_1...)
van por numero. En en.json estan vacios: vacio quiere decir "el texto de tu ROM". Para
traducirlos parte de es.json. Deja estos simbolos:
   [A] [B] [Z] [R] [C]^ [C]| [C]< [C]>  botones     [%]  estrellas que faltan
   {Si|No}  las dos respuestas, siempre al final
El juego parte solo los renglones de los mensajes.

ALFABETOS
Funcionan el latino, el griego y el cirilico. Cada idioma puede usar hasta 150 letras
que el juego no tiene, asi que el chino o el japones (kanji) casi nunca caben: los
textos a los que les falten letras quedan en ingles. No borres font.bin.

SI NO CARGA
El menu muestra el archivo en rojo con el renglon del error (casi siempre es una coma
o una comilla que falta). El archivo de registro (log) del port tambien lo dice.

font.bin: GNU Unifont, https://unifoundry.com/unifont  (GPL v2 or later with the font
embedding exception).
