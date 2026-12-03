# 14 BUSCA DE HOSPITAIS

A rota de hospitais recebe latitude e longitude, verifica limites geográficos e constrói consulta ao Nominatim usando a expressão “hospital” e uma caixa delimitadora. A resposta é tratada como JSON, as coordenadas dos resultados são convertidas e uma distância aproximada é calculada pela fórmula de Haversine. Os resultados são ordenados e limitados a dez. Falhas de rede são tratadas com mensagem ao usuário.

O protótipo usa coordenadas fornecidas pelo cliente. A documentação do projeto relata que a localização aproximada por IP é uma alternativa prevista na experiência, mas a rota inspecionada depende de latitude e longitude presentes na requisição e não solicita geolocalização do navegador por si só. Essa diferença deve ser reconciliada entre interface e implementação para que não haja promessa de localização automática sem consentimento e funcionamento explícitos.

Nominatim é um serviço comunitário sujeito a política de uso e limites. A busca não garante cobertura completa, classificação oficial, dados atualizados ou disponibilidade de atendimento. Uma evolução deve oferecer busca manual por cidade/CEP, atribuição de fonte, tratamento de ausência de resultados, cache conforme política aplicável e fonte institucional quando necessário. O usuário deve poder confirmar endereço e serviço junto à unidade.

A política pública do Nominatim estabelece condições de uso, identificação e carga de requisições; a equipe deve verificar a versão vigente antes de disponibilizar a função em escala (OPENSTREETMAP FOUNDATION, s.d.). Timeout reduz espera indefinida, mas não resolve limites de volume. A seleção do serviço deve considerar política, capacidade, cobertura, atribuição, custo e possibilidade de substituição.

Localização pode revelar hábitos e deslocamentos mesmo sem diagnóstico. O pedido de coordenadas deve explicar a finalidade e oferecer alternativa manual. Se o navegador solicitar localização precisa, a ação deve ser iniciada pelo usuário e a interface explicar seu uso. A distância deve ser rotulada como estimativa geográfica, não tempo de percurso nem recomendação clínica.
