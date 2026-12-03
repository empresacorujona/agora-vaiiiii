# 2 PROBLEMA E DELIMITAÇÃO

O problema de projeto é como organizar, em uma interface web simples, etapas iniciais que costumam ficar separadas: localizar uma unidade, expressar uma preferência de atendimento e rever o registro posteriormente. A questão de pesquisa aplicada é: **como uma aplicação web pode apoiar a descoberta de hospitais e o registro de uma solicitação sem induzir o usuário a confundi-la com uma consulta confirmada?**

O escopo observado inclui cadastro e login, busca de hospitais por dados do OpenStreetMap quando há coordenadas, formulário de solicitação, listagem e cancelamento de registros futuros, e área para iniciar doações. O código utiliza Flask, SQLAlchemy e SQLite por padrão, com suporte configurável a PostgreSQL. Serviços externos incluem SMTP, Google OAuth opcional, Nominatim e Mercado Pago.

O projeto não mantém cadastro próprio de hospitais, não consulta disponibilidade, não transmite a solicitação à unidade, não confirma atendimento, não contém prontuário ou diagnóstico e não oferece aconselhamento clínico. A integração de pagamento depende de credenciais e configuração operacional; sem elas, o checkout informa indisponibilidade. A análise mercadológica é exploratória e não apresenta projeções financeiras como se fossem resultados medidos.

O problema pode ser dividido em três dimensões: informacional, pois os resultados precisam ser claros e atuais; transacional, porque um registro local não é uma reserva hospitalar; e de confiança, porque o paciente precisa saber quais dados são coletados e quem responde por cada etapa. O protótipo atua parcialmente nas duas primeiras e ainda não resolve a coordenação institucional.

A proposição de que reunir descoberta e organização pessoal reduz fricção é uma hipótese de produto, não um resultado comprovado. Para testá-la seriam necessários estudos de tarefa e observação de um processo real, comparando compreensão e esforço. A delimitação impede extrapolar os achados para toda a rede hospitalar.
