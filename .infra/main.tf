# The shared module lives on the Forgejo VM and publishes this repo on the host below.
# docker-compose.yml stays at the repo root. Dokploy does not deploy this repo.
# The host is the Hetzner landing-pages origin. Caddy maps Host zynora.svs.e7.dev
# to 127.0.0.1:8091.

module "docs" {
  source = "/opt/forgejo/compose-ssh"

  source_patterns = [
    "Dockerfile",
    "package.json",
    "yarn.lock",
    "nayr.lock",
    "deploy/**",
    "docs/**",
    "icons/**",
    "lib/**",
    "scripts/**",
    "src/**",
    "tsconfig.lemon-plugin.json",
    ".infra/*",
  ]

  ssh_host        = "100.89.254.22"
  ssh_identity    = "/etc/forgejo-runner/dokploy-deploy"
  remote_dir      = "/home/ubuntu/landing-pages/zynora"
  compose_project = "zynora-docs"
  old_container   = ""
}
