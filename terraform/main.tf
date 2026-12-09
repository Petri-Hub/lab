module "tailscale" {
  source = "./tailscale"

  ports = {
    ytdlp           = var.infra_ytdlp_port
    kamiyomu        = var.infra_kamiyomu_port
    kavita          = var.infra_kavita_port
    ssh             = var.infra_ssh_port
    gatus           = var.infra_gatus_port
    filebrowser     = var.infra_filebrowser_port
    btop            = var.infra_btop_port
    prometheus      = var.infra_prometheus_port
    upsnap          = var.infra_upsnap_port
    hermes          = var.infra_hermes_dashboard_port
    esphome         = var.infra_esphome_port
    assistant_admin = var.infra_assistant_admin_port
    homeassistant   = var.infra_homeassistant_port
    wakapi          = var.infra_wakapi_port
    ai_memory       = var.infra_ai_memory_port
    palworld        = var.infra_palworld_game_port
    satisfactory = {
      game      = var.infra_satisfactory_game_port
      messaging = var.infra_satisfactory_messaging_port
    }
    teamspeak = {
      voice         = var.infra_teamspeak_voice_port
      file_transfer = var.infra_teamspeak_file_transfer_port
      query_http    = var.infra_teamspeak_query_http_port
    }
    dst = {
      master  = var.infra_dst_master_port
      caves   = var.infra_dst_caves_port
      steam_1 = var.infra_dst_steam_port_1
      steam_2 = var.infra_dst_steam_port_2
    }
  }

  devices = {
    lab              = var.tailscale_lab_device_name
    monstrao_linux   = var.tailscale_monstrao_linux_device_name
    monstrao_windows = var.tailscale_monstrao_windows_device_name
    barbara          = var.tailscale_barbara_device_name
    iphone           = var.tailscale_iphone_device_name
    redmi            = var.tailscale_redmi_device_name
  }

  providers = {
    tailscale = tailscale
  }
}

module "cloudflare" {
  source = "./cloudflare"

  cloudflare_account_id = var.cloudflare_account_id
  cloudflare_zone_id    = var.cloudflare_zone_id
  cloudflare_api_token  = var.cloudflare_api_token

  domain            = var.infra_domain_url
  authorized_emails = var.infra_authorized_emails

  services = [
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_gatus_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
      public  = true
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_ytdlp_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_kamiyomu_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_kavita_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_btop_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_moonlight_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_upsnap_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
    },
    {
      domain       = var.infra_domain_url
      name         = "${var.infra_wakapi_subdomain_url}.${var.infra_domain_url}"
      service      = "http://nginx:80"
      bypass_paths = ["/api"]
    },
    {
      domain       = var.infra_domain_url
      name         = "${var.infra_ai_memory_subdomain_url}.${var.infra_domain_url}"
      service      = "http://nginx:80"
      bypass_paths = ["/mcp", "/hook", "/handoff"]
    },
    {
      domain  = var.infra_domain_url
      name    = "${var.infra_lemon_pairing_subdomain_url}.${var.infra_domain_url}"
      service = "http://nginx:80"
      # A companion runs on a collaborator's PC and cannot complete an
      # interactive Email OTP, so the two paths it uses skip Access. Each one is
      # gated by the relay: /pair/claim by a single-use code and an attempt
      # limiter, /ws by a signed token. Nothing else on this hostname is proxied.
      bypass_paths = ["/ws", "/pair/claim"]
    }
  ]

  subdomains = [
    {
      name    = "blog.${var.infra_domain_url}"
      content = "ce294fbab8a0c9de.vercel-dns-017.com"
    }
  ]
}

output "r2_endpoint" {
  value     = module.cloudflare.backups_endpoint
  sensitive = true
}
