# 9 JORNADA E REGRAS DE NEGÓCIO

A jornada começa na criação da conta e na autenticação. Depois de entrar, o paciente abre a busca e fornece coordenadas; o servidor consulta o serviço geográfico, ordena resultados por distância aproximada e apresenta até dez opções. Ao escolher uma unidade, o formulário recebe o nome escolhido e permite indicar especialidade, data e hora. A aplicação valida a solicitação e a registra associada ao usuário. A área pessoal permite rever os registros e cancelar os que ainda não passaram.

O limite semântico da jornada é crítico: o sistema persiste uma preferência, não uma vaga hospitalar. A tela de confirmação informa que a disponibilidade deve ser confirmada diretamente com a unidade. Logo, no vocabulário do produto, “solicitação” descreve melhor o resultado que “agendamento confirmado”. A comunicação precisa repetir essa distinção em listagens, mensagens e notificações futuras.

As regras atuais rejeitam datas passadas, horários malformados ou posteriores ao limite definido no código, e colisões na combinação de hospital, data e hora quando a restrição única está presente. Não há calendário de funcionamento por hospital, duração de consulta ou capacidade por especialidade. Essas regras são protetivas para a entrada, mas não representam a agenda real de um estabelecimento.

Há dois desfechos distintos. A jornada existente termina com registro local e organiza uma intenção. Uma jornada institucional exigiria encaminhamento, recebimento, análise de disponibilidade, resposta e comunicação ao paciente. A interface não deve usar o mesmo sinal visual para ambos, pois uma mensagem de sucesso pode ser interpretada como confirmação apesar de uma ressalva secundária.

Falhas de busca, coordenadas inválidas, sessão expirada, indisponibilidade de e-mail, colisão de horário e cancelamento de registro inexistente também fazem parte da experiência. Uma especificação futura deve definir respostas para esses casos e a preservação segura dos dados preenchidos.
