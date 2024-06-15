# Testes, resultados e análises

Foram feitos alguns testes que envolvem o desempenho do processamento das mensagens. É necessario alinharmos que a configuração de memória padrão do AWS Lamba é `128 MB`e em nenhum momento chegou a este limite, ou seja não foi por falta de recurso de memória.

## Testes com configurações padrões
Nesta etapa o teste foi feito com as configurações padrões as quais implementei a receita terraform. O resultado foi o retorno `timed out` independente ser uma ou mais mensagens.

Conforme a imagem abaixo, no gráfico `Lambda invocations, Errors, Duration, Throttles`, o tempo de duração no consumer (consumer_duration) das mensagens tem excedido os `3 segundos` que é padrão da função lambda.

![Gráfico baseado nos limites padrões de configuração](grafico_limite_timeout_padrao_consumer.png)

Agora a imagem a seguir, mostra o log do CloudWatch informando o timed out ao executar a mensagem nas condições padrões.

![Log baseado nos limites padrões de configuração](log_limite_padrao_timeout_consumer.png)

#### Isso pode indicar que o processamento das mensagens pelo consumer, não está sendo feito de forma eficiente. Possivelmente há a necessidade de melhorias no script consumer_sqs.py

## Testes aumentando o time out sdo lambda function 
Para dar mais clareza, inseri a tag timeout na configuração do recurso aws_lambda_function do consumer. Ali setei para `60 segundos`.

![Tag time out configurada no consumer](tag_time_out.png)

O resultado foi uma redução considerável dos timeouts. Com poucas mensagens não houveram time outs. Voltamos a ter o comportamento de time outs ao fazer teste de envio em massa dee mensagens ao mesmo tempo, Conforme exibido nas imagens abaixo:

![Gráfico após aumento do limite de time out](grafico_apos_aumento_limite_timeout_consumer.png)

![Log após aumento do limite de time out](log_apos_aumento_limite_timeout_consumer.png)

#### Aqui temos uma percepção da necessidade de melhoria do script do consumer, para que possa suportar volume maior de mensagens e também que realize o processamento de forma mais eficiente.


## Melhorias futuras
É necessário enter o sistema ao qual essa mensageria serviria. porém algumas melhorias  podem ser feitas ao script consumer_sqs.py que poderiam melhorar a entrega:
 - `MaxNumberOfMessages`: Caso o sistema permita, processar mais mensagens ao mesmo tempo ajudaria quando houver um grande volume;
 - `Tratamento de excessões`: Isso ajudaria caso mensagens deem erros ao serem processadas, não interromperia o processamento de outras;
 - `Estudo para utilização de outro recurso`: Talvez utilizar lambda com SQS não seja o recurso mais adequado para o processamento das mensagens. Avaliar outros recursos seria uma opção. 
 - `Script executando em lambda`: O script possivelkmente não foi preparado para ser executado pelo Lambda, usar loop (`While true` não é uma boa prática). Talvez isso possa impactar na perfomance também,