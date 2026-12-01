<map version="freeplane 1.11.5">
<node TEXT="KIWIFY - passo a passo (setup da plataforma - Semana -2)" FOLDED="false">
<font BOLD="true" SIZE="16"/>
<icon BUILTIN="full-3"/>

<node TEXT="STATUS (03/11)" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="info"/>
<node TEXT="Produto criado (aba Geral preenchida)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Area de membros montada: modulo 'O Livro' + aula 'Baixar o livro'"><icon BUILTIN="button_ok"/></node>
<node TEXT="PDF e EPUB finais gerados em C:\livro_final e subidos nos anexos"><icon BUILTIN="button_ok"/></node>
<node TEXT="Checkout (Pix/cartao/boleto) e link ativo: pay.kiwify.com.br/N1mcAx2"><icon BUILTIN="button_ok"/></node>
<node TEXT="Transacao teste APROVADA (compra -> email -> login -> PDF -> EPUB)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Entrega definida: IMEDIATA (Passo 8)"><icon BUILTIN="button_ok"/></node>
<node TEXT="FALTA: oferta R$79 (ancoragem), confirmar garantia 7 dias, apagar cupom TESTE100, definir papel da data 01/12"><icon BUILTIN="hourglass"/></node>
</node>

<node TEXT="AVISO" POSITION="right" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="idea"/>
<node TEXT="A Kiwify muda o layout; nomes de botoes podem diferir"/>
<node TEXT="A logica e sempre: produto -> entrega -> preco -> checkout -> link"/>
<node TEXT="Textos prontos para colar estao no GUIA_KIWIFY.md (marcados 'cole:')"/>
</node>

<node TEXT="Passo 0 - Conta e recebimento (uma vez)" POSITION="right" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Criar/entrar em kiwify.com.br"/>
<node TEXT="Configuracoes - Dados de recebimento: CPF/CNPJ, conta/Pix"/>
<node TEXT="Verificacao de identidade, se pedir"/>
</node>

<node TEXT="Passo 1 - Criar o produto (modal 'Criar produto')" POSITION="right" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Tipo de pagamento: Pagamento unico (compra avulsa, nao assinatura)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Entrega do conteudo: Area de membros da Kiwify"><icon BUILTIN="button_ok"/></node>
<node TEXT="Area de membros: Criar nova area de membros"><icon BUILTIN="button_ok"/></node>
<node TEXT="Tipo: Digital  |  Formato: Ebook / Arquivo (nao e curso em video)"/>
</node>

<node TEXT="Passo 2 - Dados do produto (aba Geral)" POSITION="right" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Nome: Planejamento de Experimentos em Usinagem - Fatorial, RSM e Otimizacao Multiresposta (PDF + EPUB)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Descricao: texto pronto (GUIA_KIWIFY.md / LANCAMENTO_textos.md secao 4) - 100 a 500 caracteres"><icon BUILTIN="button_ok"/></node>
<node TEXT="Pagina de vendas: https://mariocezar1971.github.io/livro-doe-usinagem/"><icon BUILTIN="button_ok"/></node>
<node TEXT="Preco: R$ 49,00 (BRL)  |  toggle 'diferentes ofertas' DESLIGADO por ora"><icon BUILTIN="button_ok"/></node>
<node TEXT="Categoria: Educacao"/>
<node TEXT="Idioma dos emails: Portugues"/>
<node TEXT="Imagem do produto: 300x250 (kiwify-produto-300x250.png, ja gerada)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Salvar produto"/>
</node>

<node TEXT="Passo 3 - Area de membros (subir os arquivos)" POSITION="right" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Abrir editor da area de membros"/>
<node TEXT="Modulo: 'O Livro (PDF + EPUB)'"><icon BUILTIN="button_ok"/></node>
<node TEXT="Aula: 'Baixar o livro' (deixar como Publicado)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Na aula -> secao ANEXOS -> subir PDF e EPUB (aceita pdf/epub, 100 MB cada)"><icon BUILTIN="button_ok"/></node>
<node TEXT="Corpo da aula: mensagem de entrega (GUIA_KIWIFY.md)"/>
<node TEXT="Ignorar a parte de VIDEO (livro nao tem video)"/>
<node TEXT="Apagar o modulo exemplo 'Organizando o Conteudo' (menu ... -> Excluir)"/>
<node TEXT="Liberacao: ver Passo 8 (imediata OU 'Por data' = dia D)"/>
</node>

<node TEXT="RENDER do PDF + EPUB (licoes aprendidas 27/10)" POSITION="left" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="messagebox_warning"/>
<node TEXT="Cada 'quarto render' LIMPA o _book: gere um, COPIE, depois gere o outro"><icon BUILTIN="stop-sign"/></node>
<node TEXT="--to pdf,epub NAO funciona nesta versao (erro 'Unknown format')"/>
<node TEXT="Dropbox trava o _book (os error 32) - marcar _book e .quarto como ignorados:">
<node TEXT="Set-Content -Path .\_book   -Stream com.dropbox.ignored -Value 1"><font NAME="Consolas"/></node>
<node TEXT="Set-Content -Path .\.quarto -Stream com.dropbox.ignored -Value 1"><font NAME="Consolas"/></node>
</node>
<node TEXT="Atalho: .\gerar-livro.ps1 faz os dois e copia para C:\livro_final"><icon BUILTIN="idea"/></node>
</node>

<node TEXT="Passo 4 - Preco e ofertas" POSITION="left" FOLDED="true">
<font BOLD="true"/>
<node TEXT="Oferta 1 - Pre-venda: R$ 49,00 (ancoragem R$ 79,00 riscado)"><font NAME="Consolas"/></node>
<node TEXT="Oferta 2 - Preco cheio: R$ 79,00 (criar e ativar depois)"><font NAME="Consolas"/><icon BUILTIN="hourglass"/></node>
<node TEXT="Limite de 100: controle MANUAL - trocar o link divulgado ao bater a meta"><icon BUILTIN="messagebox_warning"/></node>
</node>

<node TEXT="Passo 5 - Checkout" POSITION="left" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="button_ok"/>
<node TEXT="Pagamentos: Pix + cartao + boleto (todos ligados)"/>
<node TEXT="Parcelamento: ate 12x (opcional)"/>
<node TEXT="Pedir so nome + email (repetir email LIGADO)"/>
<node TEXT="Garantia: 7 dias (art. 49 CDC) - CONFIRMAR se esta ativada"><icon BUILTIN="hourglass"/></node>
</node>

<node TEXT="Passo 6 - Pegar o LINK" POSITION="left" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="button_ok"/>
<node TEXT="LINK_KIWIFY = https://pay.kiwify.com.br/N1mcAx2 (ja no comprar.qmd e nos emails)"/>
</node>

<node TEXT="Passo 7 - Transacao TESTE (antes de divulgar)" POSITION="left" FOLDED="true">
<font BOLD="true"/>
<icon BUILTIN="button_ok"/>
<node TEXT="Orquestrador: .\executar-teste-compra.ps1 (APROVADO 7/7)"/>
<node TEXT="Dica: cupom (max 89%) deixa o valor do teste simbolico; depois reembolsar e APAGAR o cupom"><icon BUILTIN="idea"/></node>
</node>

<node TEXT="Passo 8 - Entrega  (orquestrador: .\executar-entrega-diaD.ps1)" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="button_ok"/>

<node TEXT="(A) Entrega imediata - mais simples (livro ja pronto) [ESCOLHIDO]">
<icon BUILTIN="yes"/>
<node TEXT="Comprador baixa assim que o pagamento e confirmado"/>
<node TEXT=".\executar-entrega-diaD.ps1 -Modo imediata"><font NAME="Consolas"/></node>
<node TEXT="Kiwify: aula Baixar o livro > Liberacao = Imediata">
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 3   # Liberacao configurada na aula"><font NAME="Consolas"/></node>
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 4   # PDF+EPUB finais nos anexos"><font NAME="Consolas"/></node>
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 5   # alteracoes salvas"><font NAME="Consolas"/></node>
</node>
</node>

<node TEXT="(B) Entrega agendada - Liberacao 'Por data' = dia D (recomendado p/ pre-venda)">
<node TEXT="Todos os compradores recebem juntos no dia do lancamento"/>
<node TEXT=".\executar-entrega-diaD.ps1 -Modo agendada"><font NAME="Consolas"/></node>
<node TEXT=".\executar-entrega-diaD.ps1 -DataD 2026-12-01"><font NAME="Consolas"/></node>
<node TEXT="Kiwify: aula Baixar o livro > Liberacao = Por data + dia D">
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 3   # Liberacao configurada na aula"><font NAME="Consolas"/></node>
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 4   # PDF+EPUB finais nos anexos"><font NAME="Consolas"/></node>
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 5   # alteracoes salvas"><font NAME="Consolas"/></node>
<node TEXT=".\executar-entrega-diaD.ps1 -MarcarItem 6   # avisar compradores da data"><font NAME="Consolas"/></node>
</node>
</node>

<node TEXT="PENDENTE: com imediata, decidir o papel da data 01/12 (fim do desconto OU dia de divulgacao)"><icon BUILTIN="help"/></node>
</node>

<node TEXT="CHECKLIST antes de divulgar" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<node TEXT="[OK] Produto criado, nome + descricao"><icon BUILTIN="button_ok"/></node>
<node TEXT="[OK] PDF e EPUB subidos e baixando (area de membros)"><icon BUILTIN="button_ok"/></node>
<node TEXT="[OK] Checkout Pix/cartao/boleto"><icon BUILTIN="button_ok"/></node>
<node TEXT="[OK] Transacao teste OK"><icon BUILTIN="button_ok"/></node>
<node TEXT="[OK] Link de checkout copiado"><icon BUILTIN="button_ok"/></node>
<node TEXT="[OK] Entrega definida (imediata)"><icon BUILTIN="button_ok"/></node>
<node TEXT="[ ] Oferta R$79 (ancoragem) criada"/>
<node TEXT="[ ] Garantia 7 dias confirmada"/>
<node TEXT="[ ] Cupom TESTE100 apagado"/>
<node TEXT="[ ] Recebimento cadastrado"/>
</node>

<node TEXT="DEPOIS, me mande" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="mail"/>
<node TEXT="Papel da data 01/12 (fim do desconto ou so divulgacao)"/>
<node TEXT="LINK_AMAZON_KDP (impresso), quando tiver"/>
<node TEXT="-> eu preencho [DATA] nos textos, ajusto comprar.qmd, comito e publico"/>
</node>

</node>
</map>
