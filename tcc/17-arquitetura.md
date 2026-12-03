# 10 ARQUITETURA

O aplicativo segue uma arquitetura web de servidor: o navegador envia requisições HTTP, as rotas Flask validam sessão e parâmetros, a camada ORM consulta ou altera o banco, e os templates Jinja produzem HTML. Os blueprints agrupam autenticação, hospitais e doações. Um serviço de e-mail encapsula o envio de mensagens, enquanto o serviço OAuth configura o login Google quando credenciais existem.

As integrações externas são chamadas pelo backend. Nominatim fornece resultados de busca; um servidor SMTP envia códigos e mensagens; Google OAuth pode autenticar usuários vinculados; e a API do Mercado Pago cria preferências e consulta pagamentos. Isso mantém credenciais fora do navegador, mas cria dependência de disponibilidade, limites, políticas e configuração desses provedores.

O banco padrão é SQLite, útil para execução local. PostgreSQL pode ser configurado por URL de conexão para ambiente compartilhado. O startup chama `db.create_all()` e tenta acrescentar colunas compatíveis com versões locais. Essa estratégia auxilia evolução inicial, porém não substitui migrações versionadas, revisão de esquema, backup ou procedimento de rollback em produção.

**Fluxo lógico:** navegador → Flask/blueprints → modelos SQLAlchemy → banco; Flask → serviços externos (e-mail, mapas, identidade e pagamento).

No fluxo de solicitação, o navegador envia o formulário; a proteção global verifica CSRF; a rota valida sessão e campos; o ORM persiste o registro; e a restrição do banco impede colisões no intervalo modelado. A validação no servidor continua necessária mesmo quando existe validação no navegador, pois requisições podem ser construídas fora da interface.

No fluxo financeiro, o sistema cria uma preferência e associa a resposta do provedor ao registro. Depois, consulta o pagamento ou processa webhook assinado. O retorno do navegador não é prova suficiente. Como serviços externos participam de operações importantes, falhas precisam gerar estados observáveis e permitir reconciliação.
