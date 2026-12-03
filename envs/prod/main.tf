
# module "network" {
#  source = "../../artifacts/local-modules/network"
# }

# module "compute" {
#  source = "../../artifacts/local-modules/compute"
# }

module "network" {
  source               = "git::https://github.com/Geoffmoss77/terraform-aws-module-network.git?ref=v1.0.2"
  prefix               = local.prefix
  base_tags            = local.base_tags
  region               = var.region
  vpc_cidr             = var.vpc_cidr
  subnet_cidrs         = var.subnet_cidrs
  allow_groups         = var.allow_groups
  security_group_rules = var.security_group_rules
}


module "compute" {
  source            = "git::https://github.com/Geoffmoss77/terraform-aws-module-compute.git?ref=v1.0.1
  
  cd c:\pipeline-repos\env-roots
git checkout main
git pull
git branch | Where-Object { $_ -notmatch "main" } | ForEach-Object { git branch -D $_.Trim() }
git checkout -b promote-prod-1
git add envs\prod\prod-promotion.tfvars
git add envs\prod\main.tf
git commit -m "Declare intent and promote compute v1.0.1 to PROD"
git push -u origin promote-prod-1
"
  instances         = var.instances
  subnet_id         = module.network.app_subnet_id
  security_group_id = module.network.security_group_id
  prefix            = local.prefix
  base_tags         = local.base_tags
}



