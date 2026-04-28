#!/usr/bin/env sh
SRCFILE="zertifikate_teil_1.adoc"

bundle exec asciidoctor-revealjs $SRCFILE
python -m http.server >/dev/null 2>&1 &

# MacOS
fswatch -o $SRCFILE | xargs -n1 -I{} bundle exec asciidoctor-revealjs $SRCFILE

# firefox:
# http://localhost:8000/zertifikate_teil_1.html

#https://stackoverflow.com/questions/1515730/is-there-a-command-like-watch-or-inotifywait-on-the-mac