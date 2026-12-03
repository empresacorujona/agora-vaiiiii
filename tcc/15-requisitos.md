# 8 REQUISITOS DO SISTEMA

Os requisitos funcionais observáveis são: permitir cadastro com e-mail ou telefone; validar dados básicos; autenticar por senha; confirmar e-mail por código; enviar código adicional de login para contas com endereço confirmado; permitir vínculo opcional de Google a conta existente; pesquisar hospitais próximos a coordenadas fornecidas; registrar unidade, especialidade, data e hora; listar e cancelar solicitação futura do próprio usuário; e iniciar doação quando a integração estiver configurada.

Entre os requisitos não funcionais deduzidos estão: proteger ações POST contra CSRF; manter senhas com hash bcrypt; armazenar valores monetários em centavos; validar entradas no servidor; usar HTTPS em implantação; proteger segredos por variáveis de ambiente; limitar tentativas de códigos; preservar a confidencialidade dos dados; e responder de modo compreensível quando um serviço externo falhar.

Requisitos pendentes incluem gestão de disponibilidade real, confirmação e notificações da unidade, recuperação de conta robusta, verificação por SMS se telefone for aceito como canal, migrações versionadas, registros de auditoria proporcionais, políticas de retenção, acessibilidade testada, monitoramento e plano de continuidade. A priorização deve considerar risco ao usuário, valor e dependências externas, em vez de expandir funcionalidades sem validar o fluxo central.

Para tornar os requisitos verificáveis, convém associar critérios de aceitação. Uma consulta pessoal só deve ser exibida ao titular autenticado; uma data passada não deve ser gravada; e a tela após envio deve explicar que o hospital ainda precisa confirmar disponibilidade. Integrações precisam prever timeout e indisponibilidade do provedor.

É útil separar melhorias independentes de dependências institucionais. Mensagens de estado e busca manual podem evoluir sem acordo hospitalar. Confirmação automatizada depende de parceiro, fonte de agenda, identificação da unidade e definição de responsabilidade.
