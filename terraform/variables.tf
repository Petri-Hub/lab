variable "tailscale_oauth_client_id" {
  description = "Tailscale OAuth Client ID."
  type        = string
  sensitive   = true
}

variable "tailscale_oauth_client_secret" {
  description = "Tailscale OAuth Client Secret."
  type        = string
  sensitive   = true
}

variable "tailscale_tailnet" {
  description = "The name of the Tailscale tailnet to manage."
  type        = string
  sensitive   = true
}

variable "cloudflare_api_token" {
  description = "Cloudflare API token for Terraform"
  type        = string
  sensitive   = true
}

variable "cloudflare_zone_id" {
  description = "Cloudflare zone ID"
  type        = string
  sensitive   = true
}

variable "cloudflare_account_id" {
  description = "Cloudflare account ID"
  type        = string
  sensitive   = true
}

variable "tailscale_lab_device_name" {
  description = "The full domain address of Home Lab in Tailscale network."
  type        = string
}

variable "tailscale_monstrao_linux_device_name" {
  description = "The full domain address of Monstrao's Linux install in Tailscale network."
  type        = string
}

variable "tailscale_monstrao_windows_device_name" {
  description = "The full domain address of Monstrao's Windows install in Tailscale network."
  type        = string
}

variable "tailscale_barbara_device_name" {
  description = "The full domain address of the Barbara workstation in Tailscale network."
  type        = string
}

variable "tailscale_iphone_device_name" {
  description = "The full domain address of the iPhone in Tailscale network."
  type        = string
}

variable "tailscale_redmi_device_name" {
  description = "The full domain address of the Redmi voice assistant in Tailscale network."
  type        = string
}

variable "infra_domain_url" {
  description = "The home lab domain URL"
  type        = string
}

variable "infra_gatus_subdomain_url" {
  description = "The Gatus subdomain"
  type        = string
}

variable "infra_ytdlp_subdomain_url" {
  description = "The YTDLP subdomain"
  type        = string
}

variable "infra_btop_subdomain_url" {
  description = "The BTOP subdomain"
  type        = string
}

variable "infra_moonlight_subdomain_url" {
  description = "The Moonlight Web subdomain"
  type        = string
}

variable "infra_kamiyomu_subdomain_url" {
  description = "The KamiYomu subdomain"
  type        = string
}

variable "infra_kavita_subdomain_url" {
  description = "The Kavita subdomain"
  type        = string
}

variable "infra_upsnap_subdomain_url" {
  description = "The UpSnap subdomain"
  type        = string
}

variable "infra_wakapi_subdomain_url" {
  description = "The Wakapi subdomain"
  type        = string
}

variable "infra_ai_memory_subdomain_url" {
  description = "The ai-memory subdomain"
  type        = string
}

variable "infra_lemon_pairing_subdomain_url" {
  description = "The lemon-pairing relay subdomain"
  type        = string
}

variable "infra_filebrowser_port" {
  description = "FileBrowser UI port"
  type        = number
}

variable "infra_ytdlp_port" {
  description = "YTDLP Web UI port"
  type        = number
}

variable "infra_kamiyomu_port" {
  description = "KamiYomu Web UI port"
  type        = number
}

variable "infra_kavita_port" {
  description = "Kavita Web UI port"
  type        = number
}

variable "infra_satisfactory_game_port" {
  description = "Satisfactory game server port."
  type        = number
}

variable "infra_palworld_game_port" {
  description = "Palworld game server port."
  type        = number
}

variable "infra_minecraft_game_port" {
  description = "Minecraft game server port."
  type        = number
}

variable "infra_teamspeak_voice_port" {
  description = "TeamSpeak voice server port."
  type        = number
}

variable "infra_teamspeak_file_transfer_port" {
  description = "TeamSpeak file transfer port."
  type        = number
}

variable "infra_teamspeak_query_http_port" {
  description = "TeamSpeak HTTP query (admin) port. Loopback-only in Docker; exposed to the owner exclusively via a Tailscale Service, never through the shared ACL."
  type        = number
}

variable "infra_dst_master_port" {
  description = "Don't Starve Together master shard port."
  type        = number
}

variable "infra_dst_caves_port" {
  description = "Don't Starve Together caves shard port."
  type        = number
}

variable "infra_dst_steam_port_1" {
  description = "Don't Starve Together Steam networking port (master shard)."
  type        = number
}

variable "infra_dst_steam_port_2" {
  description = "Don't Starve Together Steam networking port (caves shard)."
  type        = number
}

variable "infra_satisfactory_messaging_port" {
  description = "Satisfactory messaging server port."
  type        = number
}

variable "infra_gatus_port" {
  description = "Gatus UI port"
  type        = number
}

variable "infra_btop_port" {
  description = "BTOP UI port"
  type        = number
}

variable "infra_prometheus_port" {
  description = "Prometheus UI port"
  type        = number
}

variable "infra_upsnap_port" {
  description = "UpSnap web UI port"
  type        = number
}

variable "infra_ssh_port" {
  description = "The SSH server port."
  type        = number
}

variable "infra_hermes_dashboard_port" {
  description = "Hermes Agent dashboard UI port"
  type        = number
}

variable "infra_wakapi_port" {
  description = "Wakapi dashboard/API port"
  type        = number
}

variable "infra_homeassistant_port" {
  description = "Home Assistant web UI port"
  type        = number
}

variable "infra_assistant_admin_port" {
  description = "Remote admin port of the app on the voice assistant phone. Only workstations reach it, over Tailscale."
  type        = number
}

variable "infra_esphome_port" {
  description = "ESPHome native API port on the voice assistant phone. Home Assistant on the lab connects to it over Tailscale."
  type        = number
}

variable "infra_ai_memory_port" {
  description = "ai-memory MCP/API port"
  type        = number
}

variable "infra_authorized_emails" {
  description = "List of authorized emails for lab access"
  type        = list(string)
  sensitive   = true
}
