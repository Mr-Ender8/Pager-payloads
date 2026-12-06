NAUTILUS_PASSWORD_KEY="nautilus_password"

get_nautilus_password() {
    PAYLOAD_GET_CONFIG nautilus "$NAUTILUS_PASSWORD_KEY" 2>/dev/null
}

prompt_nautilus_password() {
    local saved_password
    local password
    local choice

    saved_password=$(get_nautilus_password)

    if [ -z "$saved_password" ]; then
        while true; do
            password=$(TEXT_PICKER "Enter Nautilus password" "")
            password=$(printf '%s' "$password" | tr -d '\r\n')

            if [ -n "$password" ]; then
                PAYLOAD_SET_CONFIG nautilus "$NAUTILUS_PASSWORD_KEY" "$password" 2>/dev/null
                NAUTILUS_PASSWORD="$password"
                export NAUTILUS_PASSWORD
                LOG "green" "Password saved"
                return 0
            fi

            LOG "red" "Password cannot be empty"
        done
    fi

    choice=$(CONFIRMATION_DIALOG "Use saved Nautilus password?")

    if [ "$choice" = "1" ] || [ "$choice" = "true" ]; then
        NAUTILUS_PASSWORD="$saved_password"
        export NAUTILUS_PASSWORD
        LOG "cyan" "Using saved password"
        return 0
    fi

    while true; do
        password=$(TEXT_PICKER "Enter new Nautilus password" "")
        password=$(printf '%s' "$password" | tr -d '\r\n')

        if [ -n "$password" ]; then
            PAYLOAD_SET_CONFIG nautilus "$NAUTILUS_PASSWORD_KEY" "$password" 2>/dev/null
            NAUTILUS_PASSWORD="$password"
            export NAUTILUS_PASSWORD
            LOG "green" "Password updated"
            return 0
        fi

        LOG "red" "Password cannot be empty"
    done
}
