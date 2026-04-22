% BUSCA CEGA
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%   CAMINHOS
%   caminho("Cidade Origem", "Cidade Destino", "Distância Real", "Distância em linha Reta", "Pedágio")
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%caminho("Cidade Origem", "Cidade Destino", "Distância Real", "Distância em linha Reta", "Pedágio")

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

% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%   CAMINHOS INVERSOS (VOLTA)
%   caminho("Cidade Origem", "Cidade Destino", "Distância Real", "Distância em linha Reta", "Pedágio")
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

caminho("José Bonifácio", "São José do Rio Preto", 49.641, 41.33, 10.1).
caminho("Uchoa", "São José do Rio Preto", 31.545, 26.45, 0.0).
caminho("Olímpia", "São José do Rio Preto", 55.083, 49.12, 0.0).

caminho("Novo Horizonte", "José Bonifácio", 71.914, 65.51, 0.0).

caminho("José Bonifácio", "Uchoa", 74.734, 52.9, 10.1).
caminho("Novo Horizonte", "Uchoa", 62.855, 56.1, 0.0).
caminho("Catanduva", "Uchoa", 36.311, 28.82, 19.0).
caminho("Tabapuã", "Uchoa", 18.636, 15.11, 4.1).

caminho("Tabapuã", "Olímpia", 30.905, 28.46, 0.0).
caminho("Severínia", "Olímpia", 19.117, 13.6, 0.0).

caminho("Borborema", "Novo Horizonte", 27.49, 23.46, 0.0).

caminho("Itajobi", "Catanduva", 23.041, 21.66, 0.0).
caminho("Matão", "Catanduva", 87.239, 81.75, 13.2).
caminho("Taquaritinga", "Catanduva", 71.0, 56.43, 13.2).
caminho("Vista Alegre do Alto", "Catanduva", 48.43, 35.92, 12.3).

caminho("Catanduva", "Tabapuã", 26.753, 20.0, 0.0).
caminho("Palmares Paulista", "Tabapuã", 30.219, 27.25, 0.0).

caminho("Tabapuã", "Severínia", 42.333, 29.39, 0.0).
caminho("Palmares Paulista", "Severínia", 54.326, 30.63, 0.0).
caminho("Bebedouro", "Severínia", 37.762, 35.08, 0.0).

caminho("Ibitinga", "Borborema", 34.301, 28.95, 0.0).

caminho("Novo Horizonte", "Itajobi", 27.301, 23.95, 0.0).

caminho("Ibitinga", "Matão", 80.341, 51.63, 0.0).
caminho("Araraquara", "Matão", 34.084, 27.28, 21.9).

caminho("Itápolis", "Taquaritinga", 43.028, 38.08, 9.4).
caminho("Matão", "Taquaritinga", 36.256, 26.97, 0.0).

caminho("Matão", "Vista Alegre do Alto", 71.453, 55.18, 7.5).
caminho("Taquaritinga", "Vista Alegre do Alto", 38.881, 28.34, 7.5).
caminho("Monte Alto", "Vista Alegre do Alto", 19.51, 17.14, 7.5).

caminho("Catanduva", "Palmares Paulista", 21.256, 18.63, 0.0).
caminho("Vista Alegre do Alto", "Palmares Paulista", 27.405, 20.5, 12.3).

caminho("Palmares Paulista", "Bebedouro", 39.565, 36.32, 12.3).
caminho("Vista Alegre do Alto", "Bebedouro", 42.422, 30.22, 0.0).
caminho("Jaboticabal", "Bebedouro", 47.573, 40.25, 9.8).
caminho("Barrinha", "Bebedouro", 67.664, 45.06, 26.7).
caminho("Ribeirão Preto", "Bebedouro", 80.759, 75.66, 20.7).

caminho("Araraquara", "Ibitinga", 73.576, 68.02, 21.9).

caminho("Borborema", "Itápolis", 35.415, 27.22, 0.0).
caminho("Ibitinga", "Itápolis", 21.209, 17.86, 0.0).
caminho("Matão", "Itápolis", 59.026, 46.5, 9.4).

caminho("Taquaritinga", "Monte Alto", 25.711, 15.12, 0.0).
caminho("Jaboticabal", "Monte Alto", 21.726, 18.41, 0.0).

caminho("Taquaritinga", "Jaboticabal", 30.324, 25.35, 0.0).
caminho("Pradópolis", "Jaboticabal", 31.566, 28.17, 0.0).

caminho("Jaboticabal", "Barrinha", 21.627, 18.07, 16.9).
caminho("Ribeirão Preto", "Barrinha", 40.066, 36.3, 9.1).

caminho("Dumont", "Ribeirão Preto", 21.607, 18.65, 49.1).

caminho("Pradópolis", "Dumont", 18.941, 16.79, 0.0).






















% BUSCA HEURISTICA
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%   DEFINIÇÃO DE REGRAS - TRECHO
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
% trecho("CidadeOrigem", "CidadeDestino", "DistânciaReal", "Pedágio").
% fato_linha_reta("CidadeOrigem", "CidadeDestino", "DistanciaLinhaReta").

trecho("São José do Rio Preto", "José Bonifácio", 50.119, 10.1).
trecho("São José do Rio Preto", "Uchoa", 31.728, 0.0).
trecho("São José do Rio Preto", "Olímpia", 54.018, 0.0).
% trecho("São José do Rio Preto", "Catanduva", 58.804, 19.0).

trecho("José Bonifácio", "Novo Horizonte", 71.656, 0.0).

trecho("Uchoa", "José Bonifácio", 75.343, 10.1).
trecho("Uchoa", "Novo Horizonte", 62.793, 0.0).
trecho("Uchoa", "Catanduva", 36.323, 19.0).
trecho("Uchoa", "Tabapuã", 18.826, 4.1).

trecho("Olímpia", "Tabapuã", 30.564, 0.0).
trecho("Olímpia", "Severínia", 17.86, 0.0).

trecho("Novo Horizonte", "Borborema", 25.517, 0.0).

trecho("Catanduva", "Itajobi", 22.549, 0.0).
trecho("Catanduva", "Matão", 86.659, 13.2).
trecho("Catanduva", "Taquaritinga", 71.65, 13.2).
trecho("Catanduva", "Vista Alegre do Alto", 47.129, 12.3).
% trecho("Catanduva", "Araraquara", 115.002, 35.1).

trecho("Tabapuã", "Catanduva", 26.531, 0.0).
trecho("Tabapuã", "Palmares Paulista", 30.676, 0.0).

trecho("Severínia", "Tabapuã", 42.271, 0.0).
trecho("Severínia", "Palmares Paulista", 44.398, 0.0).
trecho("Severínia", "Bebedouro", 36.11, 0.0).

trecho("Borborema", "Ibitinga", 34.704, 0.0).

trecho("Itajobi", "Novo Horizonte", 27.337, 0.0).

trecho("Matão", "Ibitinga", 65.097, 0.0).
trecho("Matão", "Araraquara", 34.336, 21.9).

trecho("Taquaritinga", "Itápolis", 42.374, 9.4).
trecho("Taquaritinga", "Matão", 36.598, 0.0).

trecho("Vista Alegre do Alto", "Matão", 72.223, 7.5).
trecho("Vista Alegre do Alto", "Taquaritinga", 38.272, 7.5).
trecho("Vista Alegre do Alto", "Monte Alto", 20.206, 7.5).

trecho("Palmares Paulista", "Catanduva", 22.253, 0.0).
trecho("Palmares Paulista", "Vista Alegre do Alto", 27.046, 12.3).

trecho("Bebedouro", "Palmares Paulista", 39.651, 12.3).
trecho("Bebedouro", "Vista Alegre do Alto", 42.631, 0.0).
trecho("Bebedouro", "Jaboticabal", 44.483, 9.8).
trecho("Bebedouro", "Barrinha", 68.303, 26.7).
trecho("Bebedouro", "Ribeirão Preto", 81.174, 20.7).

trecho("Ibitinga", "Araraquara", 77.557, 21.9).

trecho("Itápolis", "Borborema", 35.822, 0.0).
trecho("Itápolis", "Ibitinga", 21.17, 0.0).
trecho("Itápolis", "Matão", 54.892, 9.4).

trecho("Monte Alto", "Taquaritinga", 24.814, 0.0).
trecho("Monte Alto", "Jaboticabal", 21.344, 0.0).

trecho("Jaboticabal", "Taquaritinga", 28.633, 0.0).
trecho("Jaboticabal", "Pradópolis", 29.651, 0.0).

trecho("Barrinha", "Jaboticabal", 19.462, 16.9).
trecho("Barrinha", "Ribeirão Preto", 38.498, 9.1).

trecho("Ribeirão Preto", "Dumont", 20.996, 0.0).

trecho("Dumont", "Pradópolis", 17.766, 0.0).

% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%   CAMINHOS INVERSOS (VOLTA)
%   respeitando a assimetria de distância e pedágio
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

trecho("José Bonifácio", "São José do Rio Preto", 49.641, 10.1).
trecho("Uchoa", "São José do Rio Preto", 31.545, 0.0).
trecho("Olímpia", "São José do Rio Preto", 55.083, 0.0).

trecho("Novo Horizonte", "José Bonifácio", 71.914, 0.0).

trecho("José Bonifácio", "Uchoa", 74.734, 10.1).
trecho("Novo Horizonte", "Uchoa", 62.855, 0.0).
trecho("Catanduva", "Uchoa", 36.311, 19.0).
trecho("Tabapuã", "Uchoa", 18.636, 4.1).

trecho("Tabapuã", "Olímpia", 30.905, 0.0).
trecho("Severínia", "Olímpia", 19.117, 0.0).

trecho("Borborema", "Novo Horizonte", 27.49, 0.0).

trecho("Itajobi", "Catanduva", 23.041, 0.0).
trecho("Matão", "Catanduva", 87.239, 13.2).
trecho("Taquaritinga", "Catanduva", 71.0, 13.2).
trecho("Vista Alegre do Alto", "Catanduva", 48.43, 12.3).

trecho("Catanduva", "Tabapuã", 26.753, 0.0).
trecho("Palmares Paulista", "Tabapuã", 30.219, 0.0).

trecho("Tabapuã", "Severínia", 42.333, 0.0).
trecho("Palmares Paulista", "Severínia", 54.326, 0.0).
trecho("Bebedouro", "Severínia", 37.762, 0.0).

trecho("Ibitinga", "Borborema", 34.301, 0.0).

trecho("Novo Horizonte", "Itajobi", 27.301, 0.0).

trecho("Ibitinga", "Matão", 80.341, 0.0).
trecho("Araraquara", "Matão", 34.084, 21.9).

trecho("Itápolis", "Taquaritinga", 43.028, 9.4).
trecho("Matão", "Taquaritinga", 36.256, 0.0).

trecho("Matão", "Vista Alegre do Alto", 71.453, 7.5).
trecho("Taquaritinga", "Vista Alegre do Alto", 38.881, 7.5).
trecho("Monte Alto", "Vista Alegre do Alto", 19.51, 7.5).

trecho("Catanduva", "Palmares Paulista", 21.256, 0.0).
trecho("Vista Alegre do Alto", "Palmares Paulista", 27.405, 12.3).

trecho("Palmares Paulista", "Bebedouro", 39.565, 12.3).
trecho("Vista Alegre do Alto", "Bebedouro", 42.422, 0.0).
trecho("Jaboticabal", "Bebedouro", 47.573, 9.8).
trecho("Barrinha", "Bebedouro", 67.664, 26.7).
trecho("Ribeirão Preto", "Bebedouro", 80.759, 20.7).

trecho("Araraquara", "Ibitinga", 73.576, 21.9).

trecho("Borborema", "Itápolis", 35.415, 0.0).
trecho("Ibitinga", "Itápolis", 21.209, 0.0).
trecho("Matão", "Itápolis", 59.026, 9.4).

trecho("Taquaritinga", "Monte Alto", 25.711, 0.0).
trecho("Jaboticabal", "Monte Alto", 21.726, 0.0).

trecho("Taquaritinga", "Jaboticabal", 30.324, 0.0).
trecho("Pradópolis", "Jaboticabal", 31.566, 0.0).

trecho("Jaboticabal", "Barrinha", 21.627, 16.9).
trecho("Ribeirão Preto", "Barrinha", 40.066, 9.1).

trecho("Dumont", "Ribeirão Preto", 21.607, 49.1).

trecho("Pradópolis", "Dumont", 18.941, 0.0).

% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
%   CAMINHOS LINHA RETA
% =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

% 1. origem: São José do Rio Preto
fato_linha_reta("São José do Rio Preto", "José Bonifácio", 41.33).
fato_linha_reta("São José do Rio Preto", "Uchoa", 26.45).
fato_linha_reta("São José do Rio Preto", "Tabapuã", 39.54).
fato_linha_reta("São José do Rio Preto", "Novo Horizonte", 74.22).
fato_linha_reta("São José do Rio Preto", "Itajobi", 64.97).
fato_linha_reta("São José do Rio Preto", "Olímpia", 49.12).
fato_linha_reta("São José do Rio Preto", "Catanduva", 55.24).
fato_linha_reta("São José do Rio Preto", "Severínia", 59.36).
fato_linha_reta("São José do Rio Preto", "Borborema", 95.32).
fato_linha_reta("São José do Rio Preto", "Palmares Paulista", 66.76).
fato_linha_reta("São José do Rio Preto", "Itápolis", 105.01).
fato_linha_reta("São José do Rio Preto", "Ibitinga", 119.04).
fato_linha_reta("São José do Rio Preto", "Vista Alegre do Alto", 87.26).
fato_linha_reta("São José do Rio Preto", "Bebedouro", 92.62).
fato_linha_reta("São José do Rio Preto", "Monte Alto", 104.18).
fato_linha_reta("São José do Rio Preto", "Taquaritinga", 111.29).
fato_linha_reta("São José do Rio Preto", "Jaboticabal", 120.15).
fato_linha_reta("São José do Rio Preto", "Matão", 136.98).
fato_linha_reta("São José do Rio Preto", "Barrinha", 133.07).
fato_linha_reta("São José do Rio Preto", "Pradópolis", 148.32).
fato_linha_reta("São José do Rio Preto", "Araraquara", 164.16).
fato_linha_reta("São José do Rio Preto", "Dumont", 153.0).
fato_linha_reta("São José do Rio Preto", "Ribeirão Preto", 167.29).

% 2. origem: José Bonifácio
fato_linha_reta("José Bonifácio", "Uchoa", 52.9).
fato_linha_reta("José Bonifácio", "Tabapuã", 67.7).
fato_linha_reta("José Bonifácio", "Novo Horizonte", 65.51).
fato_linha_reta("José Bonifácio", "Itajobi", 70.58).
fato_linha_reta("José Bonifácio", "Olímpia", 87.2).
fato_linha_reta("José Bonifácio", "Catanduva", 73.67).
fato_linha_reta("José Bonifácio", "Severínia", 94.69).
fato_linha_reta("José Bonifácio", "Borborema", 88.93).
fato_linha_reta("José Bonifácio", "Palmares Paulista", 90.86).
fato_linha_reta("José Bonifácio", "Itápolis", 108.15).
fato_linha_reta("José Bonifácio", "Ibitinga", 117.23).
fato_linha_reta("José Bonifácio", "Vista Alegre do Alto", 109.59).
fato_linha_reta("José Bonifácio", "Bebedouro", 123.7).
fato_linha_reta("José Bonifácio", "Monte Alto", 124.66).
fato_linha_reta("José Bonifácio", "Taquaritinga", 127.22).
fato_linha_reta("José Bonifácio", "Jaboticabal", 142.59).
fato_linha_reta("José Bonifácio", "Matão", 149.34).
fato_linha_reta("José Bonifácio", "Barrinha", 158.19).
fato_linha_reta("José Bonifácio", "Pradópolis", 169.9).
fato_linha_reta("José Bonifácio", "Araraquara", 175.06).
fato_linha_reta("José Bonifácio", "Dumont", 177.85).
fato_linha_reta("José Bonifácio", "Ribeirão Preto", 194.13).

% 3. origem: Uchoa
fato_linha_reta("Uchoa", "Tabapuã", 15.11).
fato_linha_reta("Uchoa", "Novo Horizonte", 56.1).
fato_linha_reta("Uchoa", "Itajobi", 41.25).
fato_linha_reta("Uchoa", "Olímpia", 37.41).
fato_linha_reta("Uchoa", "Catanduva", 28.82).
fato_linha_reta("Uchoa", "Severínia", 42.34).
fato_linha_reta("Uchoa", "Borborema", 74.16).
fato_linha_reta("Uchoa", "Palmares Paulista", 41.26).
fato_linha_reta("Uchoa", "Itápolis", 80.12).
fato_linha_reta("Uchoa", "Ibitinga", 95.22).
fato_linha_reta("Uchoa", "Vista Alegre do Alto", 61.58).
fato_linha_reta("Uchoa", "Bebedouro", 71.15).
fato_linha_reta("Uchoa", "Monte Alto", 78.27).
fato_linha_reta("Uchoa", "Taquaritinga", 84.89).
fato_linha_reta("Uchoa", "Jaboticabal", 94.8).
fato_linha_reta("Uchoa", "Matão", 110.54).
fato_linha_reta("Uchoa", "Barrinha", 108.67).
fato_linha_reta("Uchoa", "Pradópolis", 122.91).
fato_linha_reta("Uchoa", "Araraquara", 137.73).
fato_linha_reta("Uchoa", "Dumont", 128.6).
fato_linha_reta("Uchoa", "Ribeirão Preto", 143.76).

% 4. origem: Tabapuã
fato_linha_reta("Tabapuã", "Novo Horizonte", 58.9).
fato_linha_reta("Tabapuã", "Itajobi", 38.95).
fato_linha_reta("Tabapuã", "Olímpia", 28.46).
fato_linha_reta("Tabapuã", "Catanduva", 20.0).
fato_linha_reta("Tabapuã", "Severínia", 29.39).
fato_linha_reta("Tabapuã", "Borborema", 73.02).
fato_linha_reta("Tabapuã", "Palmares Paulista", 27.25).
fato_linha_reta("Tabapuã", "Itápolis", 73.74).
fato_linha_reta("Tabapuã", "Ibitinga", 90.21).
fato_linha_reta("Tabapuã", "Vista Alegre do Alto", 47.75).
fato_linha_reta("Tabapuã", "Bebedouro", 56.09).
fato_linha_reta("Tabapuã", "Monte Alto", 64.75).
fato_linha_reta("Tabapuã", "Taquaritinga", 72.77).
fato_linha_reta("Tabapuã", "Jaboticabal", 80.62).
fato_linha_reta("Tabapuã", "Matão", 99.15).
fato_linha_reta("Tabapuã", "Barrinha", 93.94).
fato_linha_reta("Tabapuã", "Pradópolis", 108.79).
fato_linha_reta("Tabapuã", "Araraquara", 126.43).
fato_linha_reta("Tabapuã", "Dumont", 113.89).
fato_linha_reta("Tabapuã", "Ribeirão Preto", 128.8).

% 5. origem: Novo Horizonte
fato_linha_reta("Novo Horizonte", "Itajobi", 23.95).
fato_linha_reta("Novo Horizonte", "Olímpia", 87.22).
fato_linha_reta("Novo Horizonte", "Catanduva", 44.74).
fato_linha_reta("Novo Horizonte", "Severínia", 84.88).
fato_linha_reta("Novo Horizonte", "Borborema", 23.46).
fato_linha_reta("Novo Horizonte", "Palmares Paulista", 60.76).
fato_linha_reta("Novo Horizonte", "Itápolis", 45.2).
fato_linha_reta("Novo Horizonte", "Ibitinga", 51.84).
fato_linha_reta("Novo Horizonte", "Vista Alegre do Alto", 69.7).
fato_linha_reta("Novo Horizonte", "Bebedouro", 96.17).
fato_linha_reta("Novo Horizonte", "Monte Alto", 78.48).
fato_linha_reta("Novo Horizonte", "Taquaritinga", 74.45).
fato_linha_reta("Novo Horizonte", "Jaboticabal", 96.5).
fato_linha_reta("Novo Horizonte", "Matão", 90.57).
fato_linha_reta("Novo Horizonte", "Barrinha", 114.37).
fato_linha_reta("Novo Horizonte", "Pradópolis", 119.85).
fato_linha_reta("Novo Horizonte", "Araraquara", 113.9).
fato_linha_reta("Novo Horizonte", "Dumont", 131.85).
fato_linha_reta("Novo Horizonte", "Ribeirão Preto", 150.07).

% 6. origem: Itajobi
fato_linha_reta("Itajobi", "Olímpia", 66.11).
fato_linha_reta("Itajobi", "Catanduva", 21.66).
fato_linha_reta("Itajobi", "Severínia", 62.1).
fato_linha_reta("Itajobi", "Borborema", 34.08).
fato_linha_reta("Itajobi", "Palmares Paulista", 36.81).
fato_linha_reta("Itajobi", "Itápolis", 40.32).
fato_linha_reta("Itajobi", "Ibitinga", 54.19).
fato_linha_reta("Itajobi", "Vista Alegre do Alto", 47.17).
fato_linha_reta("Itajobi", "Bebedouro", 72.39).
fato_linha_reta("Itajobi", "Monte Alto", 58.31).
fato_linha_reta("Itajobi", "Taquaritinga", 57.67).
fato_linha_reta("Itajobi", "Jaboticabal", 76.71).
fato_linha_reta("Itajobi", "Matão", 78.76).
fato_linha_reta("Itajobi", "Barrinha", 94.04).
fato_linha_reta("Itajobi", "Pradópolis", 102.18).
fato_linha_reta("Itajobi", "Araraquara", 104.66).
fato_linha_reta("Itajobi", "Dumont", 112.54).
fato_linha_reta("Itajobi", "Ribeirão Preto", 130.24).

% 7. origem: Olímpia
fato_linha_reta("Olímpia", "Catanduva", 44.98).
fato_linha_reta("Olímpia", "Severínia", 13.6).
fato_linha_reta("Olímpia", "Borborema", 99.8).
fato_linha_reta("Olímpia", "Palmares Paulista", 40.24).
fato_linha_reta("Olímpia", "Itápolis", 96.09).
fato_linha_reta("Olímpia", "Ibitinga", 113.54).
fato_linha_reta("Olímpia", "Vista Alegre do Alto", 56.54).
fato_linha_reta("Olímpia", "Bebedouro", 48.42).
fato_linha_reta("Olímpia", "Monte Alto", 72.75).
fato_linha_reta("Olímpia", "Taquaritinga", 84.81).
fato_linha_reta("Olímpia", "Jaboticabal", 84.14).
fato_linha_reta("Olímpia", "Matão", 111.72).
fato_linha_reta("Olímpia", "Barrinha", 92.85).
fato_linha_reta("Olímpia", "Pradópolis", 111.17).
fato_linha_reta("Olímpia", "Araraquara", 138.31).
fato_linha_reta("Olímpia", "Dumont", 112.06).
fato_linha_reta("Olímpia", "Ribeirão Preto", 123.92).

% 8. origem: Catanduva
fato_linha_reta("Catanduva", "Severínia", 40.45).
fato_linha_reta("Catanduva", "Borborema", 54.84).
fato_linha_reta("Catanduva", "Palmares Paulista", 18.63).
fato_linha_reta("Catanduva", "Itápolis", 53.74).
fato_linha_reta("Catanduva", "Ibitinga", 70.29).
fato_linha_reta("Catanduva", "Vista Alegre do Alto", 35.92).
fato_linha_reta("Catanduva", "Bebedouro", 54.78).
fato_linha_reta("Catanduva", "Monte Alto", 51.38).
fato_linha_reta("Catanduva", "Taquaritinga", 56.43).
fato_linha_reta("Catanduva", "Jaboticabal", 69.01).
fato_linha_reta("Catanduva", "Matão", 81.75).
fato_linha_reta("Catanduva", "Barrinha", 84.57).
fato_linha_reta("Catanduva", "Pradópolis", 96.63).
fato_linha_reta("Catanduva", "Araraquara", 108.92).
fato_linha_reta("Catanduva", "Dumont", 104.19).
fato_linha_reta("Catanduva", "Ribeirão Preto", 120.64).

% 9. origem: Severínia
fato_linha_reta("Severínia", "Borborema", 94.51).
fato_linha_reta("Severínia", "Palmares Paulista", 30.63).
fato_linha_reta("Severínia", "Itápolis", 87.5).
fato_linha_reta("Severínia", "Ibitinga", 105.26).
fato_linha_reta("Severínia", "Vista Alegre do Alto", 44.31).
fato_linha_reta("Severínia", "Bebedouro", 35.08).
fato_linha_reta("Severínia", "Monte Alto", 59.94).
fato_linha_reta("Severínia", "Taquaritinga", 72.64).
fato_linha_reta("Severínia", "Jaboticabal", 70.66).
fato_linha_reta("Severínia", "Matão", 99.36).
fato_linha_reta("Severínia", "Barrinha", 79.27).
fato_linha_reta("Severínia", "Pradópolis", 97.58).
fato_linha_reta("Severínia", "Araraquara", 125.65).
fato_linha_reta("Severínia", "Dumont", 98.54).
fato_linha_reta("Severínia", "Ribeirão Preto", 110.72).

% 10. origem: Borborema
fato_linha_reta("Borborema", "Palmares Paulista", 65.92).
fato_linha_reta("Borborema", "Itápolis", 27.22).
fato_linha_reta("Borborema", "Ibitinga", 28.95).
fato_linha_reta("Borborema", "Vista Alegre do Alto", 67.86).
fato_linha_reta("Borborema", "Bebedouro", 97.38).
fato_linha_reta("Borborema", "Monte Alto", 71.52).
fato_linha_reta("Borborema", "Taquaritinga", 63.33).
fato_linha_reta("Borborema", "Jaboticabal", 87.91).
fato_linha_reta("Borborema", "Matão", 73.6).
fato_linha_reta("Borborema", "Barrinha", 105.93).
fato_linha_reta("Borborema", "Pradópolis", 107.56).
fato_linha_reta("Borborema", "Araraquara", 94.39).
fato_linha_reta("Borborema", "Dumont", 121.38).
fato_linha_reta("Borborema", "Ribeirão Preto", 140.0).

% 11. origem: Palmares Paulista
fato_linha_reta("Palmares Paulista", "Itápolis", 56.88).
fato_linha_reta("Palmares Paulista", "Ibitinga", 74.66).
fato_linha_reta("Palmares Paulista", "Vista Alegre do Alto", 20.5).
fato_linha_reta("Palmares Paulista", "Bebedouro", 36.32).
fato_linha_reta("Palmares Paulista", "Monte Alto", 37.53).
fato_linha_reta("Palmares Paulista", "Taquaritinga", 46.59).
fato_linha_reta("Palmares Paulista", "Jaboticabal", 53.56).
fato_linha_reta("Palmares Paulista", "Matão", 73.45).
fato_linha_reta("Palmares Paulista", "Barrinha", 67.73).
fato_linha_reta("Palmares Paulista", "Pradópolis", 81.69).
fato_linha_reta("Palmares Paulista", "Araraquara", 100.59).
fato_linha_reta("Palmares Paulista", "Dumont", 87.61).
fato_linha_reta("Palmares Paulista", "Ribeirão Preto", 103.36).

% 12. origem: Itápolis
fato_linha_reta("Itápolis", "Ibitinga", 17.86).
fato_linha_reta("Itápolis", "Vista Alegre do Alto", 50.74).
fato_linha_reta("Itápolis", "Bebedouro", 80.85).
fato_linha_reta("Itápolis", "Monte Alto", 49.04).
fato_linha_reta("Itápolis", "Taquaritinga", 38.08).
fato_linha_reta("Itápolis", "Jaboticabal", 63.38).
fato_linha_reta("Itápolis", "Matão", 46.5).
fato_linha_reta("Itápolis", "Barrinha", 81.05).
fato_linha_reta("Itápolis", "Pradópolis", 80.84).
fato_linha_reta("Itápolis", "Araraquara", 68.72).
fato_linha_reta("Itápolis", "Dumont", 95.25).
fato_linha_reta("Itápolis", "Ribeirão Preto", 113.9).

% 13. origem: Ibitinga
fato_linha_reta("Ibitinga", "Vista Alegre do Alto", 68.17).
fato_linha_reta("Ibitinga", "Bebedouro", 98.08).
fato_linha_reta("Ibitinga", "Monte Alto", 64.58).
fato_linha_reta("Ibitinga", "Taquaritinga", 51.73).
fato_linha_reta("Ibitinga", "Jaboticabal", 76.83).
fato_linha_reta("Ibitinga", "Matão", 51.63).
fato_linha_reta("Ibitinga", "Barrinha", 93.7).
fato_linha_reta("Ibitinga", "Pradópolis", 90.12).
fato_linha_reta("Ibitinga", "Araraquara", 68.02).
fato_linha_reta("Ibitinga", "Dumont", 105.73).
fato_linha_reta("Ibitinga", "Ribeirão Preto", 124.19).

% 14. origem: Vista Alegre do Alto
fato_linha_reta("Vista Alegre do Alto", "Bebedouro", 30.22).
fato_linha_reta("Vista Alegre do Alto", "Monte Alto", 17.14).
fato_linha_reta("Vista Alegre do Alto", "Taquaritinga", 28.34).
fato_linha_reta("Vista Alegre do Alto", "Jaboticabal", 33.35).
fato_linha_reta("Vista Alegre do Alto", "Matão", 55.18).
fato_linha_reta("Vista Alegre do Alto", "Barrinha", 48.69).
fato_linha_reta("Vista Alegre do Alto", "Pradópolis", 61.35).
fato_linha_reta("Vista Alegre do Alto", "Araraquara", 81.84).
fato_linha_reta("Vista Alegre do Alto", "Dumont", 68.27).
fato_linha_reta("Vista Alegre do Alto", "Ribeirão Preto", 84.87).

% 15. origem: Bebedouro
fato_linha_reta("Bebedouro", "Monte Alto", 37.11).
fato_linha_reta("Bebedouro", "Taquaritinga", 52.2).
fato_linha_reta("Bebedouro", "Jaboticabal", 40.25).
fato_linha_reta("Bebedouro", "Matão", 75.7).
fato_linha_reta("Bebedouro", "Barrinha", 45.06).
fato_linha_reta("Bebedouro", "Pradópolis", 64.6).
fato_linha_reta("Bebedouro", "Araraquara", 99.37).
fato_linha_reta("Bebedouro", "Dumont", 63.78).
fato_linha_reta("Bebedouro", "Ribeirão Preto", 75.66).

% 16. origem: Monte Alto
fato_linha_reta("Monte Alto", "Taquaritinga", 15.12).
fato_linha_reta("Monte Alto", "Jaboticabal", 18.41).
fato_linha_reta("Monte Alto", "Matão", 39.91).
fato_linha_reta("Monte Alto", "Barrinha", 35.93).
fato_linha_reta("Monte Alto", "Pradópolis", 45.27).
fato_linha_reta("Monte Alto", "Araraquara", 65.72).
fato_linha_reta("Monte Alto", "Dumont", 54.26).
fato_linha_reta("Monte Alto", "Ribeirão Preto", 71.97).

% 17. origem: Taquaritinga
fato_linha_reta("Taquaritinga", "Jaboticabal", 25.35).
fato_linha_reta("Taquaritinga", "Matão", 26.97).
fato_linha_reta("Taquaritinga", "Barrinha", 42.99).
fato_linha_reta("Taquaritinga", "Pradópolis", 45.4).
fato_linha_reta("Taquaritinga", "Araraquara", 54.01).
fato_linha_reta("Taquaritinga", "Dumont", 58.16).
fato_linha_reta("Taquaritinga", "Ribeirão Preto", 76.73).

% 18. origem: Jaboticabal
fato_linha_reta("Jaboticabal", "Matão", 38.7).
fato_linha_reta("Jaboticabal", "Barrinha", 18.07).
fato_linha_reta("Jaboticabal", "Pradópolis", 28.17).
fato_linha_reta("Jaboticabal", "Araraquara", 59.65).
fato_linha_reta("Jaboticabal", "Dumont", 35.86).
fato_linha_reta("Jaboticabal", "Ribeirão Preto", 53.66).

% 19. origem: Matão
fato_linha_reta("Matão", "Barrinha", 50.14).
fato_linha_reta("Matão", "Pradópolis", 40.22).
fato_linha_reta("Matão", "Araraquara", 27.28).
fato_linha_reta("Matão", "Dumont", 56.8).
fato_linha_reta("Matão", "Ribeirão Preto", 74.52).

% 20. origem: Barrinha
fato_linha_reta("Barrinha", "Pradópolis", 20.82).
fato_linha_reta("Barrinha", "Araraquara", 64.87).
fato_linha_reta("Barrinha", "Dumont", 19.95).
fato_linha_reta("Barrinha", "Ribeirão Preto", 36.3).

% 21. origem: Pradópolis
fato_linha_reta("Pradópolis", "Araraquara", 47.32).
fato_linha_reta("Pradópolis", "Dumont", 16.79).
fato_linha_reta("Pradópolis", "Ribeirão Preto", 34.35).

% 22. origem: Araraquara
fato_linha_reta("Araraquara", "Dumont", 63.02).
fato_linha_reta("Araraquara", "Ribeirão Preto", 77.04).

% 23. origem: Dumont
fato_linha_reta("Dumont", "Ribeirão Preto", 18.65).

% 24. origem: Ribeirão Preto

% a regra oficial que o A* vai chamar
% ida
linha_reta(A, B, Dist) :- fato_linha_reta(A, B, Dist).

% volta
linha_reta(A, B, Dist) :- fato_linha_reta(B, A, Dist).

linha_reta(Cidade, Cidade, 0). % garante que a distancia de uma mesma cidade para ela é 0
% assim, não é necessário definir essas regras.
