# Terragrunt Project for AWS EC2 Instances

This project uses Terraform and Terragrunt to manage EC2 instances across multiple environments (dev, stage, prod).

## Getting Started

### Installation

Before you begin, you must install Terraform and Terragrunt.

**1. Install Terraform**

- Visit the [official Terraform downloads page](https://www.terraform.io/downloads.html) and follow the instructions for your operating system.

**2. Install Terragrunt**

*   **macOS / Linux (using Homebrew):**
    ```sh
    brew install terragrunt
    ```

*   **Windows (using Chocolatey):**
    ```sh
    choco install terragrunt
    ```

*   **Manual Installation:**
    Download the appropriate binary for your system from the [Terragrunt releases page](https://github.com/gruntwork-io/terragrunt/releases) and place it in a directory that is in your system's `PATH`.

### AWS Credentials

You must also have your AWS credentials configured. The simplest way is to set the following environment variables:

```sh
export AWS_ACCESS_KEY_ID="YOUR_AWS_ACCESS_KEY"
export AWS_SECRET_ACCESS_KEY="YOUR_AWS_SECRET_KEY"
```

## Directory and Folder Structure

The project is organized into two main directories: `live` for environment-specific code and `modules` for reusable code.

```
.
├── infra/
│   ├── live/
│   │   ├── dev/ec2/
│   │   │   └── terragrunt.hcl
│   │   ├── prod/ec2/
│   │   │   └── terragrunt.hcl
│   │   ├── stage/ec2/
│   │   │   └── terragrunt.hcl
│   │   └── env.hcl
│   └── modules/
│       └── ec2/
│           ├── main.tf
│           ├── outputs.tf
│           └── variables.tf
├── id_rsa
├── id_rsa.pub
└── README.md
```

- **`infra/modules`**: Contains reusable Terraform modules. The `ec2` module defines the AWS resources (instance, security group, key pair).
- **`infra/live`**: Contains the live infrastructure configuration, broken down by environment.
  - `env.hcl`: A root file containing common configuration (backend, provider) included by all environments.
  - `{env}/ec2/terragrunt.hcl`: Environment-specific configuration that sources the `ec2` module and provides inputs for that environment.

## How to Deploy an Environment

To deploy an environment (e.g., `dev`), navigate to the corresponding directory and use the `terragrunt` commands.

1.  **Change Directory**

    ```sh
    cd infra/live/dev/ec2
    ```

2.  **Initialize Terragrunt**

    This command downloads the necessary Terraform providers and modules.

    ```sh
    terragrunt init
    ```

3.  **Plan (Dry Run)**

    This command shows you what changes will be made without applying them.

    ```sh
    terragrunt plan
    ```

4.  **Apply Changes**

    This command creates the infrastructure as defined in the configuration files.

    ```sh
    terragrunt apply
    ```

Repeat these steps for other environments (`stage`, `prod`) by navigating to their respective directories.

## How to Destroy an Environment

To tear down the infrastructure in an environment, navigate to its directory and run:

```sh
terragrunt destroy
```
