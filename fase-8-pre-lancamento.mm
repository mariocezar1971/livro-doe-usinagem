<map version="freeplane 1.11.5">
<node TEXT="FASE 8 - Pre-lancamento (6 semanas)" FOLDED="false">
<font BOLD="true" SIZE="16"/>

<node TEXT="STATUS (16/10)" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="info"/>
<node TEXT="Item 3 DECIDIDO: plataforma = Kiwify (digital) + Amazon KDP (impresso)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Textos JA REDIGIDOS em LANCAMENTO_textos.md (raiz do projeto)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Falta preencher: DATA de lancamento, links (Kiwify/KDP/landing), depoimentos reais"><icon BUILTIN="hourglass"/></node>
<node TEXT="Falta executar: pre-requisito critico (tirar livro completo do ar publico)"><icon BUILTIN="hourglass"/></node>
</node>

<node TEXT="PRE-REQUISITO CRITICO (antes da pre-venda)" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="messagebox_warning"/>
<node TEXT="Hoje o livro COMPLETO esta gratis e publico no github.io"/>
<node TEXT="Para vender, o livro completo tem que SAIR do ar publico"/>
<node TEXT="O site publico fica so com: landing + capitulo de amostra + botao de compra"/>
<node TEXT="Livro completo passa a ser entregue so pelo Kiwify (PDF/EPUB) e KDP (impresso)"/>
<node TEXT="Sem isso, a pre-venda nao faz sentido (o que se vende ja esta de graca)"><icon BUILTIN="stop-sign"/></node>
<node TEXT="Claude pode reconfigurar o site para servir so a amostra - pedir quando quiser"/>
</node>

<node TEXT="Semana -6: Anuncio formal" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<node TEXT="Post no LinkedIn anunciando a data de lancamento"><icon BUILTIN="full-1"/><node TEXT="texto pronto em LANCAMENTO_textos.md (secao 1)"><icon BUILTIN="button_ok"/></node></node>
<node TEXT="Email para a lista anunciando"><icon BUILTIN="full-1"/><node TEXT="texto pronto (secao 2, Email 1)"><icon BUILTIN="button_ok"/></node></node>
<node TEXT="Atualizar a landing page com countdown"><icon BUILTIN="full-1"/><node TEXT="texto pronto (secao 3); falta so a DATA"><icon BUILTIN="hourglass"/></node></node>
</node>

<node TEXT="Semana -4: Capitulo de amostra" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<node TEXT="Enviar o Cap 4 completo para a lista"><icon BUILTIN="full-2"/><node TEXT="email pronto (secao 2, Email 2)"><icon BUILTIN="button_ok"/></node></node>
<node TEXT="Pedir feedback a 20 leitores beta"><icon BUILTIN="full-2"/></node>
<node TEXT="Coletar depoimentos preliminares (para a landing e o LinkedIn)"><icon BUILTIN="full-2"/></node>
</node>

<node TEXT="Semana -2: Pre-venda" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<node TEXT="Abrir pre-venda no Kiwify com desconto: R$49 (vs R$79)"><icon BUILTIN="full-3"/></node>
<node TEXT="Promessa: entrega no dia D do lancamento"/>
<node TEXT="Limite: primeiros 100 compradores"/>
<node TEXT="Email diario para a lista durante a pre-venda"><node TEXT="emails prontos (secao 2, Emails 3, 4 e 5)"><icon BUILTIN="button_ok"/></node></node>
<node TEXT="Orquestrador da pre-venda: executar-pre-venda.ps1 (-Status, -Setup, -DefinirLink, -DefinirDataD, -RegistrarVenda, -RegistrarEmail)"><icon BUILTIN="executable"/></node>
</node>

<node TEXT="KIWIFY - passo a passo (setup da plataforma - fazer na Semana -2)" POSITION="right" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="full-3"/>
<node TEXT="Guia detalhado: GUIA_KIWIFY.md (textos marcados 'cole:')"><icon BUILTIN="idea"/></node>

<node TEXT="AVISO" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="idea"/>
<node TEXT="A Kiwify muda o layout; nomes de botoes podem diferir"/>
<node TEXT="A logica e sempre: produto -> entrega -> preco -> checkout -> link"/>
<node TEXT="Textos prontos para colar estao no GUIA_KIWIFY.md (marcados 'cole:')"/>
</node>

<node TEXT="Passo 0 - Conta e recebimento (uma vez)" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Criar/entrar em kiwify.com.br"/>
<node TEXT="Configuracoes - Dados de recebimento: CPF/CNPJ, conta/Pix"/>
<node TEXT="Verificacao de identidade, se pedir"/>
</node>

<node TEXT="Passo 1 - Criar o produto" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Produtos - Criar produto"/>
<node TEXT="Tipo: Digital"/>
<node TEXT="Formato: Ebook / Arquivo (nao e curso em video)"/>
</node>

<node TEXT="Passo 2 - Dados do produto" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Nome: Planejamento de Experimentos em Usinagem (PDF + EPUB)"><font NAME="Consolas"/></node>
<node TEXT="Descricao: colar a pagina de vendas (GUIA_KIWIFY.md / LANCAMENTO_textos.md secao 4)"/>
<node TEXT="Capa: figuras/capa.png (ou provisoria), ~1200x1600"/>
<node TEXT="Categoria: Educacao / Tecnico"/>
</node>

<node TEXT="Passo 3 - Entrega do arquivo" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Entrega por arquivo (download) - mais simples para ebook"/>
<node TEXT="Subir DOIS arquivos: PDF e EPUB finais"/>
<node TEXT="Arquivos gerados local com 'quarto render' (sem perfil = livro completo)"><icon BUILTIN="idea"/></node>
<node TEXT="Mensagem de entrega: pronta no GUIA_KIWIFY.md"/>
</node>

<node TEXT="Passo 4 - Preco e ofertas" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Oferta 1 - Pre-venda: R$ 49,00 (ancoragem R$ 79,00 riscado)"><font NAME="Consolas"/></node>
<node TEXT="Oferta 2 - Preco cheio: R$ 79,00 (criar e ativar depois)"><font NAME="Consolas"/></node>
<node TEXT="Limite de 100: controle MANUAL - trocar o link divulgado quando bater a meta"><icon BUILTIN="messagebox_warning"/></node>
</node>

<node TEXT="Passo 5 - Checkout" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Pagamentos: Pix + cartao + boleto (todos ligados)"/>
<node TEXT="Parcelamento: ate 12x (opcional)"/>
<node TEXT="Pedir so nome + email (nao travar a conversao)"/>
</node>

<node TEXT="Passo 6 - Pegar o LINK" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="bookmark"/>
<node TEXT="Ofertas - Pre-venda - copiar link de checkout (pay.kiwify.com.br/...)"/>
<node TEXT="ESSE link = LINK_KIWIFY (me mandar para eu trocar no site e nos emails)"><icon BUILTIN="yes"/></node>
</node>

<node TEXT="Passo 7 - Transacao TESTE (antes de divulgar)" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="messagebox_warning"/>
<node TEXT="Usar modo teste/sandbox se a conta tiver"/>
<node TEXT="Senao: comprar R$49 no Pix voce mesmo e reembolsar depois"/>
<node TEXT="Validar: pagamento -> email -> download do PDF e do EPUB"/>
</node>

<node TEXT="Passo 8 - Entrega no dia D" FOLDED="true">
<font BOLD="true"/>
<node TEXT="(A) Entrega imediata - mais simples (livro ja pronto)"/>
<node TEXT="(B) Entrega agendada - subir PDF provisorio e trocar no dia D"/>
</node>

<node TEXT="Passo 9 - Garantia" FOLDED="true">
<font BOLD="true"/>
<node TEXT="7 dias (art. 49 CDC)"/>
<node TEXT="Email de suporte visivel"/>
</node>

<node TEXT="CHECKLIST antes de divulgar" FOLDED="true">
<font BOLD="true"/>
<node TEXT="[ ] Recebimento cadastrado"/>
<node TEXT="[ ] Produto criado, nome + descricao"/>
<node TEXT="[ ] PDF e EPUB subidos e baixando"/>
<node TEXT="[ ] Oferta R$49 (e R$79 criada)"/>
<node TEXT="[ ] Checkout Pix/cartao/boleto"/>
<node TEXT="[ ] Garantia 7 dias"/>
<node TEXT="[ ] Transacao teste OK"/>
<node TEXT="[ ] Link de checkout copiado"/>
</node>

<node TEXT="DEPOIS, me mande" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="mail"/>
<node TEXT="LINK_KIWIFY (oferta de pre-venda)"/>
<node TEXT="LINK_AMAZON_KDP (impresso), quando tiver"/>
<node TEXT="DATA de lancamento, quando definir"/>
<node TEXT="-> eu troco no comprar.qmd e no LANCAMENTO_textos.md, comito e publico"/>
</node>
</node>

<node TEXT="Configuracoes finais comerciais" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<node TEXT="Publicar PDF/EPUB final no Kiwify"><icon BUILTIN="full-4"/><node TEXT="pagina de vendas pronta (secao 4)"><icon BUILTIN="button_ok"/></node></node>
<node TEXT="Publicar impresso no Amazon KDP (status 'em revisao')"><icon BUILTIN="full-4"/></node>
<node TEXT="Aguardar aprovacao do KDP (~72h) - comecar cedo por causa do prazo"><icon BUILTIN="hourglass"/></node>
<node TEXT="Validar o fluxo de compra com uma transacao teste"><icon BUILTIN="yes"/></node>
<node TEXT="Configurar Google Ads (campanha pausada, pronta para ativar no dia D)"/>
</node>

<node TEXT="TEXTOS PRONTOS (LANCAMENTO_textos.md)" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<node TEXT="1. Post do LinkedIn (anuncio -6)"/>
<node TEXT="2. Sequencia de 5 emails (anuncio, amostra, pre-venda, urgencia, lancamento)"/>
<node TEXT="3. Landing + countdown"/>
<node TEXT="4. Pagina de vendas Kiwify (com garantia art. 49 CDC e FAQ)"/>
<node TEXT="Marcadores a preencher: [DATA], [LINK KIWIFY], [LINK AMOSTRA], [LINK AMAZON KDP], [DEPOIMENTO]"><icon BUILTIN="idea"/></node>
</node>

<node TEXT="SEQUENCIA / DEPENDENCIAS" POSITION="left" FOLDED="true">
<font BOLD="true"/>
<node TEXT="0) ANTES de tudo: tirar o livro completo do site publico (pre-requisito critico)"/>
<node TEXT="1) KDP primeiro (72h de revisao) em paralelo com a Semana -6"/>
<node TEXT="2) -6 anuncio -> -4 amostra+beta -> -2 pre-venda -> dia D lancamento"/>
<node TEXT="3) Transacao teste ANTES de abrir a pre-venda ao publico"/>
</node>

</node>
</map>
