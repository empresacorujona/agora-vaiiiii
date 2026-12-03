# 22 OPERAÇÃO, QUALIDADE E GOVERNANÇA

O README orienta execução local, configuração de SQLite ou PostgreSQL, SMTP, OAuth Google e Mercado Pago. Também alerta que o servidor integrado do Flask é destinado ao desenvolvimento. Um ambiente real requer servidor WSGI, domínio, TLS, gestão segura de segredos, atualização de dependências, backups e monitoramento de disponibilidade. Serviços externos devem possuir timeout, tratamento de falha e plano de contingência.

A qualidade deve ser acompanhada por testes automatizados de cadastro, autenticação, tentativas de código, isolamento entre usuários, criação e cancelamento de solicitações, colisões de horário e estados de pagamento. Integrações devem ser simuladas em testes e verificadas em sandbox antes de produção. Métricas operacionais úteis incluem erros por rota, tempo de resposta e falhas externas, sempre sem incluir CPF ou conteúdo sensível nos logs.

Migrações versionadas devem substituir alterações ad hoc no startup. Um processo de mudança deve verificar compatibilidade, backup e rollback. A equipe deve designar responsáveis por incidentes, solicitações de titulares, suporte e atualização das informações. A existência de uma lista de requisitos no repositório fornece um roteiro inicial, mas execução, evidências e critérios de aceitação ainda precisam ser estabelecidos.

Indicadores técnicos iniciais podem incluir disponibilidade, latência percentil 95, erros por rota, falhas de dependências e sucesso de restauração de backup. Indicadores de produto podem incluir conclusão da busca, abandono do formulário e compreensão do estado. Cada métrica precisa de definição, fonte, responsável e período; telemetria deve ser minimizada e agregada quando possível.

Operação também exige procedimentos para indisponibilidade do banco, serviço geográfico, SMTP e pagamento. O dimensionamento da infraestrutura deve ocorrer após conhecer volume e requisitos; o repositório não sustenta afirmações de capacidade ou nível de serviço.
