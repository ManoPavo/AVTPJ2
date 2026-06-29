# Street Fighter Microgame (Godot 4)

Este é um microjogo de luta desenvolvido para demonstrar o uso de **Física 3D**, **Animação 3D** e **SubViewport** na Godot Engine 4.

## Requisitos Implementados:
1.  **Física 3D (1,0 pts):** Os lutadores utilizam `CharacterBody3D` com detecção de colisão e gravidade. O chão é um `StaticBody3D`.
2.  **Animação 3D (1,0 pts):** Sistema de animação procedural e por frames (`AnimationPlayer`) controlando estados de *Idle*, *Caminhada*, *Pulo* e *Ataque*.
3.  **SubViewport (1,0 pts):** O mundo 3D é renderizado dentro de um `SubViewport`, permitindo uma interface de usuário (HUD) 2D independente e escalável.

## Controles:
- **Setas / WASD:** Movimentação (P1 usa as setas padrão do sistema).
- **Espaço:** Pulo.
- **Ctrl / Select:** Soco.

## Estrutura do Projeto:
- `scenes/main.tscn`: Cena principal contendo o Viewport e a UI.
- `prefabs/fighter.tscn`: Modelo base do lutador.
- `scripts/`: Lógica de combate e movimentação.

## Como Executar:
1. Abra a Godot Engine 4.3+.
2. Importe o arquivo `project.godot`.
3. Pressione F5 para rodar.
