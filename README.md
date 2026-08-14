## Solução implementada

A infraestrutura foi provisionada utilizando Terraform com o provider AWS configurado para o LocalStack, permitindo simular o serviço Amazon S3 localmente sem utilizar uma conta AWS real.

A solução utiliza `locals` e `for_each` para automatizar o provisionamento de três aplicações:

- app-frontend-vendas
- app-frontend-admin
- app-frontend-cliente

Para cada aplicação são configurados:

- Bucket S3
- Política de acesso
- Configuração de acesso público
- Hospedagem de site estático
- Upload dos arquivos HTML, CSS e JavaScript

## Validação

Após o provisionamento, os três sites foram validados no navegador através dos endpoints S3 Website fornecidos pelo LocalStack.

Endpoints utilizados no ambiente local:

- `http://app-frontend-vendas.s3-website.localhost.localstack.cloud:4566/`
- `http://app-frontend-admin.s3-website.localhost.localstack.cloud:4566/`
- `http://app-frontend-cliente.s3-website.localhost.localstack.cloud:4566/`

> Os endpoints acima são utilizados para validação no ambiente LocalStack local e não representam aplicações publicadas na AWS.