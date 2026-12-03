# 5 FUNDAMENTAÇÃO TEÓRICA

Uma aplicação web de apoio à jornada do paciente pode ser entendida como um serviço de informação: recebe dados, aplica regras de negócio e apresenta uma resposta pela interface. O valor depende da utilidade percebida, da confiabilidade dos dados, da acessibilidade e da integração com os processos reais das organizações. A interface, isoladamente, não remove a necessidade de coordenação entre paciente e prestador.

Em sistemas web, a separação entre rotas, modelos de persistência e templates ajuda a organizar responsabilidades. No OwlConvenial, as rotas Flask controlam solicitações HTTP; os modelos SQLAlchemy descrevem entidades relacionais; e templates Jinja renderizam páginas HTML. Serviços externos ampliam capacidades sem que o projeto hospede todos os dados geográficos ou financeiros.

Saúde digital é um campo amplo que inclui informação, conectividade e serviços centrados no usuário. A Estratégia de Saúde Digital brasileira destaca governança, informatização, protagonismo do usuário e interoperabilidade como frentes relevantes (BRASIL, 2020). Para este estudo, esses princípios orientam questões de evolução, mas não são alegações de que o protótipo satisfaça padrões nacionais de integração ou operação em saúde.

Interoperabilidade exige que sistemas diferentes troquem informações preservando seu significado; armazenar o nome de uma unidade em texto não constitui integração com o hospital. Usabilidade depende da eficácia, eficiência e satisfação de pessoas em tarefas e contextos específicos, não podendo ser inferida apenas pela aparência das telas.

Também se aplica a minimização de dados: cada atributo coletado deve ter finalidade clara e ser necessário à tarefa. Esses conceitos são critérios de análise, não certificação de conformidade. O estudo examina o que o repositório demonstra; avaliações institucionais e jurídicas ficam fora de seu escopo.
