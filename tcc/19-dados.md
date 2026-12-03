# 12 DADOS E PERSISTÊNCIA

O modelo contém três entidades centrais. `Usuario` registra identificação, contatos, hash de senha, estado de verificação, dados temporários de códigos e relacionamento com as demais entidades. `Agendamento` registra usuário, nome textual do hospital, especialidade, data e horário, com restrição única para a combinação de unidade, data e hora. `Doacao` guarda usuário, valor inteiro em centavos, status e identificadores do provedor.

Chaves estrangeiras conectam solicitações e doações à conta. A consulta do paciente filtra por `usuario_id`; o cancelamento também verifica que o registro pertence à sessão autenticada. Essa associação é uma parte importante do controle de acesso. O identificador do hospital é texto, sem chave para um catálogo, o que reduz acoplamento imediato, mas dificulta normalização, reconciliação e integração institucional.

O esquema PostgreSQL está documentado em `database.sql`, enquanto a aplicação cria tabelas a partir dos modelos. Para evolução segura, recomenda-se adotar migrações, definir política de retenção, manter backups cifrados, testar restauração e formalizar exclusão ou anonimização. O banco armazena CPF e data de nascimento, portanto sua proteção deve orientar permissões, ambiente, logs e acesso de suporte.

As relações principais são um-para-muitos: uma conta pode possuir várias solicitações e doações. A exclusão ou desativação da conta precisa considerar registros relacionados e obrigações aplicáveis, sem apagar dados que devam ser preservados por outro fundamento. Essa decisão exige política explícita.

O nome do hospital em texto pode variar por abreviação ou atualização da fonte. Um identificador estável acompanhado de nome e endereço observados facilitaria deduplicação e auditoria, respeitando as condições da fonte. Dados geográficos e pessoais não devem ser copiados para logs. Antes da implantação, convém mapear campos, finalidade, acessos autorizados e prazo de retenção.
