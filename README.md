# Terraform Practice

## 🔧 Step 1: Install Terraform

1. Choose the environment to install **Terraform**. The best choice is **Ubuntu**.
2. Download & Install
    ```bash
    sudo apt install terraform -y
    ```
3. Verify installation:
    ```bash
    terraform -version
    ```

## 🧭 Step 2: Install the AWS CLI
1. 🐧 Linux
    ```bash
    sudo apt install awscli -y
    ```

2. Create AWS Access Keys

   1. Go to the AWS Management Console → IAM Console

   2. Create a new user (e.g., `terraform-user`)

      - Permissions: “Attach policies directly”

      - Choose **AdministratorAccess** (or least privilege if you want more security)

   3. Once created, go to **Security credentials** → **Create access key**

   4. Copy the **Access key ID** and **Secret access key**

3. Configure the AWS CLI
   
   Run

    ```bash
    aws configure
    ```

   Then enter:

   ```bash
   AWS Access Key ID [None]: <your-access-key-id>
   AWS Secret Access Key [None]: <your-secret-access-key>
   Default region name [None]: us-east-1
   Default output format [None]: json
   ```

## 🗝️ Step 3: Create a Key Pair

### ⚠️ What is a Key Pair?

An **EC2 key pair** consists of:

- A **public key** (stored in AWS)

- A **private key** (**.pem**) (stored on your computer)

When you launch an EC2 instance, AWS installs the *public key* on the instance.

You then use the *private key* to SSH into it.

### 1️⃣ Go to the EC2 Dashboard

- Sign in to your AWS Management Console

- In the search bar at the top, type **EC2** and open the **EC2 service**

### 2️⃣ Open “Key Pairs”

In the left-hand menu:

- **Network & Security** → **Key Pairs**

### 3️⃣ Click “Create key pair”

You’ll see a form like this:

| Field                       | Description                                                         |
| --------------------------- | ------------------------------------------------------------------- |
| **Key pair name**           | Give it a name — e.g. `terraform-key`                               |
| **Key pair type**           | Choose **RSA** (recommended for SSH)                                |
| **Private key file format** | Choose **.pem** (for Linux/macOS) or **.ppk** (for Windows / PuTTY) |

### 4️⃣ Download the Private Key

When you click **Create key pair**, AWS will:

- Create the key pair

- Automatically **download** the private key file (`terraform-key.pem` or `.ppk`) to your computer

## 📂 Step 4: Create Your First Project

1. Make a new directory:
    ```bash
    mkdir terraform-demo && cd terraform-demo
    ```
2. Create a file `main.tf`.

## 📝 Step 5: Write Basic Configuration
- For example, let’s provision an **AWS EC2 instance** (assuming you have AWS credentials set up)

## ▶️ Step 6: Initialize & Apply

1. Initialize Terraform:
    ```bash
    terraform init
    ```

2. See what will be created:
    ```bash
    terraform plan
    ```

3. Apply changes:
    ```bash
    terraform apply
    ```

## 🗑 Step 7: Destroy

- When you’re done:
    ```bash
    terraform destroy
    ```