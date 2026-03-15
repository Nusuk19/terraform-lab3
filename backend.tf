terraform {
  backend "s3" {
    bucket  = "tf-state-lab3-krainyk-artem-11"
    key     = "env/dev/var-11.tfstate"
    region  = "eu-central-1"
    encrypt = true
  }
}
