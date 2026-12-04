# Terraform Repo and Practice

## how to use azure credentials for Terraform service principle

- with Windows Powershell
    ```
        $Env:ARM_CLIENT_ID = ""
        $Env:ARM_CLIENT_SECRET = ""
        $Env:ARM_TENANT_ID = ""
        $Env:ARM_SUBSCRIPTION_ID = ""
    ```

- with Linux Bash
    ```
        export ARM_CLIENT_ID = ""
        export ARM_CLIENT_SECRET = ""
        export ARM_TENANT_ID = ""
        export ARM_SUBSCRIPTION_ID = ""
    ```

## Class-1
- Terraform command execution flow
    ```
        terraform init
        terraform fmt
        terraform validate
        terraform plan
        terraform apply
        terraform apply --auto-approve
        terraform destroy
        terraform destroy --auto-approve
    ```

- What happens when we do Terraform apply
    ```
        Locking the state.
        Refreshing and checking state
        Generating a plan and asking for approval
        Building a dependency graph.
        Calling provider APIs.
        Updating and unlocking the state
    ```

- Terraform Resource Creation Syntax
    ```
        resource <Type-of-Resource> <Name-of-Resource> {
            name = ?
            location = ?
            argument1 = ?
        }
    ```

- State file Related commands
    ```
        terraform state list
        terraform state pull
        terraform state show <resourceId>
        terraform destroy -target <resourceId>
    ```

## Class-2
    - Declaring variables and Terraform Variables (tfvars)
    - Terraform Functions
        - Count for Indexing
        - Element (list, index)
    - terraform resource name change with move command
      terraform state list
      terraform state mv <old_resource_name> <new_resource_name>
      eg: terraform state mv azurerm_subnet.webservers[0] azurerm_subnet.vnet_subnets[0]
    - using TFVars for multi-env deployment. Not Tested Workspaces.
    - Dependencies - Implicit and Explicit
    - Using Data Sources for Accessing Existing Resources
    - Terraform Taint & UnTaint

## Class-3
    - How statelock works with multiple users
    - Terraform lifecycle
        - Prevent Destroy
        - Create Before Destroy
        - Ignore Changes
    - Terraform Outputs
    - Terraform Locals
    - Terraform Functions Part-2
        - Distinct
        - ToSet
    - Terraform State Commands
        - Terraform State List
    - Terraform Destroy - Target <Resource-Id>