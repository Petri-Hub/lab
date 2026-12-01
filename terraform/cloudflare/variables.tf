variable "domain" {
  description = "Cloudflare tunnel domain"
  type        = string
  sensitive   = true
}

variable "cloudflare_account_id" {
  description = "Cloudflare account ID"
  type        = string
  sensitive   = true
}

variable "cloudflare_zone_id" {
  description = "Cloudflare zone ID"
  type        = string
  sensitive   = true
}

variable "cloudflare_api_token" {
  description = "Cloudflare API token for Terraform"
  type        = string
  sensitive   = true
}

variable "services" {
  description = "The lab services running"
  default     = []
  type = list(object({
    domain  = string
    name    = string
    service = string
    # Path prefixes under this service's hostname that should bypass Cloudflare
    # Access entirely (e.g. a service's own API, gated by its own API key,
    # reached by CLI clients that can't complete an interactive Email OTP login).
    bypass_paths = optional(list(string), [])
    public       = optional(bool, false)
  }))
}

variable "subdomains" {
  description = "DNS records for hosts outside the tunnel, such as sites hosted on Vercel"
  default     = []
  type = list(object({
    name    = string
    content = string
    type    = optional(string, "CNAME")
    # Keep false for hosts that serve their own TLS: the zone's SSL mode is
    # "flexible", so proxying them would loop on HTTPS redirects.
    proxied = optional(bool, false)
  }))
}

variable "authorized_emails" {
  description = "List of authorized email addresses for Cloudflare Access"
  type        = list(string)
  sensitive   = true
}

variable "backups_bucket_name" {
  description = "R2 bucket that holds the Restic repositories"
  type        = string
  default     = "lab-backups"
}
