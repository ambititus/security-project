data "terraform_remote_state" "foo" {
  backend = "remote"

  config = {
    organization = "company" # your organizational

    workspaces = {
      name = "workspace"   # your workspace
    }
  }
}


output "network"{
  value = data.terraform_remote_state.foo.outputs.public_ips 
}
