# Instalação e Configuração

## Instalação
 - No projeto foi utilizado o terraform para provisionar a infra na AWS;
 - Para facilitar: pre_requisitos.sh é um shell script para instalação dos pré requisitos para executar este projeto no Linux Ubuntu. A configuração do AWS cli com as chaves necessárias deverá ser feita manualmente por quem quiser executar o projeto;
 - Os recursos utilizados foram: SQS para mensagens, SNS para notificar alertas, CloudWatch para configurar alertas e monitoramento, Lambda para "triggar" o producer_sqs.py e consumer_sqs.py. 
 
## Configurações

### `modules/lambda/producer_sqs.py` e `modules/lambda/consumer_sqs.py`
 - Para a correta execução dos scripts python (producer_sqs.py e consumer_sqs.py) pelo lambda, foi adicionado aos dois scripts o parametro "def lambda_handler(event, context):";
 - Estes dois arquivos foram empacotados em extensão zip. também é requerido pelo lambda. Eles estão na raiz do projeto.

### Lambda
 - o recurso "aws_lambda_function" "consumer_sqs" é a função responsável por consumir as mensagens;
 - resource "aws_lambda_function" "producer_sqs": Define a função Lambda para produzir mensagens para a fila SQS;
 - ambas funções utilizam os scripts fornecidas no desafio, com as alterações específicadas no tópico anterior.

### SQS
 - Utilizei o nome da fila de "fila_stone" para facilitar a interpretação;
 - Delay de mensagens enviadas está sendo utilizado o padrão que é de zero segundos, ou seja não haverá atrasos;
 - Tamanho máximo das mensagens (max_message_size) que está setado 262144 bytes (256kb) valor máximo permitido pelo SQS;
 - Tempo de retenção de mensagem é de 1 dia (86400 segundos);
 - Tentativas maximas de reenvio de mensagens antes de ir para a fila Dead Letter é 5 vezes.

### CloudWatch - Graficos
 - Foi criado um dashboard (MonitoramentoTesteStone) dedicado para este desafio, para auxiliar na visualização da metrica e dos testes. 
 - Em metrics é possível verificar as metricas que escolhi para que fossem produzidos os gráficos;
 - Número de mensagens recebidas auda a monitorar o volume/trafego de mensagens que são recebidas pela fila;
 - A idade da mensagem mais antiga auxilia na identificação de atrasos no processamento;
 - Número de mensagens deletadas, trará a visão do sucesso do processamento;
 - Algumas métricas das funções lambdas também são extraídas: Quantas vezes é acionado, número de erros, duração. Ajuda a identificar se está executando corritamente e também se existe algum problema de desempenho;
 - Também é monitorado os acionamentos de alertas, isso facilita durante a execução do desafio se estamos conseguindo simular excessos, para um ambiente produtivo podemos entender se temos falhas excessivas em nosso sistema ou se tem problemas que estão sendo ignorados.

 ### CloudWatch - Logs
 - Quando for feito teste de envio de mensagem ustilizando o script de Producer via Lambda será gerado um log group chamado "/aws/lambda/producer_sqs" dentro do CloudWatch;
 - OBSERVAÇÃO: Se for feito o envio via AWS CLI (local) como está no script aqui no repositorio do projeto (modules/scripts/envio_de_mensagem_awscli.sh) não será gerado o grupo de log informado anteriormente;
 - Porém independentemente de onde forem enviadas as mensagens (por lambda ou pelo aws cli), todos ativarão o log group do Cloudwatch chamado "/aws/lambda/consumer_sqs" dentro do CloudWatch. Este será responsável por apresentar o log do processamento da mensagem.

### CloudWatch - Alerta
 - O alerta "QuantidadeMensagemExcedida" está configurado com GreaterThanThreshold e será acionado,  imediatamente (evaluation_periods = 1), toda vez que atingir o limite (treshold), que estipulamos no alerta, de mensagens recebidas. A métrica utilizada no alerta é ApproximateNumberOfMessagesVisible;

### SNS
 - A configuração do recurso está no main.tf da raiz. Basicamente crio ele com o nome; "sqs_alarm_topic_stone". Ele será responsável por notificar o email com os alertas configurados.
