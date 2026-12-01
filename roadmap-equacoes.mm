<map version="freeplane 1.11.5">
<node TEXT="Equacoes do livro - mapa de referencia" FOLDED="false">
  <node TEXT="COMO USAR: &lt;bookmark&gt; = equacao numerada no Quarto (numero N.M); &lt;ideia&gt; = caixa de Fundamentacao matematica; campo pag = pagina no PDF (preencher)" POSITION="right"><icon BUILTIN="info"/></node>
  <node TEXT="Parte I - Fundamentos" POSITION="right" FOLDED="false">
    <node TEXT="Cap 1 - Por que DOE" FOLDED="true">
      <node TEXT="Modelo ilustrativo de rugosidade: Ra = 1,5 + 0,002 vc + 8 f - 0,03 vc f">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 3 - Torneamento" FOLDED="true">
      <node TEXT="Forca de cisalhamento (plano primario): Fz = Fc cos(phi) - Ff sen(phi)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Forca de compressao normal: Fn = Fc cos(gamma_o) - Ff sen(gamma_o)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
  </node>
  <node TEXT="Parte II - Metodologia DOE" POSITION="right" FOLDED="false">
    <node TEXT="Cap 4 - Fatorial 2^k" FOLDED="true">
      <node TEXT="Codificacao dos niveis: x_i = (X_i - X_0) / ((X_+1 - X_-1)/2)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Contraste: Contraste_i = soma( nivel_ij * y_j )">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Efeito: Efeito_i = Contraste_i / (2^(k-1) n)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Modelo linear geral: y = X beta + erro">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Minimos quadrados: beta_hat = (X^T X)^-1 X^T y">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Decomposicao da variancia: SQ_total = SQ_modelo + SQ_residuo">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Razao F: F0 = MQ_i / MQ_e">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="R2 ajustado: R2_aj = 1 - [SQ_res/(N-p)] / [SQ_total/(N-1)]">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Soma de quadrados de um efeito: SS = Contraste^2 / (n 2^k)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 5 - Fatorial fracionado" FOLDED="true">
      <node TEXT="Gerador -&gt; relacao de definicao: C=AB =&gt; I=ABC">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Regra de alias (multiplicar pela relacao): C I = ABC =&gt; C=AB">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Alias em 2^(5-1), I=ABCDE: A ABCDE = BCDE ; AB ABCDE = CDE">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 6 - PCC e RSM" FOLDED="true">
      <node TEXT="Modelo de 1a ordem com interacoes: y = b0 + soma(bi xi) + soma(bij xi xj) + erro">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Distancia axial ortogonal: alpha = { [(2^k+2k+n0)^(1/2) - 2^(k/2)]/2 * 2^k }^(1/4)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Distancia axial rotavel: alpha = (2^k)^(1/4)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Modelo de 2a ordem: y = b0 + soma(bi xi) + soma(bij xi xj) + soma(bii xi^2) + erro">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Minimos quadrados (matricial): beta_hat = (X'X)^-1 X'Y">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Vetor gradiente: grad g = (dg/dx, dg/dy)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Forma canonica (2a ordem): y_hat = b0 + x^T b + x^T B x">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Ponto estacionario: x_s = -(1/2) B^-1 b">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Soma de quadrados da curvatura: SS_curv = n_f n_c/(n_f+n_c) (y_f - y_c)^2">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Criterios de otimalidade: D-otimo max det(X^T X); A-otimo min tr[(X^T X)^-1]; G/I min var. de predicao">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 7 - Otimizacao multiresposta" FOLDED="true">
      <node TEXT="Modelo por resposta: y_hat_r = b0r + soma(bir xi) + soma(bijr xi xj) + soma(biir xi^2)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Desejabilidade (minimizar): d = ((U-y)/(U-L))^s em [L,U]; 1 se y&lt;=L; 0 se y&gt;=U">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Desejabilidade (maximizar): d = ((y-L)/(U-L))^s em [L,U]; 0 se y&lt;=L; 1 se y&gt;=U">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Desejabilidade global: D = (produto d_r)^(1/m)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Desejabilidade ponderada: D = (produto d_r^w_r)^(1/soma w_r)">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Desejabilidade alvo (bilateral): d=((y-L)/(T-L))^s se y&lt;=T; ((U-y)/(U-T))^t se y&gt;T">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Dominancia de Pareto: a &lt; b  sse  f_i(a)&lt;=f_i(b) p/ todo i  e  existe j: f_j(a)&lt;f_j(b)">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 8 - Taguchi (projeto robusto)" FOLDED="true">
      <node TEXT="S/N menor-melhor: S/N = -10 log10( (1/n) soma y_i^2 )">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="S/N maior-melhor: S/N = -10 log10( (1/n) soma 1/y_i^2 )">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="S/N nominal-melhor: S/N = 10 log10( y_bar^2 / s^2 )">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Perda esperada: E[L] = k [ (y_bar - T)^2 + sigma^2 ]  (vies^2 + variancia)">
        <icon BUILTIN="idea"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 9 - Incerteza e reprodutibilidade" FOLDED="true">
      <node TEXT="Propagacao de incerteza (GUM): u_c^2(y) = soma (df/dx_i)^2 u^2(x_i)">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="9.1"/>
        <attribute NAME="rotulo" VALUE="eq-gum"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Incerteza expandida: U = k u_c(y)  (k ~ 2 p/ 95%)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="IC e IP: IC = y0 +- t s sqrt(h0) ; IP = y0 +- t s sqrt(1+h0)">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="9.2"/>
        <attribute NAME="rotulo" VALUE="eq-ic-ip"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
  </node>
  <node TEXT="Parte III - Estudo de caso" POSITION="right" FOLDED="false">
    <node TEXT="Cap 10 - Projeto experimental" FOLDED="true">
      <node TEXT="Codificacao dos fatores: x_vc=(vc-400)/200; x_f=(f-0,275)/0,075; x_ap=(ap-2,5)/1,5">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 11 - Analise fatorial" FOLDED="true">
      <node TEXT="Modelo de efeitos da forca (real): F_u_hat = 585 - 26 Liga - 53,5 vc + 357 ap + 110,5 f">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 13 - Aprendizado de maquina" FOLDED="true">
      <node TEXT="Modelo substituto de 2a ordem: y_hat = b0 + soma(bi xi) + soma(bii xi^2) + soma(bij xi xj)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Neuronio (MLP): h_j = phi( soma w_ij x_i + b_j )">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Funcao de perda (treino): L = (1/n) soma (y_k - y_hat_k)^2">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 14 - Otimizacao global" FOLDED="true">
      <node TEXT="Modelo global (matricial): y_i = b0 + X'b + X'BX">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
  </node>
  <node TEXT="Parte IV - Aplicacao" POSITION="right" FOLDED="false">
    <node TEXT="Cap 16 - Otimizacao economica" FOLDED="true">
      <node TEXT="Equacao de Taylor: vc T^n = C">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="16.1"/>
        <attribute NAME="rotulo" VALUE="eq-taylor"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Taylor ampliada: vc T^n f^a ap^b = C'">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="16.2"/>
        <attribute NAME="rotulo" VALUE="eq-taylor-ampliada"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Tempo de usinagem: t_m = pi D L / (1000 vc f)">
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Custo por peca (Gilbert): C_p = Cm tm + Cm th + (Cm td + Ce)(tm/T)">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="16.3"/>
        <attribute NAME="rotulo" VALUE="eq-custo"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Tempo por peca: t_p = tm + th + td (tm/T)">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="16.4"/>
        <attribute NAME="rotulo" VALUE="eq-tempo"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
      <node TEXT="Vidas otimas: T_min_custo = (1/n -1)(td + Ce/Cm) ; T_max_prod = (1/n -1) td">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="16.5"/>
        <attribute NAME="rotulo" VALUE="eq-vidas"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
    <node TEXT="Cap 17 - Usinagem sustentavel" FOLDED="true">
      <node TEXT="Energia especifica de corte: u_c = Pc/MRR = Fc/(ap f)">
        <icon BUILTIN="bookmark"/>
        <attribute NAME="eq (Quarto)" VALUE="17.1"/>
        <attribute NAME="rotulo" VALUE="eq-energia"/>
        <attribute NAME="pag (PDF)" VALUE="?"/>
      </node>
    </node>
  </node>
</node>
</map>
