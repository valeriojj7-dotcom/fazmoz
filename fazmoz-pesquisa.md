# Marketplace de serviços MZ — pesquisa (2026-12-17, investimento zero)

## Veredicto rápido
- **Não usar “MaoCerta”**: já existe em Moçambique como app de empréstimos online (500–10.000 MT) no Google Play, com domínio/ contactos próprios — confusão e risco de marca, sobretudo ligando a pagamentos. `maocerta.com` também está registado (RDAP: registo 2026-01-31, expira 2027-01-31, *client hold*).
- **“ServiMoz”**: conflito médio. `servimoz.com` registado (2026-02-21 → 2027-02-21); há projeto “ServiMoz” no LinkedIn/GitHub (2026) e antiga “Servimoz, lda” na Beira (reparação de motores/geradores, 2011–2013). Nome genérico e já usado no mesmo universo de serviços.
- **“FazMoz”**: o mais limpo dos três em Moçambique. Na web só apareceu “Fazmoz Caribbean Cuisine” (restaurante no Texas, EUA), sem plataforma MZ. RDAP Verisign devolveu 404 para `fazmoz.com` e RDAP 404 para `fazmoz.online` — indício de não registado, **não garantia** (pode ser premium/reservado). Para `.co.mz`/`.mz` não há serviço RDAP público, logo disponibilidade **não confirmada**; verificar num registador só quando houver decisão de comprar. Nada foi comprado.
- Mercado já tem vários concorrentes nascentes e quase todos **grátis para o cliente**; diferenciar por confiança/verificação real, rapidez no WhatsApp, preço fechado e garantia de refazer — não por “mais uma lista de profissionais”.

## Concorrentes em Moçambique
| Nome | Oferta / modelo visto | Sinal de tração |
|---|---|---|
| **WORKPLACE MZ** (workplacemz.co.mz) | Eletricistas, canalizadores, pedreiros etc. por província/distrito; perfis revistos com documento antes de publicar; conversa na plataforma; **grátis, sem comissão, não processa pagamentos** (pagamento fora da plataforma). | Site ativo, diz estar a receber primeiras candidaturas / lista pequena. |
| **Oportunus** (oportunus.co.mz) | “Primeira plataforma digital de serviços e talentos de Moçambique”; categorias construção/digital/beleza/transporte/educação/eventos, perfis com avaliações/portfólio, cobertura nacional anunciada, registo grátis. | Instagram muito pequeno nos posts vistos (5–16 seguidores). |
| **MozHub** (mozHub.co.mz) | Profissionais locais “verificados”, preços “a partir de 500 MT” nas categorias anunciadas. | Instagram pequeno (6 seguidores no post visto). |
| **Mestre24 Moçambique** (m24solutions.online) | Grátis para clientes; profissional cria conta, submete documentos, portfólio de 10 fotos e ativa perfil por **50 MT/mês** para receber pedidos; negociação direta. | Facebook pequeno (82 seguidores no post visto). |
| **Resolve Já** (resolveja.co.mz) | Pré-cadastro grátis de prestadores, lançamento “brevemente” em Maputo/Matola; canalizadores, eletricistas, limpeza, eventos etc. | Ainda pré-lançamento. |
| **GAM Grande Mercado** | Modelo WhatsApp: “Banca de Profissional”, 15 profissões, Maputo/Matola, preços tabelados (ex.: barbeiro 150 MT, babysitter 250 MT/dia), pedido por mensagem. | 760 seguidores no Facebook — o canal WhatsApp simples tem mais tração visível que várias plataformas. |

Leitura: ninguém parece dominante; mas a fasquia de preço é baixa (grátis / 50 MT/mês para o profissional). Cobrar comissão alta sobre o serviço vai empurrar cliente e profissional para fora da plataforma (WhatsApp direto).

## Referências África (o que aprender)
- **SweepSouth** (África do Sul, limpeza e serviços domésticos): maior referência do continente; o estudo Jobtech Alliance (2023) cita >10.000 utilizadores/mês em 4 cidades sul-africanas, mas também **saída de Nigéria e Quénia** após expansões falhadas — escalar cidade a cidade, não país inteiro de uma vez.
- **Kandua** (África do Sul): cliente descreve o problema, é ligado a até 3 profissionais verificados (antecedentes + qualificações), orçamento/aprovação/pagamento dentro da plataforma; profissionais pagam comissão/taxas acordadas (valor não público). Modelo de confiança + pagamento integrado, mas com operação pesada de verificação.
- **Lynk** (Quénia, serviços informais): citado no mesmo estudo como caso de que manter qualidade exige grande carga operacional e dificulta escalar. Lição para MZ: começar estreito (Maputo/Matola, 3–5 categorias urgentes) e verificar à mão.

## Pagamentos M-Pesa / e-Mola — condições de integração
### Fase zero (recomendado para validar)
Pagamento direto cliente → profissional por M-Pesa/e-Mola, ou taxa pequena do profissional (ex.: destaque/mensalidade) paga manualmente com confirmação colada e libertação manual. Custo de integração: 0. Evitar guardar/reter dinheiro de clientes (escrow) sem confirmar enquadramento/licenciamento junto do Banco de Moçambique ou de um parceiro licenciado.

### M-Pesa direto (Vodacom)
- API aberta oficial com **C2B** (cobrar cliente), **B2C** (pagar a beneficiário), **B2B**, reversão e consulta de estado; portal do desenvolvedor: https://developer.mpesa.vm.co.mz/
- Credenciais: conta no portal, aplicação, API key, chave pública RSA e **service provider code** (código da empresa). Sem OAuth: token é a API key cifrada com a chave pública.
- A M-Pesa **revê a integração antes do go-live**; callbacks só HTTPS, com gama de portas 11000–19000 — verificar se o alojamento gratuito suporta isto antes de prometer automação.
- Fonte secundária indica ainda conta M-Pesa Business verificada e NUIT ativo. **Taxas comerciais não foram encontradas publicadas** — são negociadas no onboarding; pedir por escrito antes de desenhar preços.

### e-Mola direto (Movitel)
- Não foi encontrado portal público de desenvolvedor verificável. SDKs comunitários indicam API SOAP/USSD Push (C2B, B2C, estado, saldo) em que **WSDL, credenciais, partner code e whitelist de IP só são entregues após contrato assinado**; B2C tem de ser ativado pela Movitel para o partner code. Ou seja: via comercial, não self-service.
- Interoperabilidade: M-Pesa, e-Mola e mKesh estão interligados via SIMOrede desde 1 jul 2022 (Banco de Moçambique), o que ajuda transferências entre carteiras, mas não substitui API de cobrança.

### Agregador (exemplo com preços públicos: pay.co.mz)
- Uma integração para M-Pesa + e-Mola + mKesh + cartões, links de pagamento, API REST e webhooks assinados.
- **10% por transação C2B bem-sucedida**, sem mensalidade/adesão; payouts B2C sem comissão adicional; mínimos: M-Pesa 10 MT, e-Mola 5 MT; saque mínimo 1.000 MT e, segundo a documentação, saque manual marcado como pago em até 24 h; **sem sandbox** (só produção); ativação após verificação de documentos.
- Impacto: num serviço de 1.000 MT, só o gateway leva 100 MT. Somar comissão do marketplace por cima torna o preço final pouco competitivo face ao pagamento direto. Faz sentido para cobrar **taxas da plataforma** (ex.: mensalidade do profissional), não necessariamente o valor inteiro do serviço. Confirmar sempre termos/licenciamento do agregador antes de ligar dinheiro real.

## Recomendação prática (zero investimento)
1. Nome de trabalho: **FazMoz** (subdomínio gratuito tipo `fazmoz.github.io` / Netlify; domínio só depois de validação e confirmação de disponibilidade).
2. MVP: Maputo/Matola, 3–5 categorias urgentes, perfis verificados à mão (BI/foto/referências), pedido e fecho por WhatsApp, preço combinado por escrito, avaliação após o serviço.
3. Receita inicial sem gateway: gratuito para clientes; profissional paga só após receber pedidos reais (destaque/mensalidade baixa, na ordem dos 50 MT/mês do Mestre24, ou taxa por pedido fechado confirmada manualmente).
4. Só integrar M-Pesa direto ou agregador quando houver volume que pague os 10% / o esforço de onboarding — e com taxas confirmadas por escrito.

## Fontes
- WORKPLACE MZ — https://workplacemz.co.mz/
- Oportunus (Instagram) — https://www.instagram.com/reel/Dfrqpkosbg-/
- MozHub (Instagram) — https://www.instagram.com/p/DeNJLOWiOQX/
- Mestre24 (Facebook) — https://www.facebook.com/reel/1173573038540629/
- Resolve Já — https://resolveja.co.mz/
- GAM Grande Mercado (Facebook) — https://www.facebook.com/grandemercado1/posts/pfbid0gHfQrNL4RZgkRmEmjhWFhmaeip2inVEUgN6TeDfaLvMSNiJgTqNmihk73wrMLZCzl
- Jobtech Alliance, Platforms for Offline Work in Sub-Saharan Africa (2023) — https://jobtechalliance.com/wp-content/uploads/2023/07/i-Jobtech-Alliance_-A-Scan-of-Platforms-for-Offline-Work-in-Sub-Saharan-Africa-19072023.pdf
- Kandua — https://kandua.com/service/full-house-repainting-near-me
- Vodacom, API aberta do M-Pesa — https://www.vm.co.mz/m-pesa/artigo/api-aberta-do-m-pesa
- Guia de integração M-Pesa (secundário) — https://easyhost.co.mz/blog/integracao-mpesa-site-guia
- e-Mola/mKesh, rotas de cobrança (secundário) — https://mctaba.com/learn/payments/mozambique/emola-mkesh
- SDK e-Mola (condições de credenciais pós-contrato) — https://packagist.org/packages/brilliant_mind/emola-sdk
- pay.co.mz, preços e documentação — https://www.pay.co.mz/en/pricing · https://www.pay.co.mz/docs · https://www.pay.co.mz/termos
- MaoCerta empréstimos (Google Play) — https://play.google.com/store/apps/details?id=com.loan.emprestimo.mzcash&hl=pt_PT
- ServiMoz (LinkedIn/GitHub) — https://linkedin.com/in/alexandreamuchanga · https://github.com/Davidpita · https://linkedin.com/in/carlos-ramos-4197a4159
- Domínios: RDAP Verisign/rdap.org consultado em 2026-12-17 (`maocerta.com` e `servimoz.com` registados; `fazmoz.com`/`fazmoz.online` 404; `.co.mz`/`.mz` sem RDAP público). Nenhum domínio comprado.
