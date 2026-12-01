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

- Terraform Resource Creation Syntax
    ```
        resource <Type-of-Resource> <Name-of-Resource> {
            name = ?
            location = ?
            argument1 = ?
        }
    ```