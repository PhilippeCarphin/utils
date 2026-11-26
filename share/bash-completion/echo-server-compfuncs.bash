#!/usr/bin/env bash

declare -gA _echo_server_hosts=(
    ["0.0.0.0"]="Accept outside connections"
    [localhost]="Accept only local connections"
    [127.0.0.1]="Accept only local connections"
)
_echo_server_compinfo(){
    printf "\necho-server COMPINFO: %s\n%s%s" "$*" "${PS1@P}" "${COMP_LINE}"
}

_echo_server_port_values(){
    _echo_server_compinfo "Ports need to be above 1000 if we are not root"
}

_echo_server_host_values(){
    COMPREPLY=($(compgen -W "${!_echo_server_hosts[@]}" -- "${cur}"))
    _echo_server_add_descriptions_by_ref _echo_server_hosts
}

_echo_server_forward_values(){
    : TODO
}

_echo_server_allowed_origins_values(){
    : TODO
}

_echo_server_cert_values(){
    : TODO
}

_echo_server_key_values(){
    : TODO
}
