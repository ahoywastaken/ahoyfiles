#!/bin/sh
# usage: vol.sh <change> <app names...>
export LC_ALL=C.UTF-8
change=$1; shift

streams() {
  pactl -f json list sink-inputs | jq -r '
    ($ARGS.positional | map(select(. != "") | ascii_downcase)) as $want
    | .[] | . as $s
    | [.properties["application.name"], .properties["application.process.binary"]]
    | map(select(. != null) | split("/") | last | ascii_downcase) as $have
    | select(any($want[]; . as $w
        | any($have[]; . != "" and (contains($w) or (. as $h | $w | contains($h))))))
    | "\($s.index) \([$s.volume[].value_percent][0] | rtrimstr("%"))"
  ' --args "$@"
}

if [ "$change" -ne 0 ]; then
  streams "$@" | while read -r id vol; do
    new=$((vol + change))
    [ "$new" -gt 100 ] && new=100
    [ "$new" -lt 0 ] && new=0
    pactl set-sink-input-volume "$id" "$new%"
  done
fi

streams "$@" | awk 'NR==1 {print $2; found=1} END {exit !found}'