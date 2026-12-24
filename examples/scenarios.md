# ARA 4074 · Guide — Scenarios / Cenários / Escenarios

## English — A retro arcade birthday

Guests arriving at Maya's retro arcade party open the Guide first: directions and arrival time, the neon dress code, and what to bring. The itinerary shows the theme reveal, costume contest and playlist finale, while the FAQ answers parking and plus-one questions. Nobody needs to interrupt the host.

**Result:** every guest finds their way with confidence.

## Português — Um aniversário de cinema clássico

Na festa de cinema clássico do Rafael, os convidados consultam o Guia para saber como chegar, o dress code de época e o que levar. O roteiro mostra a revelação do tema, o concurso de fantasias e o encerramento, e as perguntas frequentes resolvem dúvidas sobre estacionamento e acompanhantes.

**Resultado:** todos chegam preparados e aproveitam cada cena.

## Español — Una fiesta tropical de verano

En la fiesta tropical de Lucía, los invitados revisan la Guía para confirmar cómo llegar, el código de vestimenta y qué llevar. El itinerario marca la revelación del tema, el concurso de disfraces y el final, y las preguntas frecuentes aclaran estacionamiento y acompañantes.

**Resultado:** nadie se pierde y todos disfrutan la celebración.

## Crystal core walkthrough

The same guide logic is modeled in Crystal. From the repository root:

```sh
crystal run src/demo.cr
crystal spec
node tests/run.mjs
```

- `src/ara4074.cr` holds the primary Crystal core.
- `src/demo.cr` runs a small command-line demonstration.
- `spec/ara4074_spec.cr` verifies the core behavior.
- `tests/run.mjs` smoke-tests the standalone web interface with no dependencies.
