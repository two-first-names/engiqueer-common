pid_file        = "./pidfile"
exit_after_auth = false

vault {
  address = "https://vault.engiqueer.net:8200"
}

api_proxy {
   use_auto_auth_token = true
   enforce_consistency = "always"
}

listener "tcp" {
  address     = "127.0.0.1:8100"
  tls_disable = true
}

auto_auth {
  method {
    type = "cert"
    config = {
      client_cert = "/etc/letsencrypt/live/{{ inventory_hostname }}/fullchain.pem"
      client_key  = "/etc/letsencrypt/live/{{ inventory_hostname }}/privkey.pem"
      reload      = true
    }
  }

  sink {
    type = "file"
    config = {
      path = "vault_agent_token"
    }
  }

  enable_reauth_on_new_credentials = true
}
