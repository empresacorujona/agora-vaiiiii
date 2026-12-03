# 15 SOLICITAÇÃO E ACOMPANHAMENTO

O formulário aceita uma unidade selecionada, uma especialidade pertencente a uma lista fechada, data e hora em formato esperado. O servidor valida novamente cada campo, recusa data anterior ao dia atual, hora malformada e horário passado no mesmo dia, e trata colisão de banco com mensagem de retorno. O registro é mostrado como uma solicitação na tela posterior e na área do paciente.

O usuário pode cancelar um registro futuro por uma rota POST protegida por CSRF. A consulta é localizada pelo identificador e pelo usuário autenticado, limitando a ação ao titular da sessão. Registros passados não podem ser cancelados pelo fluxo descrito. Não há status de confirmação, disponibilidade externa, motivo de cancelamento, notificação à unidade ou agenda por profissional.

Para operação real, seria preciso cadastrar organizações com autorização, sincronizar disponibilidade e definir a fonte oficial de verdade. Uma máquina de estados poderia distinguir rascunho, enviada, recebida, confirmada, recusada, cancelada e concluída, mas cada estado exige evento e responsável claros. Até isso existir, manter a linguagem de “solicitação” e instruir o contato direto evita que o paciente adie cuidados acreditando possuir uma consulta marcada.

Um modelo futuro poderia exigir que a unidade confirme o recebimento, associe a solicitação à agenda e devolva resultado com prazo e canal de contato. Isso pressupõe acordo sobre horário de operação, duplicidade, indisponibilidade, cancelamento e solicitações sem resposta. Sem protocolo, uma fila digital paralela pode aumentar a incerteza.

Indicadores para um piloto incluem proporção de registros recebidos, tempo até resposta, solicitações sem retorno, cancelamentos e compreensão do estado pelo paciente. Métricas devem ser definidas antes da coleta, com denominadores claros. Até existir integração verificada, esses indicadores não podem ser reportados como resultados do OwlConvenial.
