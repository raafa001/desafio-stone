# Projeto de Serviços de Mensageria

## Descrição
Este projeto tem como objetivo configurar um serviço de mensageria com alta disponibilidade, utilizando Amazon SQS e monitorando com o CloudWatch. Para provisionar, utilizo terraform baseado em módulos com a ideia na organização, reutilização das receitas e melhores práticas.

## Estrutura do Projeto
```plaintext
project/
├── modules/
│   ├── sqs/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── variables.tf
│   └── cloudwatch/
│       ├── main.tf
│       ├── outputs.tf
│       ├── variables.tf
├── scripts/
│   ├── setup.sh
│   └── install_prerequisites.sh
├── entregaveis/
│   ├── install_config.md
│   └── testes_analises.md
├── main.tf
├── outputs.tf
├── variables.tf
└── README.md
````

## Papéis dos Arquivos

### Scripts Shell

#### `scripts/pre_requisitos.sh`
Este script instala os pré-requisitos necessários para executar o projeto, incluindo o AWS CLI e o Terraform. Ele faz o download e a instalação desses componentes, garantindo que o ambiente esteja pronto para uso.

### Arquivos Terraform

### `versions.tf`
Neste arquivo está setado as versões do terraform e do AWS Cli que suportam a execução deste projeto.

#### `main.tf`
Fiz o projeto subdividido por módulos. O main.tf principal chamará os demais módulos. A ideia foi deixar mais organizado e reutilizavel.

#### `outputs.tf`
Os arquivos de outputs exportarão valores para os demais módulos.

#### `variables.tf`
Como um dos focos foi deixar os arquivos reutilizaveis, a utilização de um arquivos dedicado para variaveis, permite que eles sejam utilizados em outros pontos do projeto.

### Módulos Terraform

#### `modules/sqs/main.tf`
Define os recursos SQS, incluindo a fila principal e a fila DLQ (dead-letter queue).

#### `modules/cloudwatch/main.tf`
Define os recursos de monitoramento do CloudWatch, incluindo a métrica de alarme da fila SQS e a configuração do SNS para notificações por email.

#### `modules/cloudwatch/outputs.tf`
Define a saída para o módulo CloudWatch, especificamente o ARN do alarme do CloudWatch.

### Entregáveis

#### `entregaveis/install_config.md`
Este arquivo será muito importante para entender como pode ser feito setup do projeto e as configurações feitas nas receitas terraform.

####  `entregaveis/testes_analises.md"
Por fim aqui é apresentado os testes com os resultados e análises

## Os entregáveis estão descritos nos dois arquivos:
![Instalação e configuração](project/entregaveis/install_config.md)

![Testes, resultados e análises](project/entregaveis/testes_analises.md)
