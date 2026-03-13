data "terraform_remote_state" "foo" {
  backend = "remote"

  config = {
    organization = "example-ttlabs-org" # your organizational

    workspaces = {
      name = "network-project"   # your workspace
    }
  }
}


output "network"{
  value = data.terraform_remote_state.foo.outputs.public_ips 
}
