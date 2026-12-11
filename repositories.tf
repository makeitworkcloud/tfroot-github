locals {
  # This catalog is the single source of truth for centrally managed repository
  # metadata. Resource files derive their collections from it; do not add a
  # repository-specific policy list elsewhere.
  repositories = {
    ".github" = {
      archived               = false
      private                = false
      topics                 = ["community-health", "github", "org-profile"]
      protection_profile     = "strict"
      required_status_checks = ["pre-commit", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "agent-knowledge" = {
      archived               = false
      private                = true
      topics                 = ["agents", "documentation", "knowledge-base", "opencode"]
      protection_profile     = "none"
      required_status_checks = []
      dependabot_ecosystems  = []
      allow_auto_merge       = false
    }
    "ansible-project-libvirt" = {
      archived               = true
      private                = false
      topics                 = []
      protection_profile     = "none"
      required_status_checks = []
      dependabot_ecosystems  = []
      allow_auto_merge       = false
    }
    "ansible-role-crc" = {
      archived               = true
      private                = false
      topics                 = []
      protection_profile     = "none"
      required_status_checks = []
      dependabot_ecosystems  = []
      allow_auto_merge       = false
    }
    "ansible-site-cluster" = {
      archived               = true
      private                = false
      topics                 = []
      protection_profile     = "none"
      required_status_checks = []
      dependabot_ecosystems  = []
      allow_auto_merge       = false
    }
    "cflan" = {
      archived               = false
      private                = false
      topics                 = ["cloudflare", "dns", "networking", "networkmanager", "python"]
      protection_profile     = "strict"
      required_status_checks = ["lint-and-test (3.10)", "lint-and-test (3.11)", "lint-and-test (3.12)", "lint-and-test (3.13)", "type-check", "package", "changelog", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions", "pip"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "channel-project" = {
      archived               = false
      private                = true
      topics                 = ["cloudflare", "dns", "opentofu", "video-streaming"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan"]
      dependabot_ecosystems  = []
      allow_auto_merge       = false
    }
    "charts" = {
      archived               = false
      private                = false
      topics                 = ["ghcr", "gitops", "helm", "helm-charts", "oci"]
      protection_profile     = "strict"
      required_status_checks = ["test", "factory-review / design-review"]
      dependabot_ecosystems  = []
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "hero-host-config" = {
      archived               = false
      private                = true
      topics                 = ["ansible", "cloudflare-zero-trust", "configuration-management", "node-exporter", "rhel", "systemd"]
      protection_profile     = "strict"
      required_status_checks = ["syntax"]
      dependabot_ecosystems  = ["github-actions"]
      allow_auto_merge       = false
    }
    "images" = {
      archived               = false
      private                = false
      topics                 = ["buildah", "containerfiles", "custom-runners", "github-actions", "opentofu"]
      protection_profile     = "strict"
      required_status_checks = ["checks", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions", "docker"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "kustomize-cluster" = {
      archived               = false
      private                = false
      topics                 = ["app-of-apps", "argocd", "gitops", "k3s", "ksops", "kustomize", "sops"]
      protection_profile     = "strict"
      required_status_checks = ["test", "ci-logging / ci-logging", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "shared-workflows" = {
      archived               = false
      private                = false
      topics                 = ["github-actions", "github-workflows", "opentofu", "reusable-workflows", "shared-workflows"]
      protection_profile     = "strict"
      required_status_checks = ["lint", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "terraform-libvirt-domain" = {
      archived               = false
      private                = false
      topics                 = ["cloud-init", "libvirt", "libvirt-provider", "terraform-module"]
      protection_profile     = "strict"
      required_status_checks = ["test", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions", "opentofu"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "tfroot-aws" = {
      archived               = false
      private                = false
      topics                 = ["aws-provider", "kms", "opentofu", "s3-backend", "sops", "tfstate"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions", "opentofu"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "tfroot-cloudflare" = {
      archived               = false
      private                = false
      topics                 = ["cloudflare", "cloudflare-access", "cloudflare-tunnel", "opentofu", "s3-backend", "sops", "tfstate"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions", "opentofu"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "tfroot-gcp" = {
      archived               = false
      private                = false
      topics                 = ["gcp", "gcs-backend", "kms", "opentofu", "sops", "tfstate", "workload-identity-federation"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan", "factory-review / design-review"]
      dependabot_ecosystems  = []
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "tfroot-github" = {
      archived               = false
      private                = false
      topics                 = ["github-actions", "opentofu", "s3-backend", "sops", "tfstate", "terraform-provider-github"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan", "synthetic-tests", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions", "opentofu"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
    "tfroot-libvirt" = {
      archived               = false
      private                = false
      topics                 = ["cloud-init", "k3s", "libvirt", "libvirt-provider", "opentofu", "s3-backend", "sops", "tfstate"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan"]
      dependabot_ecosystems  = ["github-actions", "opentofu"]
      allow_auto_merge       = false
    }
    "tfroot-namecheap" = {
      archived               = true
      private                = false
      topics                 = ["cloudflare", "dns", "domains", "namecheap", "opentofu"]
      protection_profile     = "strict"
      required_status_checks = ["opentofu / test", "opentofu / plan"]
      dependabot_ecosystems  = ["github-actions", "opentofu"]
      allow_auto_merge       = false
    }
    "www" = {
      archived               = false
      private                = false
      topics                 = ["css", "html", "pwa", "s3", "static-site"]
      protection_profile     = "strict"
      required_status_checks = ["static-checks", "factory-review / design-review"]
      dependabot_ecosystems  = ["github-actions"]
      allow_auto_merge       = true
      bot_auto_merge         = true
    }
  }

  active_github_repositories = toset([
    for name, repository in local.repositories : name
    if !repository.archived
  ])
}
