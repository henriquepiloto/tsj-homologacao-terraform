#!/bin/bash

echo "=== TSJ Homologação - Deploy com Terraform ==="
echo ""

# Verificar se Terraform está instalado
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform não encontrado. Instale o Terraform primeiro."
    exit 1
fi

# Verificar se AWS CLI está configurado
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS CLI não configurado. Configure suas credenciais AWS."
    exit 1
fi

echo "✅ Pré-requisitos verificados"
echo ""

# Inicializar Terraform
echo "🔄 Inicializando Terraform..."
terraform init

if [ $? -ne 0 ]; then
    echo "❌ Erro ao inicializar Terraform"
    exit 1
fi

echo ""
echo "📋 Planejando deployment..."
terraform plan

echo ""
read -p "Deseja continuar com o deployment? (y/N): " confirm

if [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]]; then
    echo ""
    echo "🚀 Aplicando configuração..."
    terraform apply -auto-approve
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ Deploy concluído com sucesso!"
        echo ""
        echo "📊 Outputs importantes:"
        terraform output
    else
        echo "❌ Erro durante o deploy"
        exit 1
    fi
else
    echo "❌ Deploy cancelado pelo usuário"
    exit 0
fi
