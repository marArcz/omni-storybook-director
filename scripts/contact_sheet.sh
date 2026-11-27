#!/usr/bin/env bash
set -euo pipefail

if (( $# < 1 || $# > 2 )); then
  printf 'Usage: %s <video> [output.png]\n' "${0##*/}" >&2
  exit 2
fi

for dependency in ffmpeg ffprobe; do
  if ! command -v "$dependency" >/dev/null; then
    printf 'Contact sheets require %s. Install FFmpeg and try again.\n' "$dependency" >&2
    exit 1
  fi
done

video=$1
output=${2:-"$video.contact-sheet.png"}
if [[ ! -f $video || $output != *.png ]]; then
  printf 'Provide a local video file and a .png output path.\n' >&2
  exit 2
fi

if [[ -e $output || -L $output ]]; then
  printf 'Output already exists: %s\n' "$output" >&2
  exit 1
fi

# Resolve relative paths so FFmpeg treats names beginning with a dash as files.
[[ $video = /* ]] || video="$PWD/$video"
[[ $output = /* ]] || output="$PWD/$output"
duration=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$video")
sample_rate=$(LC_ALL=C awk -v duration="$duration" 'BEGIN {
  if (duration !~ /^[0-9]+(\.[0-9]+)?$/ || duration <= 0) exit 1
  printf "%.9f", 12 / duration
}') || { printf 'Cannot determine a positive video duration.\n' >&2; exit 1; }

ffmpeg -hide_banner -loglevel error -nostdin -n -i "$video" -map 0:v:0 \
  -vf "fps=$sample_rate,scale=320:320:force_original_aspect_ratio=decrease,pad=320:320:(ow-iw)/2:(oh-ih)/2,setsar=1,tile=4x3:padding=4:margin=4" \
  -frames:v 1 -f image2 -update 1 "$output"
test -s "$output"
printf '%s\n' "$output"
