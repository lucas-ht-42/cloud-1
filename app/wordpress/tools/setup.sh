#!/bin/sh

if [ -f ./wp-config.php ]; then
    echo "WordPress is already installed";
else
    echo "WordPress is not installed, installing...";

    wp core download --locale=en_US;

    wp config create                            \
        --dbhost="$DB_HOST"                     \
        --dbname="$DB_DATABASE"                 \
        --dbuser="$DB_USER"                     \
        --dbpass="$DB_PASSWORD"                 \
        --dbcharset="utf8"                      \
        --dbcollate="utf8_general_ci"           \
        --skip-check;

    wp core install                             \
        --url="$WP_HOSTNAME"                    \
        --title="$WP_TITLE"                     \
        --admin_user="$WP_ROOT_USER"            \
        --admin_password="$WP_ROOT_PASSWORD"    \
        --admin_email="$WP_ROOT_MAIL"           \
        --skip-email;

    wp option update home "$WP_HOSTNAME";
    wp option update siteurl "$WP_HOSTNAME";

    # Install SSL plugins
    if [[ "$WP_HOSTNAME" == "https*" ]]; then
        wp plugin install really-simple-ssl --activate;
        wp rsssl activate_ssl;
    fi

    # Install theme
    wp theme install blocksy --activate;

    # Create user
    wp user create "$WP_USER" "$WP_MAIL" --role=author --user_pass="$WP_PASSWORD";

    echo "WordPress has been installed";
fi;

echo "Starting WordPress...";
exec "$@"
