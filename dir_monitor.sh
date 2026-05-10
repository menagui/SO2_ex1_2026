#!/usr/bin/env bash


if [[ -z "$MON_DIR" ]]; then
    echo "Erro: MON_DIR não definida" >&2
    exit 1
fi


if [[ ! -d "$MON_DIR" ]]; then
    echo "Erro: diretório não existe" >&2
    exit 1
fi


diretorio_original=$(
    find "$MON_DIR" -mindepth 1 -maxdepth 1 -printf "%f\n" \
    | grep -vE '(~|\.bak|\.old)$' \
    | sort
)

contador_alteracao=0

while true; do

   
    diretorio_atual=$(
        find "$MON_DIR" -mindepth 1 -maxdepth 1 -printf "%f\n" \
        | grep -vE '(~|\.bak|\.old)$' \
        | sort
    )

    
    if [[ "$diretorio_atual" != "$diretorio_original" ]]; then

        ((contador++))

        echo "Alteração detectada: $contador"
        
        diretorio_original="$diretorio_atual"

    fi

    
    sleep 2

done