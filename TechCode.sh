#!/bin/bash

# =========================================================
#           AWS IAM LAB 1 AUTOMATION SCRIPT
# =========================================================
# Author  : Harsh Niket
# Purpose : Automate AWS IAM Lab 1
# Platform: Ubuntu / AWS CloudShell / EC2
# =========================================================

# -----------------------------
# COLOR VARIABLES
# -----------------------------

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

# -----------------------------
# HEADER
# -----------------------------

clear

echo -e "${CYAN}${WHITE}"
echo "======================================================="
echo "           AWS IAM LAB 1 AUTOMATION"
echo "======================================================="
echo -e "${NC}"

sleep 2

# -----------------------------
# CHECK AWS CLI
# -----------------------------

echo -e "${YELLOW}[*] Checking AWS CLI installation...${NC}"

if ! command -v aws &> /dev/null
then
    echo -e "${RED}[!] AWS CLI not found.${NC}"

    echo -e "${YELLOW}[*] Installing AWS CLI v2...${NC}"

    sudo apt update -y
    sudo apt install unzip curl -y

    curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

    unzip -o awscliv2.zip

    sudo ./aws/install

    echo -e "${GREEN}[✓] AWS CLI Installed Successfully.${NC}"
else
    echo -e "${GREEN}[✓] AWS CLI already installed.${NC}"
fi

sleep 1

# -----------------------------
# SHOW AWS CLI VERSION
# -----------------------------

echo ""
echo -e "${BLUE}AWS CLI VERSION:${NC}"

aws --version

sleep 1

# -----------------------------
# CHECK AWS AUTHENTICATION
# -----------------------------

echo ""
echo -e "${YELLOW}[*] Checking AWS Authentication...${NC}"

if ! aws sts get-caller-identity > /dev/null 2>&1
then
    echo -e "${RED}[!] AWS Credentials Not Configured.${NC}"

    echo ""
    echo -e "${WHITE}Run:${NC}"
    echo ""
    echo "aws configure"
    echo ""

    exit 1
fi

echo -e "${GREEN}[✓] AWS Authentication Successful.${NC}"

sleep 1

# -----------------------------
# ACCOUNT DETAILS
# -----------------------------

ACCOUNT_ID=$(aws sts get-caller-identity \
--query Account \
--output text)

AWS_USER=$(aws sts get-caller-identity \
--query Arn \
--output text)

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}AWS ACCOUNT DETAILS${NC}"
echo -e "${CYAN}=======================================================${NC}"

echo -e "${GREEN}Account ID : ${WHITE}$ACCOUNT_ID${NC}"
echo -e "${GREEN}IAM User   : ${WHITE}$AWS_USER${NC}"

sleep 2

# -----------------------------
# LIST USERS
# -----------------------------

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}EXISTING IAM USERS${NC}"
echo -e "${CYAN}=======================================================${NC}"

aws iam list-users \
--query 'Users[*].UserName' \
--output table

sleep 2

# -----------------------------
# LIST GROUPS
# -----------------------------

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}EXISTING IAM GROUPS${NC}"
echo -e "${CYAN}=======================================================${NC}"

aws iam list-groups \
--query 'Groups[*].GroupName' \
--output table

sleep 2

# -----------------------------
# ADD user-1 -> S3-Support
# -----------------------------

echo ""
echo -e "${YELLOW}[*] Adding user-1 to S3-Support...${NC}"

aws iam add-user-to-group \
--user-name user-1 \
--group-name S3-Support

echo -e "${GREEN}[✓] user-1 added successfully.${NC}"

sleep 1

# -----------------------------
# ADD user-2 -> EC2-Support
# -----------------------------

echo ""
echo -e "${YELLOW}[*] Adding user-2 to EC2-Support...${NC}"

aws iam add-user-to-group \
--user-name user-2 \
--group-name EC2-Support

echo -e "${GREEN}[✓] user-2 added successfully.${NC}"

sleep 1

# -----------------------------
# ADD user-3 -> EC2-Admin
# -----------------------------

echo ""
echo -e "${YELLOW}[*] Adding user-3 to EC2-Admin...${NC}"

aws iam add-user-to-group \
--user-name user-3 \
--group-name EC2-Admin

echo -e "${GREEN}[✓] user-3 added successfully.${NC}"

sleep 2

# -----------------------------
# VERIFY MEMBERSHIPS
# -----------------------------

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}VERIFYING GROUP MEMBERSHIPS${NC}"
echo -e "${CYAN}=======================================================${NC}"

echo ""
echo -e "${BLUE}S3-Support Group:${NC}"

aws iam get-group \
--group-name S3-Support \
--query 'Users[*].UserName' \
--output table

echo ""
echo -e "${BLUE}EC2-Support Group:${NC}"

aws iam get-group \
--group-name EC2-Support \
--query 'Users[*].UserName' \
--output table

echo ""
echo -e "${BLUE}EC2-Admin Group:${NC}"

aws iam get-group \
--group-name EC2-Admin \
--query 'Users[*].UserName' \
--output table

sleep 2

# -----------------------------
# IAM SIGN-IN URL
# -----------------------------

SIGNIN_URL="https://${ACCOUNT_ID}.signin.aws.amazon.com/console"

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}IAM SIGN-IN URL${NC}"
echo -e "${CYAN}=======================================================${NC}"

echo ""
echo -e "${GREEN}$SIGNIN_URL${NC}"

sleep 2

# -----------------------------
# LAB LOGIN DETAILS
# -----------------------------

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}LAB USER CREDENTIALS${NC}"
echo -e "${CYAN}=======================================================${NC}"

echo ""
echo -e "${GREEN}user-1${NC}  -> Lab-Password1"
echo -e "${GREEN}user-2${NC}  -> Lab-Password2"
echo -e "${GREEN}user-3${NC}  -> Lab-Password3"

sleep 2

# -----------------------------
# EXPECTED ACCESS
# -----------------------------

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${WHITE}EXPECTED ACCESS LEVELS${NC}"
echo -e "${CYAN}=======================================================${NC}"

echo ""
echo -e "${GREEN}user-1${NC} -> Amazon S3 ReadOnly"
echo -e "${GREEN}user-2${NC} -> Amazon EC2 ReadOnly"
echo -e "${GREEN}user-3${NC} -> EC2 Start/Stop Access"

sleep 2

# -----------------------------
# COMPLETED
# -----------------------------

echo ""
echo -e "${CYAN}=======================================================${NC}"
echo -e "${GREEN}      AWS IAM LAB COMPLETED SUCCESSFULLY${NC}"
echo -e "${CYAN}=======================================================${NC}"

echo ""