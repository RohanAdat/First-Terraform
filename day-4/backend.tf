terraform {
  backend "s3" {
    bucket       = "amzn-rohan-adat-terraform-bucket"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # Native S3 locking (replaces dynamodb_table)
    # dynamodb_table = "terraform-state-locks" # used dynamodb key= LockID for locking while creating db table.
    #DynamoDB locking (dynamodb_table) is now deprecated 
  }
}