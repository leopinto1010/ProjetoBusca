% Thiago de Castro Valverde 14609241
% Leonardo Codeceira Goncalves Pinto 14588200
% Leonardo SIlva Cardoso - 14588509
% Gabriel dos Santos Alves - 14614032
% Felipe de Oliveira Gomes 14613841
% Alexandre Minoru Ishi Junior - 14555134
% SSC0630 - Inteligência Artificial
% Profa. Solange Oliveira Rezende
% Trabalho 01
% Busca Cega - Usando Busca em Profundidade Backward
% busca_em_profundidade(Origem, Destino, CustoMedioKm, Caminho, DistanciaTotal, PedagioTotal, CustoTotal)
% exemplo: ?busca_em_profundidade("São José do Rio Preto", "Ribeirão Preto", 1.20, Caminho, DistanciaTotal, PedagioTotal, CustoTotal).
%
% Para rodar, utilize: https://swish.swi-prolog.org/
% Regras ===================================================================================================

% caminho("Cidade Origem", "Cidade Destino", "Distância Real", "Distância em linha Reta", "Pedágio")

caminho("São José do Rio Preto", "José Bonifácio", 50.119, 41.33, 10.1).
caminho("São José do Rio Preto", "Uchoa", 31.728, 26.45, 0.0).
caminho("São José do Rio Preto", "Olímpia", 54.018, 49.12, 0.0).

caminho("José Bonifácio", "Novo Horizonte", 71.656, 65.51, 0.0).

caminho("Uchoa", "José Bonifácio", 75.343, 52.9, 10.1).
caminho("Uchoa", "Novo Horizonte", 62.793, 56.1, 0.0).
caminho("Uchoa", "Catanduva", 36.323, 28.82, 19.0).
caminho("Uchoa", "Tabapuã", 18.826, 15.11, 4.1).

caminho("Olímpia", "Tabapuã", 30.564, 28.46, 0.0).
caminho("Olímpia", "Severínia", 17.86, 13.6, 0.0).

caminho("Novo Horizonte", "Borborema", 25.517, 23.46, 0.0).

caminho("Catanduva", "Itajobi", 22.549, 21.66, 0.0).
caminho("Catanduva", "Matão", 86.659, 81.75, 13.2).
caminho("Catanduva", "Taquaritinga", 71.65, 56.43, 13.2).
caminho("Catanduva", "Vista Alegre do Alto", 47.129, 35.92, 12.3).

caminho("Tabapuã", "Catanduva", 26.531, 20.0, 0.0).
caminho("Tabapuã", "Palmares Paulista", 30.676, 27.25, 0.0).

caminho("Severínia", "Tabapuã", 42.271, 29.39, 0.0).
caminho("Severínia", "Palmares Paulista", 44.398, 30.63, 0.0).
caminho("Severínia", "Bebedouro", 36.11, 35.08, 0.0).

caminho("Borborema", "Ibitinga", 34.704, 28.95, 0.0).

caminho("Itajobi", "Novo Horizonte", 27.337, 23.95, 0.0).

caminho("Matão", "Ibitinga", 65.097, 51.63, 0.0).
caminho("Matão", "Araraquara", 34.336, 27.28, 21.9).

caminho("Taquaritinga", "Itápolis", 42.374, 38.08, 9.4).
caminho("Taquaritinga", "Matão", 36.598, 26.97, 0.0).

caminho("Vista Alegre do Alto", "Matão", 72.223, 55.18, 7.5).
caminho("Vista Alegre do Alto", "Taquaritinga", 38.272, 28.34, 7.5).
caminho("Vista Alegre do Alto", "Monte Alto", 20.206, 17.14, 7.5).

caminho("Palmares Paulista", "Catanduva", 22.253, 18.63, 0.0).
caminho("Palmares Paulista", "Vista Alegre do Alto", 27.046, 20.5, 12.3).

caminho("Bebedouro", "Palmares Paulista", 39.651, 36.32, 12.3).
caminho("Bebedouro", "Vista Alegre do Alto", 42.631, 30.22, 0.0).
caminho("Bebedouro", "Jaboticabal", 44.483, 40.25, 9.8).
caminho("Bebedouro", "Barrinha", 68.303, 45.06, 26.7).
caminho("Bebedouro", "Ribeirão Preto", 81.174, 75.66, 20.7).

caminho("Ibitinga", "Araraquara", 77.557, 68.02, 21.9).

caminho("Itápolis", "Borborema", 35.822, 27.22, 0.0).
caminho("Itápolis", "Ibitinga", 21.17, 17.86, 0.0).
caminho("Itápolis", "Matão", 54.892, 46.5, 9.4).

caminho("Monte Alto", "Taquaritinga", 24.814, 15.12, 0.0).
caminho("Monte Alto", "Jaboticabal", 21.344, 18.41, 0.0).

caminho("Jaboticabal", "Taquaritinga", 28.633, 25.35, 0.0).
caminho("Jaboticabal", "Pradópolis", 29.651, 28.17, 0.0).

caminho("Barrinha", "Jaboticabal", 19.462, 18.07, 16.9).
caminho("Barrinha", "Ribeirão Preto", 38.498, 36.3, 9.1).

caminho("Ribeirão Preto", "Dumont", 20.996, 18.65, 0.0).

caminho("Dumont", "Pradópolis", 17.766, 16.79, 0.0).

% Busca em Profundidade  =================================================================================================

busca_em_profundidade(Origem, Destino, CustoMedioKm, Caminho, DistanciaTotal, PedagioTotal, CustoTotal) :-
    busca_em_profundidade_aux(Origem, [Destino], Caminho, DistanciaTotal, PedagioTotal),
    CustoTotal is (DistanciaTotal * CustoMedioKm) + PedagioTotal.

busca_em_profundidade_aux(Origem, [Origem|Caminho], [Origem|Caminho], 0, 0).

busca_em_profundidade_aux(Origem, [Atual|Caminho], CaminhoFinal, DistanciaTotal, PedagioTotal) :-
    caminho(Proximo, Atual, DistanciaTrecho, _, PedagioTrecho),
    not(membro(Proximo, [Atual|Caminho])),
    busca_em_profundidade_aux(Origem, [Proximo, Atual|Caminho], CaminhoFinal, DistanciaParcial, PedagioParcial),

    DistanciaTotal is DistanciaParcial + DistanciaTrecho,
    PedagioTotal is PedagioParcial + PedagioTrecho.


membro(X, [X|_]).
membro(X, [_|T]) :-
    membro(X, T).


% Exemplo de uso =================================================================================================
% ?- busca_em_profundidade("São José do Rio Preto", "Ribeirão Preto", Caminho, DistanciaTotal, PedagioTotal).