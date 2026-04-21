% Regras Prolog
% trecho("Cidade Origem", "Cidade Destino", "Distância Real", "Pedágio")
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

% 2. Crie a regra oficial que o A* vai chamar % para evitar o loop infinito
% Lê do fato normal (Ida)
linha_reta(A, B, Dist) :- fato_linha_reta(A, B, Dist).

% Lê do fato invertido (Volta)
linha_reta(A, B, Dist) :- fato_linha_reta(B, A, Dist).

% Regra de Reflexividade (Uma cidade para ela mesma é 0)
linha_reta(Cidade, Cidade, 0).

% ---------------------------------------------------------
% 1. PONTO DE ENTRADA DO PROGRAMA
% ---------------------------------------------------------
% a_estrela(Origem, Destino, CustoKm, CaminhoFinal, CustoTotal)
a_estrela(Origem, Destino, CustoKm, Caminho, CustoTotal) :-
    heuristica(Origem, Destino, CustoKm, H),
    F is 0 + H,
    % Inicia a busca. Formato do nó na Fila: no(F, G, CidadeAtual, CaminhoAteAqui)
    % A Lista de Visitados (Fechados) começa vazia: []
    busca([no(F, 0, Origem, [Origem])], Destino, CustoKm, [], CaminhoInvertido, CustoTotal),
    % O caminho é construído de trás pra frente, então invertemos no final
    reverse(CaminhoInvertido, Caminho).


% ---------------------------------------------------------
% 2. CONDIÇÃO DE PARADA (SUCESSO)
% ---------------------------------------------------------
% Se o primeiro elemento da fila (o de menor F) for o Destino, terminamos!
busca([no(_, G, Destino, CaminhoAteAqui) | _], Destino, _, _, CaminhoAteAqui, G).


% ---------------------------------------------------------
% 3. LOOP DE EXPANSÃO DOS NÓS
% ---------------------------------------------------------
busca([no(_, G, Atual, CaminhoAteAqui) | RestoFila], Destino, CustoKm, Visitados, CaminhoFinal, CustoFinal) :-
    % Garante que não vamos expandir um nó já visitado
    \+ member(Atual, Visitados),
    
    % Encontra todos os vizinhos válidos do nó Atual
    findall(
        no(NovoF, NovoG, ProximaCidade, [ProximaCidade | CaminhoAteAqui]),
        (
            % Busca uma ligação no banco de dados (ida ou volta, dependendo de como modelaram)
            trecho(Atual, ProximaCidade, DistReal, Pedagio),
            
            % O vizinho não pode já ter sido expandido (Fechados)
            \+ member(ProximaCidade, Visitados),
            % O vizinho não pode estar no caminho atual (evita ir e voltar no mesmo passo)
            \+ member(ProximaCidade, CaminhoAteAqui),
            
            % Calcula g(n): Custo até o pai + Custo da aresta em Reais + Pedágio
            NovoG is G + (DistReal * CustoKm) + Pedagio,
            
            % Calcula h(n): Distância em linha reta do Vizinho até o Destino final
            heuristica(ProximaCidade, Destino, CustoKm, H),
            
            % Calcula f(n)
            NovoF is NovoG + H
        ),
        Vizinhos
    ),
    
    % Junta os novos vizinhos com o restante da fila antiga
    append(RestoFila, Vizinhos, FilaDesordenada),
    
    % Ordena a fila. Como o 'F' é o primeiro argumento do termo 'no/4', 
    % os menores valores de F ficam automaticamente no topo (Fila de Prioridade)
    sort(FilaDesordenada, NovaFilaAbertos),
    
    % Chamada recursiva, adicionando a cidade Atual na lista de Visitados
    busca(NovaFilaAbertos, Destino, CustoKm, [Atual | Visitados], CaminhoFinal, CustoFinal).


% ---------------------------------------------------------
% 4. FUNÇÃO HEURÍSTICA h(n)
% ---------------------------------------------------------
% Aqui vocês usarão os dados da terceira tabela (Distância em linha reta).
% É vital que vocês tenham fatos dessa matriz no formato: 
% linha_reta('CidadeA', 'CidadeB', Distancia).
heuristica(Atual, Destino, CustoKm, H) :-
    linha_reta(Atual, Destino, DistReta),
    H is DistReta * CustoKm.

% Caso Atual e Destino sejam iguais, a heurística é 0
heuristica(Destino, Destino, _, 0).