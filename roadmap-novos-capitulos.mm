<map version="freeplane 1.11.5">
<node TEXT="ROADMAP - Novos capitulos (expansao do livro)" FOLDED="false">
<font BOLD="true" SIZE="16"/>

<node TEXT="COMO LER" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="info"/>
<node TEXT="Implantacao por ONDAS de prioridade (1 a 4)"/>
<node TEXT="Cada capitulo segue o MESMO esqueleto dos Cap 4-10:"/>
<node TEXT="   abstract - secoes - exemplo resolvido - codigo R/Python - exercicios resolvidos + gabarito"><icon BUILTIN="idea"/></node>
<node TEXT="Reaproveitar os dados do estudo de caso sempre que possivel (nada inventado)"><icon BUILTIN="button_ok"/></node>
</node>

<node TEXT="ONDA 1 - Completar o metodo (prioridade)" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="full-1"/>

<node TEXT="Item 1 - Fatoriais fracionados 2^(k-p)">
<node TEXT="Encaixe: Parte II, entre Cap 4 (fatorial completo) e Cap 5 (PCC)"/>
<node TEXT="Escopo: geradores e relacao de definicao; resolucao III/IV/V; confundimento (aliasing); Plackett-Burman (triagem); quando fracionar"/>
<node TEXT="Exemplo: triagem fracionada com os fatores do estudo (Liga, vc, f, ap, lub)"/>
<node TEXT="Codigo: R (FrF2 ja usado no Cap 4)"/>
<node TEXT="Exercicios: montar um 2^(5-1), achar aliases, escolher resolucao (+ gabarito)"/>
<node TEXT="Esforco: MEDIO"><icon BUILTIN="hourglass"/></node>
<node TEXT="Depende de: Cap 4"/>
</node>

<node TEXT="Item 2 - Projeto robusto e metodos de Taguchi">
<node TEXT="Encaixe: Parte II, apos o Cap 6 (ou nova subsecao de metodos)"/>
<node TEXT="Escopo: arranjos ortogonais (L8/L9/L16); razao sinal-ruido (menor/maior/nominal-melhor); fatores de controle x ruido; projeto de parametros robusto; Taguchi x DOE classico"/>
<node TEXT="Exemplo: reanalisar um subconjunto do estudo pela razao S/N"/>
<node TEXT="Codigo: R (qualityTools / pid)"/>
<node TEXT="Exercicios: montar L9, calcular S/N, escolher niveis robustos (+ gabarito)"/>
<node TEXT="Esforco: MEDIO"><icon BUILTIN="hourglass"/></node>
<node TEXT="Depende de: Cap 4"/>
<node TEXT="Muito citado na literatura de usinagem - alto apelo pratico"><icon BUILTIN="yes"/></node>
</node>
</node>

<node TEXT="ONDA 2 - Diferencial / vender" POSITION="right" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="full-2"/>

<node TEXT="Item 3 - Do RSM ao aprendizado de maquina (ANN e modelos substitutos)">
<icon BUILTIN="yes"/>
<node TEXT="Encaixe: nova secao da Parte III (apos Cap 9) ou abertura de uma Parte 'Metodos avancados'"/>
<node TEXT="Escopo: do RSM ao modelo substituto; MLP (treino/validacao/teste); overfitting e regularizacao; Random Forest e Gaussian Process; RSM x ANN (quando cada um ganha); interpretabilidade (importancia/SHAP)"/>
<node TEXT="Exemplo: treinar ANN nos dados do PCC e comparar R2/erro com o modelo de 2a ordem do Cap 9"/>
<node TEXT="Codigo: R (nnet/neuralnet) e Python (scikit-learn)"/>
<node TEXT="Exercicios: treinar MLP, comparar com RSM, diagnosticar overfit (+ gabarito)"/>
<node TEXT="Esforco: ALTO"><icon BUILTIN="hourglass"/></node>
<node TEXT="Depende de: Cap 5 (RSM) e Cap 9 (modelos)"/>
<node TEXT="SEU TRUNFO: perfil de pesquisa em ANN/ML; quase sem concorrencia em portugues"><icon BUILTIN="messagebox_warning"/></node>
</node>
</node>

<node TEXT="ONDA 3 - Para a industria" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="full-3"/>

<node TEXT="Item 4 - Otimizacao economica (custo, produtividade, vida de ferramenta)">
<node TEXT="Encaixe: Parte II (apos Cap 6) ou Parte IV (aplicacao)"/>
<node TEXT="Escopo: equacao de Taylor (vida de ferramenta); custo por peca; taxa de producao; velocidade de minimo custo e de maxima producao; intervalo de maxima eficiencia; objetivo economico no multiresposta"/>
<node TEXT="Exemplo: adicionar custo/produtividade ao otimo do Cap 10"/>
<node TEXT="Exercicios: vc de minimo custo dado Taylor; Pareto custo x rugosidade (+ gabarito)"/>
<node TEXT="Esforco: MEDIO"><icon BUILTIN="hourglass"/></node>
<node TEXT="Depende de: Cap 3 (torneamento) e Cap 6"/>
</node>

<node TEXT="Item 5 - Usinagem sustentavel (MQF, a seco, eficiencia energetica)">
<node TEXT="Encaixe: Parte IV (aplicacao) ou apos Cap 10"/>
<node TEXT="Escopo: seco x jorro x MQF; energia especifica de corte; pegada de carbono; fluidos e descarte; otimizacao multiobjetivo incluindo energia/ambiente"/>
<node TEXT="Exemplo: reanalisar a lubri-refrigeracao do estudo sob a otica energetica/ambiental"/>
<node TEXT="Exercicios: funcao objetivo com energia; trade-off desempenho x sustentabilidade (+ gabarito)"/>
<node TEXT="Esforco: MEDIO"><icon BUILTIN="hourglass"/></node>
<node TEXT="Depende de: Cap 7 (lubri-refrigeracao) e Cap 6; tema ESG atual"/>
</node>
</node>

<node TEXT="ONDA 4 - Rigor" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="full-4"/>

<node TEXT="Item 6 - Incerteza de medicao e reprodutibilidade">
<node TEXT="Encaixe: capitulo curto na Parte II ou apendice tecnico"/>
<node TEXT="Escopo: propagacao de incerteza (GUM); intervalo de predicao x de confianca; validacao cruzada e bootstrap; como a incerteza de medicao afeta as conclusoes do DOE"/>
<node TEXT="Exemplo: propagar incerteza no ponto otimo do Cap 10"/>
<node TEXT="Exercicios: intervalo de predicao; bootstrap de um efeito (+ gabarito)"/>
<node TEXT="Esforco: BAIXO-MEDIO"><icon BUILTIN="hourglass"/></node>
<node TEXT="Depende de: Cap 8/9 (modelos)"/>
</node>
</node>

<node TEXT="SEQUENCIA RECOMENDADA" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<icon BUILTIN="yes"/>
<node TEXT="1o) Item 1 Fracionados + Item 2 Taguchi - fecham as lacunas obvias de um livro de DOE"/>
<node TEXT="2o) Item 3 ANN/ML - diferencial de mercado e seu trunfo"/>
<node TEXT="3o) Item 4 Economica + Item 5 Sustentabilidade - valor para o praticante"/>
<node TEXT="4o) Item 6 Incerteza - rigor final"/>
<node TEXT="Dica: lancar como 2a edicao ampliada, ou vender os novos capitulos como modulo extra"><icon BUILTIN="idea"/></node>
</node>

<node TEXT="PROXIMO PASSO" POSITION="left" FOLDED="false">
<font BOLD="true"/>
<node TEXT="Escolher 1 item e eu desenvolvo o roteiro detalhado (secoes + exemplo + exercicios)"/>
<node TEXT="Comecar pelo Item 1 (fracionados) e seguir a onda"/>
</node>

</node>
</map>
