# set subscription
export ARM_SUBSCRIPTION_ID="2dca9b7d-12f9-4b8d-a741-6d727123bffe" 

# set app context
export TF_VAR_application_name="azdo"
export TF_VAR_environment_name="dev"
export TF_VAR_base_address_space="10.40.0.0/22"
export TF_VAR_storage_account_name="st0nti28w7jx"

if [ -z "${TF_VAR_admin_password:-}" ]; then
    echo "TF_VAR_admin_password is not set. Export it before running this script." >&2
    exit 1
fi

# set backend
export BACKEND_RESOURCE_GROUP="rg-terraform-state-dev"
export BACKEND_STORAGE_ACCOUNT_NAME=${TF_VAR_storage_account_name}
export BACKEND_CONTAINER_NAME="tfstate"
export BACKEND_KEY=${TF_VAR_application_name}-${TF_VAR_environment_name}

# run terraform
terraform init \
    -backend-config="resource_group_name=${BACKEND_RESOURCE_GROUP}" \
    -backend-config="storage_account_name=${BACKEND_STORAGE_ACCOUNT_NAME}" \
    -backend-config="container_name=${BACKEND_CONTAINER_NAME}" \
    -backend-config="key=${BACKEND_KEY}"

terraform $*

rm -rf .terraform