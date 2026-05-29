provider "aws" {
  profile = local.profile
  region  = local.region

  default_tags {
    tags = local.common_tags
  }
}
