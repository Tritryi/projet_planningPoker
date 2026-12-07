#!/bin/bash
set -e

# Installations php
sudo apt-get update
sudo apt-get install -y curl git unzip php-cli php-xml php-mbstring php-intl php-curl php-zip

# Installation composer
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer

curl -sS https://get.symfony.com/cli/installer | bash
sudo mv ~/.symfony*/bin/symfony /usr/local/bin/symfony
export PATH="$HOME/.config/symfony-cli/bin:$PATH"

cd ../code/
composer install
cp -n .env .env.local