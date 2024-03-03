#!/bin/bash

if [ "$EUID" -ne 0 ]
    then echo "Please run as root or use sudo"
    exit 1
fi

check_domain_certificate() {
    local domain=$1

    if [ -d "/etc/letsencrypt/live/$domain" ]; then
        echo "Error: A certificate already exists for $domain."
        exit 1
    fi
}

generate_cert() {
    local domain=$1

    shift
    local subdomains=$@

    domain_args="-d $domain"
    for subdomain in $subdomains; do
        domain_args="$domain_args -d $subdomain.$domain"
    done

    sudo certbot certonly                                   \
        --dns-ovh                                           \
        --dns-ovh-credentials ~/.secrets/certbot/ovh.ini    \
        $domain_args                                        \
        --register-unsafely-without-email
}

domain=$1

if [ -z "$domain" ]; then
    echo "Error: No domain provided."
    echo "Usage: $0 <domain> [subdomain...]"
    exit 1
fi

check_domain_certificate $domain
echo $@
generate_cert $@
