# 16 DOAÇÕES

A área de doações permite ao usuário autenticado informar um valor entre R$ 1,00 e R$ 100.000,00, com até duas casas decimais. O valor é convertido para centavos antes de persistir. Com token configurado, o backend cria uma preferência de checkout no Mercado Pago, associa uma referência externa à doação e redireciona o usuário ao provedor. Erros de início ficam registrados como falha de checkout.

O retorno do navegador não é tratado isoladamente como prova de pagamento. A aplicação consulta o provedor quando recebe um identificador de pagamento e confere referência, valor e moeda. O webhook valida assinatura HMAC, consulta o pagamento no servidor do provedor, confere referência e valor, e então atualiza o status. Essa arquitetura reconhece o provedor como origem da confirmação.

O checkout continua indisponível sem credenciais. A configuração de produção exige URL pública HTTPS, segredo, credenciais apropriadas, testes no ambiente sandbox, monitoramento e procedimento para pagamentos repetidos, estornos e divergências. A página explica que o status muda após confirmação do provedor. A função de doação é um mecanismo de apoio ao projeto, não uma receita comprovada nem garantia de sustentabilidade financeira.

Transparência também é requisito: antes de solicitar contribuição, a organização responsável deve informar quem recebe os valores, a finalidade e como serão aplicados. Não se deve sugerir que a doação garante atendimento ou benefício clínico. Recibos, tributos, reembolsos e responsabilidades contratuais devem receber orientação apropriada antes da produção.

O provedor pode reenviar notificações, e respostas podem chegar fora de ordem. O tratamento deve preservar histórico das transições e impedir que atualização antiga reverta estado terminal. Os registros guardam status e identificador do pagamento; uma trilha de eventos pode facilitar auditoria, observada a minimização de dados.
