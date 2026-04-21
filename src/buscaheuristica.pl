% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%   DEFINIÇÃO DE REGRAS - TRECHO
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
% trecho("CidadeOrigem", "CidadeDestino", "DistânciaReal", "Pedágio").

trecho("São José do Rio Preto", "Araraquara", 168.35, 54.1).
trecho("São José do Rio Preto", "Bebedouro", 104.55, 0).
trecho("Bebedouro", "Ribeirão Preto", 34.5, 9.1).
trecho("Araraquara", "Ribeirão Preto", 91.9, 18.3).

% fato_linha_reta("Cidade A", "Cidade B", "Distância em linha reta")
linhafato_linha_reta_reta("São José do Rio Preto", "Araraquara", 164.16).
fato_linha_reta("São José do Rio Preto", "Bebedouro", 92.62).
fato_linha_reta("São José do Rio Preto", "Ribeirão Preto", 170.0).
fato_linha_reta("Bebedouro", "Ribeirão Preto", 133.07).
fato_linha_reta("Araraquara", "Ribeirão Preto", 77.04).
% 1. Mude o nome dos fatos da sua base de dados (adicione 'fato_')
fato_linha_reta("São José do Rio Preto", "Araraquara", 164.16).
fato_linha_reta("São José do Rio Preto", "Bebedouro", 92.62).



% fato_linha_reta("CidadeA", "CidadeB", "DistânciaLinhaReta").

linha_reta(A, B, Dist) :- fato_linha_reta(A,B,Dist).
linha_reta(A, B, Dist) :- fato_linha_reta(B, A, Dist).
% se houver o mapeamento de um dígrafo, manter apenas a primeira linha reta

linha_reta(Cidade, Cidade, 0). % garante que a distancia de uma mesma cidade para ela é 0
% assim, não é necessário definir essas regras.




%=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%       A*
%=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

% a_estrela("Origem", "Destino", CustoMedioKm, CaminhoFinal, CustoTotal).
a_estrela(Origem, Destino, CustoMedioKm, CaminhoFinal, CustoTotal) :-
    % CH => custo instantaneo da funcao heuristica para um trecho
    funcao_heuristica(Origem, Destino, CustoMedioKm, CH), 
    CF is 0 + CH, 
    
    % inicio de busca => expande cada cidade/nodo: nodo(CF, CG, CidadeAtual, CaminhoAteAqui)
    busca([nodo(CF, 0, Origem, [Origem])], Destino, CustoMedioKm, [], CaminhoInvertido, CustoTotal),
    
    % Inverte o caminho e joga na variavel CaminhoFinal esperada pelo usuario
    reverse(CaminhoInvertido, CaminhoFinal). 


% CONDIÇÃO DE PARADA %=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
% se o primeiro elemento da fila (de menor CF) for o destino, termina
busca([nodo(_, CG_Final, Destino, CaminhoAteAqui)| _], Destino, _, _, CaminhoAteAqui, CG_Final).


% LOOP DE EXPANSÃO %=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
busca([nodo(_, CG, Atual, CaminhoAteAqui)|RestoFila], Destino, CustoMedioKm, Visitados, CaminhoFinal, CustoFinal):-
    
    % garante que um nodo ja visitado nao sera expandido (VÍRGULA AQUI EM VEZ DE PONTO)
    not(pertence1(Atual, Visitados)), 

    % encontrar todos os vizinhos validos do nodo atual
    findall(
        nodo(NovoCF, NovoCG, ProximaCidade, [ProximaCidade | CaminhoAteAqui]),
        (
            % procura uma ligacao
            trecho(Atual, ProximaCidade, DistReal, Pedagio),

            not(pertence1(ProximaCidade, Visitados)), % o vizinho não pode já ter sido expandido
            not(pertence1(ProximaCidade, CaminhoAteAqui)), % o vizinho nao pode estar no caminho atual

            % calculo g(n): usa o CG passado pelo nodo Atual
            NovoCG is CG + (DistReal * CustoMedioKm) + Pedagio,

            % calculo h(n)
            funcao_heuristica(ProximaCidade, Destino, CustoMedioKm, CH),

            % calculo f(n): NovoCF = NovoCG + CH
            NovoCF is NovoCG + CH
        ),
        Vizinhos
    ),

    % Juntar os Vizinhos gerados com o RestoFila que já estava esperando
    append(RestoFila, Vizinhos, FilaDesordenada),

    % ordenacao da fila baseada no NovoCF
    sort(FilaDesordenada, NovaFilaAbertos),

    % chamada recursiva
    busca(NovaFilaAbertos, Destino, CustoMedioKm, [Atual | Visitados], CaminhoFinal, CustoFinal).


% FUNÇÃO HEURISTICA %=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
funcao_heuristica(Atual, Destino, CustoMedioKm, CH):-
    linha_reta(Atual, Destino, DistReta),
    CH is DistReta * CustoMedioKm. % Arrumado CustoKm para CustoMedioKm

funcao_heuristica(Destino, Destino, _, 0).


% PERTENCE1 %=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
pertence1(E, [E|_]):-!.
pertence1(E,[_|T]):-
    pertence1(E,T).