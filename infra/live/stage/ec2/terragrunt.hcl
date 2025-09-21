include {
  path = find_in_parent_folders("env.hcl")
}

terraform {
  source = "../../../modules/ec2"
}

inputs = {
  instance_name   = "stage-instance"
  instance_type   = "t2.small"
  ami_id          = "ami-0c55b159cbfafe1f0"
  key_name        = "stage-key"
  public_key_path = "${get_terragrunt_dir()}/../../../../id_rsa.pub"
}
