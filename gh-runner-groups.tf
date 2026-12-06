resource "github_actions_runner_group" "arc_code" {
  name                       = "arc-code"
  visibility                 = "selected"
  allows_public_repositories = true
  selected_repository_ids    = [for name in setsubtract(local.active_github_repositories, ["agent-knowledge"]) : github_repository.repositories[name].repo_id]
  restricted_to_workflows    = true
  selected_workflows         = ["${github_repository.repositories["shared-workflows"].full_name}/.github/workflows/factory-pr-review.yml@refs/heads/main"]
}
