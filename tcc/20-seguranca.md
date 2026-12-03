# 13 IDENTIDADE E SEGURANÇA

O cadastro valida formato e tamanho de campos e usa bcrypt para guardar o hash da senha. Contas com e-mail seguem confirmação por código; o login de contas com e-mail confirmado solicita outro código de seis dígitos, com expiração de dez minutos, limite de tentativas e intervalo entre reenvios. O hash do código é comparado em tempo constante. Para telefone sem e-mail, ainda não há confirmação por SMS; a documentação reconhece essa diferença de proteção.

As requisições POST verificam token CSRF, exceto o endpoint de webhook, que possui verificação própria de assinatura. Os cookies de sessão são HTTPOnly e SameSite Lax; `Secure` depende de URL HTTPS. A chave da sessão deve vir do ambiente e é obrigatória fora do modo de depuração. A autenticação Google é opcional e vincula a conta existente, de acordo com as regras no código.

Esses controles são evidência de implementação, não auditoria de segurança. Recomenda-se revisão profissional de autenticação, limitação de requisições por IP/conta, proteção contra enumeração, rotação de segredos, política de senha e sessão, gestão de dependências, logs sem dados pessoais e resposta a incidentes. O servidor embutido de desenvolvimento não deve ser usado como servidor de produção.

Uma análise preliminar de ameaças considera tomada de conta por senha reutilizada ou código interceptado; abuso automatizado de formulários; acesso aos dados de outra pessoa; falsificação de notificação financeira; exposição de segredo; e indisponibilidade de provedor. Há controles para parte dos cenários — bcrypt, associação da consulta ao usuário, CSRF e assinatura de webhook —, mas sua cobertura precisa ser verificada no ambiente real.

O webhook exige defesa em profundidade: validar assinatura, consultar o pagamento na API, comparar referência, valor e moeda e processar reenvios de forma idempotente. Logs devem evitar tokens, códigos, CPF e payloads completos. Um plano de incidente deve definir contenção, preservação de evidências e comunicação aos responsáveis conforme a legislação.
