import cv2
import numpy as np

# 1. A máquina carrega o vídeo e captura o frame exato (ex: frame do segundo 0:08)
# Para o computador, a imagem é apenas uma matriz de números.
largura = 16  # Resolução simplificada para o exemplo
altura = 16

# 2. Como a máquina "vê" as cores (Canais R, G, B de 0 a 255)
# Aqui simulamos a matriz numérica do frame do Bowser soltando fogo:
# Tons de amarelo/laranja (fogo), verde/casco (Bowser) e preto (fundo).
frame_na_memoria = np.array([
    [[10,10,10], [10,10,10], [10,10,10], [10,10,10]], # Fundo escuro (RGB)
    [[80,90,20], [85,95,25], [10,10,10], [10,10,10]], # Parte do corpo do Bowser
    [[255,165,0], [255,69,0], [255,255,0], [10,10,10]], # Fogo/Gás (Laranja, Vermelho, Amarelo)
    [[10,10,10], [10,10,10], [10,10,10], [10,10,10]]
], dtype=np.uint8)

# 3. O que a máquina realmente processa:
print("--- MATRIZ QUE A MÁQUINA VÊ (Canais de Cores Red, Green, Blue) ---")
print(frame_na_memoria)

# 4. Se a máquina fosse converter isso para binário puro na memória (0s e 1s):
print("\n--- FLUXO DE BITS (BINÁRIO) QUE PASSA PELO PROCESSADOR ---")
fluxo_binario = ''.join(format(byte, '08b') for byte in frame_na_memoria.flatten())
# Mostra apenas os primeiros 300 bits para ilustração
print(fluxo_binario[:300] + "...")