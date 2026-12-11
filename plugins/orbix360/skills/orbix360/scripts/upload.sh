#!/bin/sh
# Sends one file to Orbix360 for an upload tool of the Orbix360 connector (create_photo_upload,
# create_walk_photo_upload, create_walk_import_upload, create_page_picture_upload,
# create_html_page_file_upload, create_tour_sound_upload, create_project_plan_upload,
# create_element_file_upload).
#
#   sh scripts/upload.sh <file> <token> <content type>
#
# <token> is the answer's upload.headers["X-Orbix-Upload"] and <content type> its
# upload.headers["Content-Type"]. The file goes only to https://orbix360.com/api/agentUploads/file,
# in parts; the script first asks how much the server already holds, so running it again after an
# interruption continues the upload. It prints "done" when the file is complete. POSIX sh with
# curl, dd, wc and tr; nothing else.

u='https://orbix360.com/api/agentUploads/file'
unit=262144
blocks=16
part=$((unit * blocks))

[ "$#" -eq 3 ] || { echo 'usage: sh upload.sh <file> <token> <content type>' >&2; exit 2; }
f=${1}
token=${2}
type=${3}
case "$token" in
	o360_uf_*) ;;
	*) echo 'upload: the token must be the X-Orbix-Upload value of the upload tool answer' >&2; exit 2 ;;
esac
case "$token" in
	*[!A-Za-z0-9_-]*) echo 'upload: the token holds characters a token never has' >&2; exit 2 ;;
esac
case "$type" in
	*/*) ;;
	*) echo 'upload: the content type must be the Content-Type value of the upload tool answer' >&2; exit 2 ;;
esac
case "$type" in
	*[!A-Za-z0-9/.+-]*) echo 'upload: the content type holds characters a content type never has' >&2; exit 2 ;;
esac
k="X-Orbix-Upload: $token"
t="Content-Type: $type"

[ -r "$f" ] || { echo "upload: cannot read $f" >&2; exit 1; }
s=$(wc -c < "$f" | tr -d ' ')

# Fails when the answer is neither a number nor "done" (a proxy's own page, say).
check () {
	case "$o" in
		done) ;;
		''|*[!0-9]*) echo 'upload: unexpected answer' >&2; exit 1 ;;
	esac
}

# Where the upload stands (0 for a new one).
o=$(curl -fsS -X PUT -H "$k" -H "$t" -H "Content-Range: bytes */$s" --data-binary '' "$u") || exit 1
check
while [ "$o" != done ] && [ "$o" -lt "$s" ]; do
	p=$o
	e=$((o + part))
	[ "$e" -gt "$s" ] && e=$s
	o=$(dd if="$f" bs=$unit skip=$((o / unit)) count=$blocks 2>/dev/null | curl -fsS -X PUT -H "$k" -H "$t" -H "Content-Range: bytes $o-$((e - 1))/$s" --data-binary @- "$u") || exit 1
	check
	[ "$o" = "$p" ] && { echo 'upload: no progress' >&2; exit 1; }
done
echo done
