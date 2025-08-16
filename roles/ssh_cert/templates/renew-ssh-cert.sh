#!/bin/sh
VAULT_ADDR=http://localhost:8100 \
    vault write -field=signed_key ssh_host/sign/hosts \
    cert_type=host \
    public_key=@/etc/ssh/ssh_host_key.pub \
    valid_principals={{ inventory_hostname }} \
    > /etc/ssh/ssh_host_key-cert.pub
