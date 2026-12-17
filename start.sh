#!/bin/sh
set -eu
umask 077
printf 'chef-publisher:%s\n' "${CHEF_PASSWORD_HASH:?Missing publisher hash}" > /tmp/chef-htpasswd
printf 'chef-reader:%s\n' "${CHEF_READER_HASH:?Missing reader hash}" >> /tmp/chef-htpasswd
unset CHEF_PASSWORD_HASH CHEF_READER_HASH
exec verdaccio --config /opt/chef/config.yaml --listen "http://0.0.0.0:${PORT:-4873}"
