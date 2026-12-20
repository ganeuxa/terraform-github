# Практическая работа №13. GitHub через Terraform

Конфигурация управляет репозиторием `devops-terraform-lab`, защитой ветки `main`, доступом проверяющего и webhook. В конечной конфигурации webhook подписан на `issues` и `pull_request` и отключён. Правило ветки требует одно одобрение и сбрасывает его после нового коммита.

## Запуск в Linux или WSL

Рабочий стенд уже создан. Для изменения существующего стенда нужны его исходный локальный state и доступ владельца.

В новом рабочем каталоге выполните:

```bash
umask 077
cp terraform.tfvars.example terraform.tfvars
read -rsp 'GitHub token: ' GITHUB_TOKEN
echo
export GITHUB_TOKEN
terraform init
terraform fmt -check
terraform validate
terraform plan -out=lab.tfplan
terraform apply lab.tfplan
terraform plan -detailed-exitcode
unset GITHUB_TOKEN
```

Заполните `terraform.tfvars` перед планированием. В Git публикуется только пример переменных. Реальный адрес webhook, токен, локальный state и планы храните вне Git. Файл блокировки содержит контрольную сумму провайдера для `linux_amd64`.

В методичке указана версия провайдера 6.7.2. На стенде применена 6.7.5: версия 6.7.2 завершалась ошибкой InternalValidate на схеме github_actions_secret.
