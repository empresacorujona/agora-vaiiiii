# 11 TECNOLOGIAS

Python é a linguagem principal e Flask fornece o servidor e o roteamento. Flask-SQLAlchemy integra o ORM SQLAlchemy para mapear classes às tabelas. Templates Jinja produzem as páginas de interface. `python-dotenv` carrega configurações locais; Flask-Mail encapsula SMTP; Authlib oferece componentes para OAuth; bcrypt realiza hash de senhas; Requests chama APIs externas; e itsdangerous auxilia tokens assinados.

O uso de bibliotecas especializadas reduz a necessidade de implementar primitivas criptográficas ou protocolos do zero. Ainda assim, dependências precisam de atualização, inventário e revisão de vulnerabilidades. O arquivo de dependências define faixas de versões, mas não demonstra que o ambiente foi reproduzido, auditado ou fixado por lockfile. Uma entrega profissional deve registrar a versão Python e dependências resolvidas e automatizar instalação reproduzível.

O front-end é constituído por templates HTML e estilos locais, com páginas responsivas em diferentes graus. A análise visual aponta uma identidade coerente e conteúdo de orientação, mas somente teste em dispositivos, leitores de tela, zoom e navegação por teclado pode estabelecer a qualidade de uso. O empilhamento dessas tecnologias constitui uma base acessível a equipes pequenas, com a contrapartida de que integração e operação permanecem responsabilidades do produto.

A arquitetura reduz a complexidade inicial por não exigir serviços distribuídos nem pipeline separado de front-end. Como contrapartida, a ligação entre rotas, templates e regras pode dificultar testes e evolução quando surgirem perfis institucionais. Uma refatoração deve responder a necessidades observadas, evitando camadas sem benefício demonstrado.

Uma entrega reproduzível deve registrar versões efetivamente resolvidas e atualizar dependências com revisão periódica. Configurações locais não devem ser incluídas em artefatos públicos quando contêm segredos. Em ambiente compartilhado, código, segredos e dados persistentes precisam de controles de acesso distintos.
