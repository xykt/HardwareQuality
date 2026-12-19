#!/bin/bash
# Load definitions only. Never run benchmarks or send a real upload.
set -e
cd "$(dirname "$0")/.."
source <(sed '/^adaptoslocale$/,$d' hardware.sh)
NODEIMAGE_API_KEY=env-test
get_opts -F || :
[[ $ERRORcode == 0 && $NODEIMAGE_API_KEY == env-test ]]
get_opts -k cli-test -E || :
[[ $ERRORcode == 0 && $NODEIMAGE_API_KEY == cli-test && $YY == en ]]
get_opts --nodeimage-api-key long-test -F || :
[[ $ERRORcode == 0 && $NODEIMAGE_API_KEY == long-test && $mode_fast == 1 ]]

for lang in cn en; do
    YY=$lang
    set_language || :
    header=$(show_head)
    [[ $header == *'bash <(curl -Ls https://hw.z1rconium.org)'* ]]
    [[ $header != *long-test* && $shelp != *long-test* ]]
done

curl(){
    local header
    read -r header
    [[ $header == 'X-API-Key: long-test' && $* != *long-test* ]] || return 1
    local image="${!#}"
    [[ -s ${image#image=@} ]] || return 1
    echo '{"data":{"url":"https://example.org/test.png"}}'
}
[[ $(upload_report_image "$header") == https://example.org/test.png ]]

for value in '' -F $'bad\nheader'; do
    ERRORcode=0
    get_opts -k "$value" || :
    [[ $ERRORcode == 1 && $NODEIMAGE_API_KEY == long-test ]]
done
ERRORcode=0
get_opts --nodeimage-api-key || :
[[ $ERRORcode == 1 ]]
