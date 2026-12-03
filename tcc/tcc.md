<!-- PAGE 01-capa -->
# OWLCONVENIAL: PLATAFORMA WEB DE APOIO À BUSCA DE HOSPITAIS E À SOLICITAÇÃO DE ATENDIMENTO

**Trabalho de conclusão de curso**

Autor(a): **[NOME DO(A) AUTOR(A)]**  
Instituição: **[NOME DA INSTITUIÇÃO]**  
Curso: **[NOME DO CURSO]**

Cidade: **[CIDADE]**  
2026


---

<!-- PAGE 02-folha-de-rosto -->
# FOLHA DE ROSTO

**[NOME DO(A) AUTOR(A)]**

**OwlConvenial: plataforma web de apoio à busca de hospitais e à solicitação de atendimento**

Trabalho de conclusão de curso apresentado ao curso de **[CURSO]**, da **[INSTITUIÇÃO]**, como requisito parcial para obtenção do título de **[TÍTULO]**.

Orientador(a): **[NOME DO(A) ORIENTADOR(A)]**

**[CIDADE]**  
2026


---

<!-- PAGE 03-folha-de-aprovacao -->
# FOLHA DE APROVAÇÃO

**[NOME DO(A) AUTOR(A)]**

**OwlConvenial: plataforma web de apoio à busca de hospitais e à solicitação de atendimento**

Trabalho de conclusão de curso apresentado ao curso de **[CURSO]**, da **[INSTITUIÇÃO]**, como requisito parcial para obtenção do título de **[TÍTULO]**.

Aprovado em: ____ / ____ / ______

**Banca examinadora**

- __________________________________ — Orientador(a), [Instituição]
- __________________________________ — Avaliador(a), [Instituição]
- __________________________________ — Avaliador(a), [Instituição]


---

<!-- PAGE 04-resumo -->
# RESUMO

Este trabalho apresenta o OwlConvenial, uma aplicação web desenvolvida em Python com Flask para apoiar etapas iniciais da jornada de acesso a serviços hospitalares. O sistema permite criar uma conta de paciente, autenticar-se, consultar resultados de hospitais obtidos por meio do OpenStreetMap, registrar uma solicitação de horário e acompanhá-la em uma área pessoal. A aplicação também possui uma área de doações com integração preparada para o Mercado Pago, condicionada à configuração de credenciais. O estudo descreve o problema, os requisitos, a arquitetura, o modelo de dados, os principais fluxos e aspectos de segurança e privacidade. A abordagem é um estudo aplicado de caráter descritivo, baseado na inspeção da implementação existente e em pesquisa documental. O produto demonstra viabilidade técnica para organizar uma interface de descoberta e registro, mas não consulta agendas hospitalares nem confirma consultas; essa distinção é central para evitar expectativas indevidas. A análise de mercado identifica oportunidade potencial em experiências digitais de navegação em saúde, sem estimar faturamento ou participação sem pesquisa primária. Conclui-se que o protótipo oferece uma base funcional para validação com usuários e instituições, condicionada a melhorias de integração, acessibilidade, governança de dados, operação e avaliação empírica.

**Palavras-chave:** saúde digital; Flask; acesso à saúde; experiência do paciente; aplicação web.


---

<!-- PAGE 05-abstract -->
# ABSTRACT

This paper presents OwlConvenial, a web application built with Python and Flask to support early stages of the journey to hospital services. The system allows patients to create an account, sign in, view hospital search results obtained through OpenStreetMap, submit a time request, and review it in a personal area. It also provides a donation area prepared for Mercado Pago integration, subject to credential configuration. The study describes the problem, requirements, architecture, data model, key workflows, and security and privacy considerations. It is an applied, descriptive case study based on inspection of the existing implementation and documentary research. The product demonstrates technical feasibility for organizing a discovery and request interface, but it neither reads hospital schedules nor confirms appointments; this distinction is essential to prevent misleading expectations. The market analysis identifies a potential opportunity in digital health navigation without estimating revenue or market share in the absence of primary research. The conclusion is that the prototype provides a basis for validation with users and institutions, subject to improvements in integrations, accessibility, data governance, operations, and empirical evaluation.

**Keywords:** digital health; Flask; access to healthcare; patient experience; web application.


---

<!-- PAGE 06-lista-de-siglas -->
# LISTA DE SIGLAS

- **ABNT** — Associação Brasileira de Normas Técnicas
- **API** — Application Programming Interface
- **CPF** — Cadastro de Pessoas Físicas
- **CSRF** — Cross-Site Request Forgery
- **HTML** — HyperText Markup Language
- **IBGE** — Instituto Brasileiro de Geografia e Estatística
- **LGPD** — Lei Geral de Proteção de Dados Pessoais
- **MVC** — Model–View–Controller
- **OSM** — OpenStreetMap
- **SUS** — Sistema Único de Saúde
- **TIC** — Tecnologia da Informação e Comunicação
- **TLS** — Transport Layer Security
- **UI** — User Interface
- **UX** — User Experience
- **WSGI** — Web Server Gateway Interface

Nesta monografia, “solicitação de horário” designa o registro feito pelo paciente na plataforma. Não significa uma reserva confirmada pelo hospital. “Saúde digital” é usada em sentido amplo para recursos digitais que apoiam informação e acesso, sem sugerir prestação de assistência clínica pelo OwlConvenial.


---

<!-- PAGE 07-sumario -->
# SUMÁRIO

1. Introdução e contexto — p. 8  
2. Problema e delimitação — p. 9  
3. Justificativa — p. 10  
4. Objetivos — p. 11  
5. Fundamentação teórica — p. 12  
6. Metodologia — p. 13  
7. Público e escopo — p. 14  
8. Requisitos do sistema — p. 15  
9. Jornada e regras de negócio — p. 16  
10. Arquitetura — p. 17  
11. Tecnologias — p. 18  
12. Dados e persistência — p. 19  
13. Identidade e segurança — p. 20  
14. Busca de hospitais — p. 21  
15. Solicitação e acompanhamento — p. 22  
16. Doações — p. 23  
17. Interface e acessibilidade — p. 24  
18. Mercado e contexto — p. 25  
19. Modelo de negócio e validação — p. 26  
20. Análise estratégica — p. 27  
21. Privacidade e ética — p. 28  
22. Operação e qualidade — p. 29  
23. Roadmap — p. 30  
24. Considerações finais — p. 31  
Referências — p. 32


---

<!-- PAGE 08-introducao -->
# 1 INTRODUÇÃO E CONTEXTO

Encontrar informações confiáveis sobre serviços de saúde pode exigir que uma pessoa navegue por fontes diferentes, identifique unidades próximas e confirme diretamente quais serviços estão disponíveis. Uma interface digital pode reduzir parte desse esforço ao reunir informação de localização, seleção de especialidade e registro de uma intenção de atendimento. Essa contribuição é informacional e operacional; não substitui triagem, orientação profissional, regulação pública ou sistemas oficiais de agendamento.

O OwlConvenial é um projeto acadêmico de aplicação web que reúne esses elementos em um único fluxo. Pessoas cadastradas podem buscar hospitais, abrir um formulário com a unidade escolhida, selecionar uma especialidade, data e horário, e consultar seus registros na área do paciente. Há também autenticação com senha e fatores adicionais por e-mail para contas elegíveis, além de uma área de doações.

Este trabalho analisa a implementação existente e situa sua proposta em um cenário de expansão dos serviços digitais. A PNAD Contínua TIC do IBGE informa que 89,2% das pessoas com dez anos ou mais utilizaram a internet em 2024; o celular foi o equipamento predominante entre quem acessou a rede (IBGE, 2025). Esse dado contextualiza o canal móvel, mas não prova demanda pelo produto nem elimina barreiras de conectividade e letramento digital.

O recorte é sociotécnico: considera código, experiência de uso e relações com fornecedores externos. Em serviços ligados à saúde, o significado de termos como “agendamento”, “hospital próximo” e “confirmado” tem consequência prática. A análise distingue resultado técnico de resultado social: um registro no banco não demonstra que a unidade recebeu a solicitação ou que o paciente obteve atendimento. Os capítulos percorrem problema, requisitos, arquitetura, segurança, experiência e mercado antes de sintetizar limites e prioridades.


---

<!-- PAGE 09-problema -->
# 2 PROBLEMA E DELIMITAÇÃO

O problema de projeto é como organizar, em uma interface web simples, etapas iniciais que costumam ficar separadas: localizar uma unidade, expressar uma preferência de atendimento e rever o registro posteriormente. A questão de pesquisa aplicada é: **como uma aplicação web pode apoiar a descoberta de hospitais e o registro de uma solicitação sem induzir o usuário a confundi-la com uma consulta confirmada?**

O escopo observado inclui cadastro e login, busca de hospitais por dados do OpenStreetMap quando há coordenadas, formulário de solicitação, listagem e cancelamento de registros futuros, e área para iniciar doações. O código utiliza Flask, SQLAlchemy e SQLite por padrão, com suporte configurável a PostgreSQL. Serviços externos incluem SMTP, Google OAuth opcional, Nominatim e Mercado Pago.

O projeto não mantém cadastro próprio de hospitais, não consulta disponibilidade, não transmite a solicitação à unidade, não confirma atendimento, não contém prontuário ou diagnóstico e não oferece aconselhamento clínico. A integração de pagamento depende de credenciais e configuração operacional; sem elas, o checkout informa indisponibilidade. A análise mercadológica é exploratória e não apresenta projeções financeiras como se fossem resultados medidos.

O problema pode ser dividido em três dimensões: informacional, pois os resultados precisam ser claros e atuais; transacional, porque um registro local não é uma reserva hospitalar; e de confiança, porque o paciente precisa saber quais dados são coletados e quem responde por cada etapa. O protótipo atua parcialmente nas duas primeiras e ainda não resolve a coordenação institucional.

A proposição de que reunir descoberta e organização pessoal reduz fricção é uma hipótese de produto, não um resultado comprovado. Para testá-la seriam necessários estudos de tarefa e observação de um processo real, comparando compreensão e esforço. A delimitação impede extrapolar os achados para toda a rede hospitalar.


---

<!-- PAGE 10-justificativa -->
# 3 JUSTIFICATIVA

O tema é relevante porque a digitalização de serviços pode facilitar tarefas administrativas, mas também cria riscos quando informação incompleta parece representar uma confirmação institucional. O projeto oferece um caso concreto para estudar tanto os benefícios de uma jornada concentrada quanto o dever de comunicar limites com clareza. Seu valor acadêmico está em integrar engenharia de software, experiência do usuário, serviços geográficos, autenticação e reflexão sobre dados pessoais.

No Brasil, iniciativas federais de saúde digital buscam organizar o uso de tecnologia, informação e serviços em apoio à população e à gestão. A Estratégia de Saúde Digital para o Brasil 2020–2028 foi instituída pela Portaria GM/MS nº 3.632/2020. Essa política é contexto setorial, não vínculo nem certificação do OwlConvenial. A proposta do projeto é mais restrita: facilitar descoberta e registro, sem integrar-se ao SUS ou a hospitais.

A escolha de avaliar o produto como protótipo evita confundir funcionalidades implementadas com impacto comprovado. A aplicação ainda precisa de validação com pacientes e unidades, testes sistemáticos, definição de governança e integração operacional antes de qualquer afirmação de melhoria em acesso ou redução de filas. Essa postura transforma as lacunas em requisitos de pesquisa e evolução.

Há também uma questão econômica e organizacional a investigar. A digitalização cria valor quando reduz custos, melhora uma etapa valorizada ou facilita coordenação sem transferir trabalho de forma invisível. Uma interface que coleta solicitações pode deslocar a carga para uma equipe hospitalar sem integração e acordo operacional. O benefício precisa ser observado para pacientes e instituições em conjunto.

O caso permite aplicar engenharia de requisitos, modularidade, persistência, segurança e desenho centrado no usuário a um produto que trata dados pessoais. Sua contribuição formativa está em documentar decisões, explicitar riscos e estabelecer critérios para evolução verificável, não na novidade tecnológica isolada.


---

<!-- PAGE 11-objetivos -->
# 4 OBJETIVOS

## 4.1 Objetivo geral

Descrever e analisar o OwlConvenial como protótipo de aplicação web para descoberta de hospitais e registro de solicitações de atendimento, considerando arquitetura, funcionalidades, segurança, privacidade e oportunidade de mercado.

## 4.2 Objetivos específicos

- Identificar os principais fluxos e entidades presentes no código-fonte.
- Explicar a arquitetura e as tecnologias usadas para implementar esses fluxos.
- Avaliar os limites funcionais que afetam a compreensão do usuário, em particular a ausência de confirmação hospitalar.
- Discutir requisitos de segurança e proteção de dados associados ao cadastro e à sessão.
- Situar a proposta no contexto de conectividade e saúde digital no Brasil, distinguindo dados documentais de hipóteses de mercado.
- Propor etapas de validação e evolução que possam tornar o serviço mais confiável e sustentável.

O trabalho não pretende avaliar desfechos clínicos, comprovar aumento de acesso, comparar hospitais, estimar o tamanho financeiro do mercado ou atestar conformidade jurídica. Esses objetivos exigiriam dados e métodos que não estão disponíveis no protótipo analisado.

## 4.3 Questões orientadoras

1. Quais capacidades são confirmadas pela inspeção do código e quais dependem de configuração externa?
2. Que riscos de compreensão surgem quando um registro local pode ser interpretado como marcação efetiva?
3. Quais hipóteses de mercado podem ser formuladas e que dados ainda são necessários para testá-las?

As questões são respondidas por evidência documental: rotas, modelos, configuração, templates e documentação do projeto. Fontes públicas contextualizam o ambiente digital, mas não permitem estimar o mercado do OwlConvenial. Essa relação explicita o alcance das conclusões.


---

<!-- PAGE 12-fundamentacao -->
# 5 FUNDAMENTAÇÃO TEÓRICA

Uma aplicação web de apoio à jornada do paciente pode ser entendida como um serviço de informação: recebe dados, aplica regras de negócio e apresenta uma resposta pela interface. O valor depende da utilidade percebida, da confiabilidade dos dados, da acessibilidade e da integração com os processos reais das organizações. A interface, isoladamente, não remove a necessidade de coordenação entre paciente e prestador.

Em sistemas web, a separação entre rotas, modelos de persistência e templates ajuda a organizar responsabilidades. No OwlConvenial, as rotas Flask controlam solicitações HTTP; os modelos SQLAlchemy descrevem entidades relacionais; e templates Jinja renderizam páginas HTML. Serviços externos ampliam capacidades sem que o projeto hospede todos os dados geográficos ou financeiros.

Saúde digital é um campo amplo que inclui informação, conectividade e serviços centrados no usuário. A Estratégia de Saúde Digital brasileira destaca governança, informatização, protagonismo do usuário e interoperabilidade como frentes relevantes (BRASIL, 2020). Para este estudo, esses princípios orientam questões de evolução, mas não são alegações de que o protótipo satisfaça padrões nacionais de integração ou operação em saúde.

Interoperabilidade exige que sistemas diferentes troquem informações preservando seu significado; armazenar o nome de uma unidade em texto não constitui integração com o hospital. Usabilidade depende da eficácia, eficiência e satisfação de pessoas em tarefas e contextos específicos, não podendo ser inferida apenas pela aparência das telas.

Também se aplica a minimização de dados: cada atributo coletado deve ter finalidade clara e ser necessário à tarefa. Esses conceitos são critérios de análise, não certificação de conformidade. O estudo examina o que o repositório demonstra; avaliações institucionais e jurídicas ficam fora de seu escopo.


---

<!-- PAGE 13-metodologia -->
# 6 METODOLOGIA

Adotou-se um estudo de caso aplicado e descritivo, com inspeção do repositório fornecido, leitura do README, dos modelos de dados, das rotas, dos serviços e dos templates. O levantamento foi organizado por jornadas: acesso à conta, busca, solicitação, acompanhamento e doação. Em seguida, as funcionalidades foram comparadas com as limitações declaradas pelo próprio projeto, para evitar atribuir ao sistema capacidades que ainda não existem.

A contextualização setorial baseia-se em pesquisa documental de fontes institucionais, incluindo IBGE, Ministério da Saúde e legislação federal. A análise de mercado é exploratória: combina tendências públicas e inferências sobre possíveis usuários e parceiros, sem amostra de entrevistas, dados de utilização, contratos, preços ou validação de concorrentes. As propostas de produto são hipóteses para pesquisa futura.

Não foram conduzidos testes com participantes, experimentos de usabilidade, auditoria de segurança, avaliação de acessibilidade certificada, benchmark de desempenho nem teste de integração com credenciais reais. Portanto, a monografia documenta o desenho e o potencial do protótipo, mas não reivindica eficácia, conformidade ou prontidão produtiva. A versão final acadêmica deve acrescentar identificação institucional, orientação, revisão bibliográfica exigida pelo curso e resultados empíricos caso sejam coletados.

O procedimento compreendeu inventário dos arquivos e componentes executáveis; mapeamento das rotas aos fluxos apresentados; comparação entre comportamento, modelos e README; e classificação dos achados como capacidade implementada, dependente de configuração ou oportunidade de evolução. Essa classificação reduz o risco de descrever como existente uma função apenas planejada.

Como o objeto foi observado em um único repositório, os resultados não representam todos os ambientes ou versões. Uma replicação deve registrar versão, ambiente e critérios de inspeção. Credenciais e dados reais não são reproduzidos. Pesquisa com participantes deve prever consentimento, proteção da identidade e aprovação ética quando exigida pela instituição.


---

<!-- PAGE 14-publico-escopo -->
# 7 PÚBLICO E ESCOPO

O público de projeto mais diretamente atendido é a pessoa que deseja localizar uma unidade hospitalar e organizar uma solicitação inicial a partir do navegador. Uma segunda parte interessada possível é a instituição que queira receber solicitações digitais; esse grupo ainda não possui painel, integração ou conta institucional no produto. A presença de usuários com diferentes níveis de conectividade, literacia, idade e necessidades de acessibilidade precisa ser considerada em validação futura.

O protótipo exige autenticação para buscar hospitais e usar as funções pessoais. O cadastro reúne nome, CPF, gênero, nascimento e pelo menos um canal de contato. A área pessoal apresenta os dados cadastrais e solicitações vinculadas à conta. Isso permite personalização básica, mas aumenta a responsabilidade sobre coleta, acesso, segurança e retenção.

O sistema deve ser apresentado como ferramenta administrativa de apoio. Não é serviço de emergência, rede credenciada, sistema de regulação, prontuário eletrônico ou prestador clínico. A interface deve orientar contato direto com o hospital e deixar visível que a disponibilidade precisa ser confirmada pela unidade. Em contexto de urgência, o usuário deve recorrer aos canais públicos locais apropriados; o produto não faz avaliação da situação clínica.

Para pesquisa futura, podem ser estudados três perfis, ainda não validados como personas: pessoa que busca informação pelo celular; familiar que auxilia alguém e precisa entender quem recebe os dados; e atendente institucional que avalia se solicitações externas cabem no fluxo de trabalho. Entrevistas devem verificar tarefas, canais usados e razões de abandono, sem presumir preferência pelo atendimento digital.

O escopo inclui informação geográfica e registros administrativos, não conteúdo clínico. Se uma evolução incorporar sintomas, exames ou documentos, será necessária nova análise de finalidade, risco, governança e base legal, além de controles proporcionais.


---

<!-- PAGE 15-requisitos -->
# 8 REQUISITOS DO SISTEMA

Os requisitos funcionais observáveis são: permitir cadastro com e-mail ou telefone; validar dados básicos; autenticar por senha; confirmar e-mail por código; enviar código adicional de login para contas com endereço confirmado; permitir vínculo opcional de Google a conta existente; pesquisar hospitais próximos a coordenadas fornecidas; registrar unidade, especialidade, data e hora; listar e cancelar solicitação futura do próprio usuário; e iniciar doação quando a integração estiver configurada.

Entre os requisitos não funcionais deduzidos estão: proteger ações POST contra CSRF; manter senhas com hash bcrypt; armazenar valores monetários em centavos; validar entradas no servidor; usar HTTPS em implantação; proteger segredos por variáveis de ambiente; limitar tentativas de códigos; preservar a confidencialidade dos dados; e responder de modo compreensível quando um serviço externo falhar.

Requisitos pendentes incluem gestão de disponibilidade real, confirmação e notificações da unidade, recuperação de conta robusta, verificação por SMS se telefone for aceito como canal, migrações versionadas, registros de auditoria proporcionais, políticas de retenção, acessibilidade testada, monitoramento e plano de continuidade. A priorização deve considerar risco ao usuário, valor e dependências externas, em vez de expandir funcionalidades sem validar o fluxo central.

Para tornar os requisitos verificáveis, convém associar critérios de aceitação. Uma consulta pessoal só deve ser exibida ao titular autenticado; uma data passada não deve ser gravada; e a tela após envio deve explicar que o hospital ainda precisa confirmar disponibilidade. Integrações precisam prever timeout e indisponibilidade do provedor.

É útil separar melhorias independentes de dependências institucionais. Mensagens de estado e busca manual podem evoluir sem acordo hospitalar. Confirmação automatizada depende de parceiro, fonte de agenda, identificação da unidade e definição de responsabilidade.


---

<!-- PAGE 16-jornada -->
# 9 JORNADA E REGRAS DE NEGÓCIO

A jornada começa na criação da conta e na autenticação. Depois de entrar, o paciente abre a busca e fornece coordenadas; o servidor consulta o serviço geográfico, ordena resultados por distância aproximada e apresenta até dez opções. Ao escolher uma unidade, o formulário recebe o nome escolhido e permite indicar especialidade, data e hora. A aplicação valida a solicitação e a registra associada ao usuário. A área pessoal permite rever os registros e cancelar os que ainda não passaram.

O limite semântico da jornada é crítico: o sistema persiste uma preferência, não uma vaga hospitalar. A tela de confirmação informa que a disponibilidade deve ser confirmada diretamente com a unidade. Logo, no vocabulário do produto, “solicitação” descreve melhor o resultado que “agendamento confirmado”. A comunicação precisa repetir essa distinção em listagens, mensagens e notificações futuras.

As regras atuais rejeitam datas passadas, horários malformados ou posteriores ao limite definido no código, e colisões na combinação de hospital, data e hora quando a restrição única está presente. Não há calendário de funcionamento por hospital, duração de consulta ou capacidade por especialidade. Essas regras são protetivas para a entrada, mas não representam a agenda real de um estabelecimento.

Há dois desfechos distintos. A jornada existente termina com registro local e organiza uma intenção. Uma jornada institucional exigiria encaminhamento, recebimento, análise de disponibilidade, resposta e comunicação ao paciente. A interface não deve usar o mesmo sinal visual para ambos, pois uma mensagem de sucesso pode ser interpretada como confirmação apesar de uma ressalva secundária.

Falhas de busca, coordenadas inválidas, sessão expirada, indisponibilidade de e-mail, colisão de horário e cancelamento de registro inexistente também fazem parte da experiência. Uma especificação futura deve definir respostas para esses casos e a preservação segura dos dados preenchidos.


---

<!-- PAGE 17-arquitetura -->
# 10 ARQUITETURA

O aplicativo segue uma arquitetura web de servidor: o navegador envia requisições HTTP, as rotas Flask validam sessão e parâmetros, a camada ORM consulta ou altera o banco, e os templates Jinja produzem HTML. Os blueprints agrupam autenticação, hospitais e doações. Um serviço de e-mail encapsula o envio de mensagens, enquanto o serviço OAuth configura o login Google quando credenciais existem.

As integrações externas são chamadas pelo backend. Nominatim fornece resultados de busca; um servidor SMTP envia códigos e mensagens; Google OAuth pode autenticar usuários vinculados; e a API do Mercado Pago cria preferências e consulta pagamentos. Isso mantém credenciais fora do navegador, mas cria dependência de disponibilidade, limites, políticas e configuração desses provedores.

O banco padrão é SQLite, útil para execução local. PostgreSQL pode ser configurado por URL de conexão para ambiente compartilhado. O startup chama `db.create_all()` e tenta acrescentar colunas compatíveis com versões locais. Essa estratégia auxilia evolução inicial, porém não substitui migrações versionadas, revisão de esquema, backup ou procedimento de rollback em produção.

**Fluxo lógico:** navegador → Flask/blueprints → modelos SQLAlchemy → banco; Flask → serviços externos (e-mail, mapas, identidade e pagamento).

No fluxo de solicitação, o navegador envia o formulário; a proteção global verifica CSRF; a rota valida sessão e campos; o ORM persiste o registro; e a restrição do banco impede colisões no intervalo modelado. A validação no servidor continua necessária mesmo quando existe validação no navegador, pois requisições podem ser construídas fora da interface.

No fluxo financeiro, o sistema cria uma preferência e associa a resposta do provedor ao registro. Depois, consulta o pagamento ou processa webhook assinado. O retorno do navegador não é prova suficiente. Como serviços externos participam de operações importantes, falhas precisam gerar estados observáveis e permitir reconciliação.


---

<!-- PAGE 18-tecnologias -->
# 11 TECNOLOGIAS

Python é a linguagem principal e Flask fornece o servidor e o roteamento. Flask-SQLAlchemy integra o ORM SQLAlchemy para mapear classes às tabelas. Templates Jinja produzem as páginas de interface. `python-dotenv` carrega configurações locais; Flask-Mail encapsula SMTP; Authlib oferece componentes para OAuth; bcrypt realiza hash de senhas; Requests chama APIs externas; e itsdangerous auxilia tokens assinados.

O uso de bibliotecas especializadas reduz a necessidade de implementar primitivas criptográficas ou protocolos do zero. Ainda assim, dependências precisam de atualização, inventário e revisão de vulnerabilidades. O arquivo de dependências define faixas de versões, mas não demonstra que o ambiente foi reproduzido, auditado ou fixado por lockfile. Uma entrega profissional deve registrar a versão Python e dependências resolvidas e automatizar instalação reproduzível.

O front-end é constituído por templates HTML e estilos locais, com páginas responsivas em diferentes graus. A análise visual aponta uma identidade coerente e conteúdo de orientação, mas somente teste em dispositivos, leitores de tela, zoom e navegação por teclado pode estabelecer a qualidade de uso. O empilhamento dessas tecnologias constitui uma base acessível a equipes pequenas, com a contrapartida de que integração e operação permanecem responsabilidades do produto.

A arquitetura reduz a complexidade inicial por não exigir serviços distribuídos nem pipeline separado de front-end. Como contrapartida, a ligação entre rotas, templates e regras pode dificultar testes e evolução quando surgirem perfis institucionais. Uma refatoração deve responder a necessidades observadas, evitando camadas sem benefício demonstrado.

Uma entrega reproduzível deve registrar versões efetivamente resolvidas e atualizar dependências com revisão periódica. Configurações locais não devem ser incluídas em artefatos públicos quando contêm segredos. Em ambiente compartilhado, código, segredos e dados persistentes precisam de controles de acesso distintos.


---

<!-- PAGE 19-dados -->
# 12 DADOS E PERSISTÊNCIA

O modelo contém três entidades centrais. `Usuario` registra identificação, contatos, hash de senha, estado de verificação, dados temporários de códigos e relacionamento com as demais entidades. `Agendamento` registra usuário, nome textual do hospital, especialidade, data e horário, com restrição única para a combinação de unidade, data e hora. `Doacao` guarda usuário, valor inteiro em centavos, status e identificadores do provedor.

Chaves estrangeiras conectam solicitações e doações à conta. A consulta do paciente filtra por `usuario_id`; o cancelamento também verifica que o registro pertence à sessão autenticada. Essa associação é uma parte importante do controle de acesso. O identificador do hospital é texto, sem chave para um catálogo, o que reduz acoplamento imediato, mas dificulta normalização, reconciliação e integração institucional.

O esquema PostgreSQL está documentado em `database.sql`, enquanto a aplicação cria tabelas a partir dos modelos. Para evolução segura, recomenda-se adotar migrações, definir política de retenção, manter backups cifrados, testar restauração e formalizar exclusão ou anonimização. O banco armazena CPF e data de nascimento, portanto sua proteção deve orientar permissões, ambiente, logs e acesso de suporte.

As relações principais são um-para-muitos: uma conta pode possuir várias solicitações e doações. A exclusão ou desativação da conta precisa considerar registros relacionados e obrigações aplicáveis, sem apagar dados que devam ser preservados por outro fundamento. Essa decisão exige política explícita.

O nome do hospital em texto pode variar por abreviação ou atualização da fonte. Um identificador estável acompanhado de nome e endereço observados facilitaria deduplicação e auditoria, respeitando as condições da fonte. Dados geográficos e pessoais não devem ser copiados para logs. Antes da implantação, convém mapear campos, finalidade, acessos autorizados e prazo de retenção.


---

<!-- PAGE 20-seguranca -->
# 13 IDENTIDADE E SEGURANÇA

O cadastro valida formato e tamanho de campos e usa bcrypt para guardar o hash da senha. Contas com e-mail seguem confirmação por código; o login de contas com e-mail confirmado solicita outro código de seis dígitos, com expiração de dez minutos, limite de tentativas e intervalo entre reenvios. O hash do código é comparado em tempo constante. Para telefone sem e-mail, ainda não há confirmação por SMS; a documentação reconhece essa diferença de proteção.

As requisições POST verificam token CSRF, exceto o endpoint de webhook, que possui verificação própria de assinatura. Os cookies de sessão são HTTPOnly e SameSite Lax; `Secure` depende de URL HTTPS. A chave da sessão deve vir do ambiente e é obrigatória fora do modo de depuração. A autenticação Google é opcional e vincula a conta existente, de acordo com as regras no código.

Esses controles são evidência de implementação, não auditoria de segurança. Recomenda-se revisão profissional de autenticação, limitação de requisições por IP/conta, proteção contra enumeração, rotação de segredos, política de senha e sessão, gestão de dependências, logs sem dados pessoais e resposta a incidentes. O servidor embutido de desenvolvimento não deve ser usado como servidor de produção.

Uma análise preliminar de ameaças considera tomada de conta por senha reutilizada ou código interceptado; abuso automatizado de formulários; acesso aos dados de outra pessoa; falsificação de notificação financeira; exposição de segredo; e indisponibilidade de provedor. Há controles para parte dos cenários — bcrypt, associação da consulta ao usuário, CSRF e assinatura de webhook —, mas sua cobertura precisa ser verificada no ambiente real.

O webhook exige defesa em profundidade: validar assinatura, consultar o pagamento na API, comparar referência, valor e moeda e processar reenvios de forma idempotente. Logs devem evitar tokens, códigos, CPF e payloads completos. Um plano de incidente deve definir contenção, preservação de evidências e comunicação aos responsáveis conforme a legislação.


---

<!-- PAGE 21-busca -->
# 14 BUSCA DE HOSPITAIS

A rota de hospitais recebe latitude e longitude, verifica limites geográficos e constrói consulta ao Nominatim usando a expressão “hospital” e uma caixa delimitadora. A resposta é tratada como JSON, as coordenadas dos resultados são convertidas e uma distância aproximada é calculada pela fórmula de Haversine. Os resultados são ordenados e limitados a dez. Falhas de rede são tratadas com mensagem ao usuário.

O protótipo usa coordenadas fornecidas pelo cliente. A documentação do projeto relata que a localização aproximada por IP é uma alternativa prevista na experiência, mas a rota inspecionada depende de latitude e longitude presentes na requisição e não solicita geolocalização do navegador por si só. Essa diferença deve ser reconciliada entre interface e implementação para que não haja promessa de localização automática sem consentimento e funcionamento explícitos.

Nominatim é um serviço comunitário sujeito a política de uso e limites. A busca não garante cobertura completa, classificação oficial, dados atualizados ou disponibilidade de atendimento. Uma evolução deve oferecer busca manual por cidade/CEP, atribuição de fonte, tratamento de ausência de resultados, cache conforme política aplicável e fonte institucional quando necessário. O usuário deve poder confirmar endereço e serviço junto à unidade.

A política pública do Nominatim estabelece condições de uso, identificação e carga de requisições; a equipe deve verificar a versão vigente antes de disponibilizar a função em escala (OPENSTREETMAP FOUNDATION, s.d.). Timeout reduz espera indefinida, mas não resolve limites de volume. A seleção do serviço deve considerar política, capacidade, cobertura, atribuição, custo e possibilidade de substituição.

Localização pode revelar hábitos e deslocamentos mesmo sem diagnóstico. O pedido de coordenadas deve explicar a finalidade e oferecer alternativa manual. Se o navegador solicitar localização precisa, a ação deve ser iniciada pelo usuário e a interface explicar seu uso. A distância deve ser rotulada como estimativa geográfica, não tempo de percurso nem recomendação clínica.


---

<!-- PAGE 22-solicitacao -->
# 15 SOLICITAÇÃO E ACOMPANHAMENTO

O formulário aceita uma unidade selecionada, uma especialidade pertencente a uma lista fechada, data e hora em formato esperado. O servidor valida novamente cada campo, recusa data anterior ao dia atual, hora malformada e horário passado no mesmo dia, e trata colisão de banco com mensagem de retorno. O registro é mostrado como uma solicitação na tela posterior e na área do paciente.

O usuário pode cancelar um registro futuro por uma rota POST protegida por CSRF. A consulta é localizada pelo identificador e pelo usuário autenticado, limitando a ação ao titular da sessão. Registros passados não podem ser cancelados pelo fluxo descrito. Não há status de confirmação, disponibilidade externa, motivo de cancelamento, notificação à unidade ou agenda por profissional.

Para operação real, seria preciso cadastrar organizações com autorização, sincronizar disponibilidade e definir a fonte oficial de verdade. Uma máquina de estados poderia distinguir rascunho, enviada, recebida, confirmada, recusada, cancelada e concluída, mas cada estado exige evento e responsável claros. Até isso existir, manter a linguagem de “solicitação” e instruir o contato direto evita que o paciente adie cuidados acreditando possuir uma consulta marcada.

Um modelo futuro poderia exigir que a unidade confirme o recebimento, associe a solicitação à agenda e devolva resultado com prazo e canal de contato. Isso pressupõe acordo sobre horário de operação, duplicidade, indisponibilidade, cancelamento e solicitações sem resposta. Sem protocolo, uma fila digital paralela pode aumentar a incerteza.

Indicadores para um piloto incluem proporção de registros recebidos, tempo até resposta, solicitações sem retorno, cancelamentos e compreensão do estado pelo paciente. Métricas devem ser definidas antes da coleta, com denominadores claros. Até existir integração verificada, esses indicadores não podem ser reportados como resultados do OwlConvenial.


---

<!-- PAGE 23-doacoes -->
# 16 DOAÇÕES

A área de doações permite ao usuário autenticado informar um valor entre R$ 1,00 e R$ 100.000,00, com até duas casas decimais. O valor é convertido para centavos antes de persistir. Com token configurado, o backend cria uma preferência de checkout no Mercado Pago, associa uma referência externa à doação e redireciona o usuário ao provedor. Erros de início ficam registrados como falha de checkout.

O retorno do navegador não é tratado isoladamente como prova de pagamento. A aplicação consulta o provedor quando recebe um identificador de pagamento e confere referência, valor e moeda. O webhook valida assinatura HMAC, consulta o pagamento no servidor do provedor, confere referência e valor, e então atualiza o status. Essa arquitetura reconhece o provedor como origem da confirmação.

O checkout continua indisponível sem credenciais. A configuração de produção exige URL pública HTTPS, segredo, credenciais apropriadas, testes no ambiente sandbox, monitoramento e procedimento para pagamentos repetidos, estornos e divergências. A página explica que o status muda após confirmação do provedor. A função de doação é um mecanismo de apoio ao projeto, não uma receita comprovada nem garantia de sustentabilidade financeira.

Transparência também é requisito: antes de solicitar contribuição, a organização responsável deve informar quem recebe os valores, a finalidade e como serão aplicados. Não se deve sugerir que a doação garante atendimento ou benefício clínico. Recibos, tributos, reembolsos e responsabilidades contratuais devem receber orientação apropriada antes da produção.

O provedor pode reenviar notificações, e respostas podem chegar fora de ordem. O tratamento deve preservar histórico das transições e impedir que atualização antiga reverta estado terminal. Os registros guardam status e identificador do pagamento; uma trilha de eventos pode facilitar auditoria, observada a minimização de dados.


---

<!-- PAGE 24-interface -->
# 17 INTERFACE E ACESSIBILIDADE

As páginas apresentam navegação, mensagens de estado e formulários voltados a tarefas diretas. A área de hospitais oferece cartões de resultados e uma ação para seguir à solicitação. A tela de conclusão ressalta a necessidade de verificar a disponibilidade com o hospital. A área do paciente mostra identificação e registros associados; a de doações apresenta valores e seus estados.

Uma boa interface deve tornar custos, passos, limites e consequências compreensíveis. Para esse produto, o aviso de que a solicitação não está confirmada precisa ser exibido antes e depois do envio, com destaque equivalente à ação principal. Mensagens de erro devem identificar o campo e oferecer correção. Dados pessoais como CPF devem ser parcialmente ocultados em telas comuns quando não forem necessários.

A validação de acessibilidade deve abranger contraste, estrutura de títulos, nomes acessíveis, foco visível, teclado, ampliação, leitores de tela e linguagem simples. Em uso móvel, formulários devem funcionar com teclado virtual e conexão instável. Estas são recomendações de avaliação, não resultados medidos. Testes moderados com perfis diversos devem verificar se usuários entendem a diferença entre registrar intenção e obter confirmação, além de localizar e corrigir dados.

Um plano de avaliação pode combinar inspeção heurística e teste de tarefas: criar conta, encontrar unidade, identificar a origem do resultado, registrar solicitação e explicar o que ocorre depois. Devem ser observados conclusão sem ajuda, erros, tempo e interpretação do estado. Participantes com diferentes níveis de familiaridade digital ajudam a revelar barreiras; esse teste inicial não estima comportamento populacional.

No conteúdo, recomenda-se evitar jargão, associar instruções aos campos e manter erros no contexto. Confirmações importantes devem exigir ação inequívoca e explicar consequências. Revisão especializada e participação de pessoas que usam tecnologia assistiva complementam verificações automáticas, que sozinhas não demonstram acessibilidade.


---

<!-- PAGE 25-mercado -->
# 18 MERCADO E CONTEXTO

O contexto é favorável à experimentação de serviços digitais: segundo a divulgação da PNAD Contínua TIC referente a 2024, 93,6% dos domicílios brasileiros tinham acesso à internet e 89,2% da população de dez anos ou mais havia usado a rede. Entre os usuários, o celular era o principal dispositivo de acesso (IBGE, 2025). A Estratégia de Saúde Digital para o Brasil 2020–2028 também aponta a relevância de governança, conectividade e protagonismo do usuário (BRASIL, 2020).

Esses indicadores descrevem infraestrutura e orientação de política pública, não demanda específica, disposição a pagar ou sucesso comercial. Ainda existem diferenças regionais, limitações de conectividade e barreiras de habilidade. Um serviço essencial não deve supor que toda pessoa terá internet, dispositivo individual ou autonomia para completar o fluxo.

Uma hipótese de mercado é que pacientes valorizem um ponto de partida para descobrir unidades e organizar contatos. Outra hipótese é que organizações pequenas valorizem ferramentas que encaminhem solicitações estruturadas. Ambas requerem entrevistas, observação da jornada atual e validação de interesse institucional. O posicionamento mais defensável neste estágio é “apoio à navegação e ao registro”, sem afirmar que o produto realiza agendamento integrado ou substitui canais públicos e hospitalares.

Para avaliação comercial, convém segmentar o mercado: usuários que buscam informação; hospitais e clínicas que poderiam receber solicitações; redes ou gestores que coordenam serviços; e financiadores interessados em acesso digital. Cada segmento tem comprador, beneficiário, processo decisório e requisitos diferentes. O usuário pode obter valor sem pagar, enquanto o comprador institucional pode exigir integração, suporte, segurança e evidência de retorno.

Uma análise competitiva futura deve mapear portais institucionais, diretórios, sistemas de agendamento e canais públicos. A comparação deve usar critérios verificáveis — cobertura, atualização, confirmação, acessibilidade, custo e integração. Não se atribui posição relativa a marcas porque não foi conduzida pesquisa comparativa atualizada.


---

<!-- PAGE 26-modelo-mercado -->
# 19 MODELO DE NEGÓCIO E VALIDAÇÃO DE MERCADO

Não há dados no repositório sobre clientes, receita, custos, volume de acessos ou contratos. Assim, qualquer plano comercial deve ser apresentado como hipótese. Possíveis caminhos a investigar incluem operação institucional financiada por uma rede de prestadores, licenciamento de software para unidades, apoio filantrópico ou manutenção acadêmica. Cobrar diretamente do paciente pode gerar barreiras e exige avaliação ética, jurídica e de equidade.

O produto depende de confiança de dois lados: usuários precisam confiar na exatidão da informação e organizações precisam reconhecer valor em receber solicitações bem formadas. Sem integração com hospitais, o benefício pode limitar-se à descoberta e à organização pessoal. Um modelo B2B exigiria demonstração de redução mensurável de tarefas manuais e custo de integração aceitável. Um modelo financiado por doações exige transparência de destino e prestação de contas.

Validação recomendada: mapear a jornada atual com usuários; entrevistar gestores e equipes de atendimento; construir protótipo de baixa fidelidade para testar compreensão; medir taxa de conclusão, abandono e compreensão do estado; avaliar disposição a pagar sem induzir resposta; e validar uma parceria-piloto com critérios de segurança. Tamanho de mercado, concorrentes diretos e preço só devem ser quantificados após definição geográfica, segmento, fonte de dados e método de pesquisa reproduzível.

Uma proposta de valor provisória seria “organizar a descoberta e o acompanhamento de uma solicitação em um só lugar”. Seu teste também deve investigar quando o canal atual funciona melhor. Se o hospital não recebe os dados e o paciente precisa repetir tudo por telefone, não se deve alegar redução de trabalho para a unidade.

Uma análise financeira futura deve levantar custos de hospedagem, domínio, e-mail, suporte, integração, segurança e atendimento. No lado da receita, deve comparar contratos, subsídios e doações com custos observados. Estimativas de mercado precisam declarar universo, região, elegibilidade, método, data e fonte. Sem esses elementos, TAM/SAM/SOM seriam precisão aparente.


---

<!-- PAGE 27-estrategia -->
# 20 ANÁLISE ESTRATÉGICA

Uma análise SWOT exploratória sintetiza o posicionamento atual.

**Forças:** jornada simples, código aberto à inspeção pela equipe, validações de formulário, associação dos registros ao usuário, mecanismos básicos de proteção e escopo que pode ser explicado com clareza.

**Fraquezas:** ausência de disponibilidade e confirmação hospitalar; busca apoiada em serviço público de geocodificação; falta de dados de uso e validação; evolução de esquema sem sistema formal de migrações; ausência de SMS para contas apenas com telefone; e checkout de doação dependente de configuração externa.

**Oportunidades:** interfaces acessíveis de navegação, parcerias locais para testar encaminhamento, integração autorizada de agendas, e alinhamento a iniciativas de saúde digital centradas no usuário.

**Ameaças:** dados geográficos incompletos, concorrência de portais oficiais e serviços existentes, interrupção de APIs, risco de confusão sobre consulta confirmada, incidentes de privacidade e baixa adesão institucional.

Essa análise é qualitativa e baseada no produto observado; não representa pesquisa de mercado. A prioridade estratégica é reduzir risco de confiança e provar uma necessidade específica com um piloto controlado, antes de ampliar funcionalidades ou custos de operação.

Uma resposta às fraquezas começa por tornar estado e origem da informação inequívocos. A parceria só deve ser perseguida após identificar um fluxo institucional e seu responsável. Interrupções de APIs podem ser mitigadas com monitoramento e alternativas; o risco de interpretação incorreta exige revisão de conteúdo e pesquisa com usuários. Cada risco deve estar ligado a uma ação verificável.

Uma funcionalidade nova deve demonstrar problema observado, público afetado, hipótese de benefício, risco de dados, dependências, custo de manutenção e métrica de resultado. A SWOT deve ser revista após entrevistas e piloto, pois a análise atual descreve código e fontes públicas, não percepções de mercado.


---

<!-- PAGE 28-privacidade -->
# 21 PRIVACIDADE, ÉTICA E LGPD

O cadastro trata identificadores e dados de contato, incluindo CPF, data de nascimento, gênero, e-mail ou telefone. A LGPD define dado pessoal como informação relacionada a pessoa identificada ou identificável e classifica dados referentes à saúde como sensíveis. Embora o protótipo não mantenha diagnóstico ou prontuário, contexto e registros de solicitações podem revelar informação sobre a vida do titular; a classificação e a base legal devem ser avaliadas no contexto real por responsável competente (BRASIL, 2018).

Antes de operar, o projeto precisa documentar finalidade, base legal, minimização, compartilhamentos, retenção, direitos do titular, controles de acesso e canal de contato. Deve-se justificar cada campo: por que o CPF e o gênero são necessários, por quanto tempo ficam armazenados e quem pode consultá-los? Não se deve coletar informação clínica que não seja indispensável. Logs, backups e serviços externos também entram no mapa de dados.

Uma avaliação de impacto e revisão jurídica especializada podem ser necessárias conforme a escala e o tratamento. A monografia não declara conformidade à LGPD. Em ética, a interface deve evitar promessas clínicas, respeitar autonomia e não penalizar quem depende de atendimento presencial ou assistido. Consentimento não corrige coleta excessiva nem substitui controles técnicos e governança.

Um inventário deve percorrer o ciclo de vida: coleta; autenticação; armazenamento; envio de código por e-mail; consulta geográfica; backup; suporte; e exclusão. Para cada etapa, registrar finalidade, acessos, compartilhamento, proteção e retenção. Esse mapa revela transferências que não ficam visíveis ao olhar somente para o banco local.

Privacidade desde a concepção recomenda avaliar a necessidade de CPF e gênero, ocultar atributos na interface, restringir acessos administrativos, separar ambientes e não manter geolocalização além do necessário. Direitos do titular e canal de atendimento precisam ser operáveis. A definição de controlador, operador e bases legais deve ser confirmada por assessoria competente.


---

<!-- PAGE 29-operacao -->
# 22 OPERAÇÃO, QUALIDADE E GOVERNANÇA

O README orienta execução local, configuração de SQLite ou PostgreSQL, SMTP, OAuth Google e Mercado Pago. Também alerta que o servidor integrado do Flask é destinado ao desenvolvimento. Um ambiente real requer servidor WSGI, domínio, TLS, gestão segura de segredos, atualização de dependências, backups e monitoramento de disponibilidade. Serviços externos devem possuir timeout, tratamento de falha e plano de contingência.

A qualidade deve ser acompanhada por testes automatizados de cadastro, autenticação, tentativas de código, isolamento entre usuários, criação e cancelamento de solicitações, colisões de horário e estados de pagamento. Integrações devem ser simuladas em testes e verificadas em sandbox antes de produção. Métricas operacionais úteis incluem erros por rota, tempo de resposta e falhas externas, sempre sem incluir CPF ou conteúdo sensível nos logs.

Migrações versionadas devem substituir alterações ad hoc no startup. Um processo de mudança deve verificar compatibilidade, backup e rollback. A equipe deve designar responsáveis por incidentes, solicitações de titulares, suporte e atualização das informações. A existência de uma lista de requisitos no repositório fornece um roteiro inicial, mas execução, evidências e critérios de aceitação ainda precisam ser estabelecidos.

Indicadores técnicos iniciais podem incluir disponibilidade, latência percentil 95, erros por rota, falhas de dependências e sucesso de restauração de backup. Indicadores de produto podem incluir conclusão da busca, abandono do formulário e compreensão do estado. Cada métrica precisa de definição, fonte, responsável e período; telemetria deve ser minimizada e agregada quando possível.

Operação também exige procedimentos para indisponibilidade do banco, serviço geográfico, SMTP e pagamento. O dimensionamento da infraestrutura deve ocorrer após conhecer volume e requisitos; o repositório não sustenta afirmações de capacidade ou nível de serviço.


---

<!-- PAGE 30-roadmap -->
# 23 ROADMAP DE EVOLUÇÃO

**Etapa 1 — confiabilidade da informação:** uniformizar a linguagem de solicitação, permitir busca manual por cidade, identificar origem e data dos resultados, e revisar se a experiência de localização corresponde ao que a rota realmente executa.

**Etapa 2 — validação centrada no usuário:** conduzir entrevistas e testes de tarefa com participantes diversos; verificar compreensão sobre confirmação; medir acessibilidade e abandono; simplificar dados coletados com base em finalidade documentada.

**Etapa 3 — segurança e operação:** adotar migrações, testes automatizados, servidor WSGI, gestão de segredos, backup com restauração ensaiada, monitoramento e processo de resposta a incidentes.

**Etapa 4 — integração institucional:** mapear parceiros e sistemas de agenda, acordar responsabilidades e consentimentos, iniciar piloto com unidades autorizadas e criar estados rastreáveis de encaminhamento. Não anunciar disponibilidade até haver fonte confiável e confirmação verificável.

**Etapa 5 — sustentabilidade:** comparar financiamento institucional, subsídios e doações com custos observados; publicar indicadores e política de privacidade; rever equidade e resultados antes de expandir geografia.

Cada etapa requer critérios de saída e evidência de usuários. O roadmap é uma recomendação de produto, não compromisso de entrega nem cronograma estimado.

Uma sequência de decisão pode funcionar como portão entre etapas. A primeira avança quando usuários identificam a origem dos resultados e explicam que ainda precisam confirmar a consulta. A segunda produz relatório de tarefas e barreiras. A terceira exige restauração de backup demonstrada e controles automatizados. A quarta depende de acordo formal e confirmação técnica com parceiro. A quinta requer custos e benefícios observados em período definido.

Esse modelo permite ajustar o escopo antes de assumir custos de integração. As prioridades devem ser revistas com base em risco e evidência, com registro de decisões e responsáveis. Estimativas de prazo só devem ser feitas depois de conhecer dependências, capacidade da equipe e critérios de aceite.


---

<!-- PAGE 31-conclusao -->
# 24 CONSIDERAÇÕES FINAIS

O estudo descreveu o OwlConvenial como uma aplicação Flask que integra cadastro, busca geográfica, registro e acompanhamento pessoal de solicitações, além de uma área de doações preparada para serviço externo. O sistema apresenta fundamentos técnicos úteis para um protótipo: modelos relacionais, validação no servidor, hash de senha, proteção CSRF e tratamento de algumas respostas externas. A implementação demonstra como uma interface pode organizar etapas que hoje podem ocorrer em canais distintos.

A questão central recebe resposta delimitada: uma aplicação pode apoiar descoberta e organização de uma intenção, desde que explique claramente o que registrou e o que ainda depende da instituição. Como o protótipo não consulta agenda nem encaminha a solicitação ao hospital, não se pode afirmar que ele marca consultas ou melhora acesso clínico. Essa limitação define o alcance do valor demonstrável e a prioridade de evolução.

A análise de mercado aponta contexto digital promissor, mas não prova demanda nem sustentabilidade. O próximo passo é pesquisa com usuários e instituições, seguida de piloto autorizado, revisão de privacidade e confiabilidade operacional. Como limitação deste trabalho, não houve avaliação de uso, segurança independente, integração produtiva ou dados comerciais. O resultado é uma documentação técnica e estratégica de base, não certificação do produto nem avaliação institucional final.

Em relação aos objetivos, foi possível identificar fluxos, dependências, entidades, controles e limites pela implementação e documentação disponíveis. As fontes públicas permitiram formular hipóteses e segmentos, mas não estimar mercado endereçável. A contribuição é estabelecer uma linha de base verificável: o que o sistema faz, o que depende de configuração e o que permanece como proposta.

Como trabalho futuro, recomenda-se começar pela compreensão do usuário e pela definição de responsabilidades entre plataforma e instituição. Em seguida, implementar observabilidade, migrações e testes de isolamento antes de um piloto. Estudos posteriores podem avaliar conclusão de tarefas, tempo de resposta e confiança, com proteção adequada aos participantes. A adoção deve depender de benefício demonstrado e comunicação fiel ao funcionamento.


---

<!-- PAGE 32-referencias -->
# REFERÊNCIAS

BRASIL. **Lei nº 13.709, de 14 de agosto de 2018.** Lei Geral de Proteção de Dados Pessoais. Brasília, DF: Presidência da República, 2018. Disponível em: [Planalto](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709compilado.htm). Acesso em: 2 dez. 2026.

BRASIL. Ministério da Saúde. **Portaria GM/MS nº 3.632, de 21 de dezembro de 2020.** Institui a Estratégia de Saúde Digital para o Brasil 2020–2028. Brasília, DF, 2020. Disponível em: [BVS Ministério da Saúde](https://bvsms.saude.gov.br/bvs/saudelegis/gm/2020/prt3632_22_12_2020.html). Acesso em: 2 dez. 2026.

IBGE. **Acesso à Internet e à televisão e posse de telefone móvel celular para uso pessoal 2024.** Pesquisa Nacional por Amostra de Domicílios Contínua. Rio de Janeiro: IBGE, 2025. Disponível em: [IBGE](https://www.ibge.gov.br/estatisticas/sociais/trabalho/17270-pnad-continua.html). Acesso em: 2 dez. 2026.

OWLConvenial. **Repositório e documentação do projeto.** Código-fonte, README.MD, modelos, rotas e templates, consultados em 2 dez. 2026.

OPENSTREETMAP FOUNDATION. **Nominatim Usage Policy.** Disponível em: [Nominatim](https://operations.osmfoundation.org/policies/nominatim/). Acesso em: 2 dez. 2026.

PALLETS PROJECTS. **Flask Documentation.** Documentação oficial do framework Flask. Disponível em: [Flask](https://flask.palletsprojects.com/). Acesso em: 2 dez. 2026.

SQLALCHEMY. **SQLAlchemy Documentation.** Documentação oficial do toolkit e ORM. Disponível em: [SQLAlchemy](https://docs.sqlalchemy.org/). Acesso em: 2 dez. 2026.

**Critério de consulta:** fontes institucionais e documentação técnica contextualizam afirmações pontuais. Dados públicos não foram usados para estimar demanda ou receita do OwlConvenial; essa análise permanece hipótese a validar.

**Nota editorial:** completar os campos entre colchetes da capa e folha de rosto; conferir manual institucional e normas ABNT vigentes; incluir fontes bibliográficas adicionais exigidas pela instituição; e revisar os links e a data de acesso na versão de entrega.

