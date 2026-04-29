# Carat

<p align="center">
  <img src="https://github.com/carloskvasir/carat/blob/main/carat.png?raw=true" alt="Carat Logo" width="400">
</p>

> "We measure the purity of your Ruby before the infrastructure shatters."

Carat é um **crash dummy** visual e de telemetria leve, projetado para validar handoffs de deploy e resiliência de infraestrutura em ambientes altamente restritos (1GB RAM, 1Mbps bandwidth).

## Filosofia

- ✨ **Minimalista**: Sinatra + Puma (sem Rails, sem magic)
- 📊 **Observável**: Telemetria integrada (latência, memory delta via `ObjectSpace`)
- 🎨 **Visível**: Cor de página dirigida por variável de ambiente (`APP_COLOR`)
- 🔄 **Git-ready**: Branch switching com restart automático
- 🐳 **Container-native**: Docker/Podman/DevContainer com limite de 512MB

## Filosofia

- ✨ **Minimalista**: Sinatra + Puma (sem Rails, sem magic)
- 📊 **Observável**: Telemetria integrada (latência, memory delta via `ObjectSpace`)
- 🎨 **Visível**: Cor de página dirigida por variável de ambiente (`APP_COLOR`)
- 🔄 **Git-ready**: Branch switching com restart automático
- 🐳 **Container-native**: Docker/Podman/DevContainer com limite de 512MB

## Quick Start

### Com Podman/Docker (recomendado)

```bash
git clone https://github.com/seu-user/carat.git
cd carat
./bin/dev
# Acesse: http://localhost:3000
```

### Localmente (fallback)

```bash
misé install ruby 3.3.11  # ou use rbenv/asdf
bundle install
bundle exec puma -b tcp://0.0.0.0:3000 config.ru
# Acesse: http://localhost:3000
```

## Pré-requisitos

| Opção            | Requerido                                                |
| ---------------- | -------------------------------------------------------- |
| **Container**    | `podman` ou `docker` + `podman-compose`/`docker-compose` |
| **Local**        | Ruby 3.3+ + Bundler                                      |
| **DevContainer** | VS Code + Dev Containers extension                       |

Variáveis de ambiente: `.env` (padrão: `APP_COLOR=blue`)

## Telemetria & Observabilidade

Executar o juiz para medir latência e memory delta:

```bash
ruby carat/judge.rb
# Saída: carat/results.json com histórico
```

**Exemplo de resultado:**
```json
{
  "timestamp": "2026-04-29T06:06:47Z",
  "status_code": 200,
  "latency_ms": 2.35,
  "memory_delta_bytes": 1119745,
  "previous": { ... }
}
```

⚠️ **Alert**: Se memory delta > 10%, aciona warning antes de commit.

## Branch Switching & Visual Validation

Testar mudanças de cor (ou config) entre branches:

```bash
# Criar feature branch
git checkout -b green-branch
echo 'APP_COLOR=#228b22' > .env

# Reiniciar app com nova cor
podman compose down && ./bin/dev
# OU use o helper:
./scripts/switch.sh green-branch '#228b22'

# Validar visualmente em http://localhost:3000
# ➜ Telemetria automática captura deltas
```

## Construir Imagem com Buildah

```bash
# Auto-detecta buildah ou fallback para podman
./bin/buildah [tag]
# exemplo: ./bin/buildah carat:production
```

## Troubleshooting

### Bundle Install Crash (Ruby 3.3)

Algumas builds Ruby têm bugs com paralelismo. Solução automática em `bin/dev`:

```bash
# Ou force manualmente:
export BUNDLE_JOBS=1
bundle install
```

### Container em Uso

```bash
podman compose down  # Remove containers antigos
./bin/dev           # Reinicia
```

### Porta 3000 Ocupada

```bash
lsof -tiTCP:3000 -sTCP:LISTEN | xargs kill -9
./bin/dev
```

## Estrutura de Arquivos

```
carat/
├── app.rb                  # Sinatra app (renderiza COLOR via APP_COLOR)
├── config.ru               # Rackup config para Puma
├── carat/
│   └── judge.rb           # Telemetria runner (ObjectSpace + Net::HTTP)
├── scripts/
│   └── switch.sh          # Git branch + color + restart helper
├── bin/
│   ├── dev                # Podman/Docker/Local launch script
│   └── buildah            # Image builder (Buildah/Podman)
├── .devcontainer/         # VS Code DevContainer config (512MB limit)
├── docker-compose.yml     # Podman/Docker compose (Puma on :3000)
├── Dockerfile             # Alpine Ruby 3.3 (slim)
├── Gemfile                # Minimal: sinatra, puma, webrick
├── .tool-versions         # mise/asdf: ruby 3.3.11
├── .env                   # APP_COLOR=blue (default)
├── .gitignore             # Ignores tmp/, bundle/, editor files
└── README.md              # This file
```

## Performance Baseline

**Containerized (Podman):**
- Latência: ~2–7 ms
- Memory delta: ~1.1 MB (per request)
- Container limit: 512 MB (respects SRE constraints)

**Local (Ruby 3.3.11):**
- Latência: ~7–8 ms
- Memory delta: ~42 KB (per request)

## Roadmap

- [ ] Load test mode (concurrent requests)
- [ ] Multi-color palette presets
- [ ] Prometheus metrics exporter
- [ ] Kamal 2 deployment example
- [ ] K8s probe endpoints (readiness/liveness)

## Contribuindo

Pull requests são bem-vindas! Siga SRE principles:
1. Mantenha memory footprint baixo
2. Adicione telemetria observável
3. Teste em ambientes restritos (512MB)

## License

MIT


> "We measure the purity of your Ruby before the infrastructure shatters."

Carat é um **crash dummy** visual e de telemetria leve, projetado para validar handoffs de deploy e resiliência de infraestrutura em ambientes altamente restritos (1GB RAM, 1Mbps bandwidth).

## Filosofia

- ✨ **Minimalista**: Sinatra + Puma (sem Rails, sem magic)
- 📊 **Observável**: Telemetria integrada (latência, memory delta via `ObjectSpace`)
- 🎨 **Visível**: Cor de página dirigida por variável de ambiente (`APP_COLOR`)
- 🔄 **Git-ready**: Branch switching com restart automático
- 🐳 **Container-native**: Docker/Podman/DevContainer com limite de 512MB

## Quick Start

### Com Podman/Docker (recomendado)

```bash
git clone https://github.com/seu-user/carat.git
cd carat
./bin/dev
# Acesse: http://localhost:3000
```

### Localmente (fallback)

```bash
misé install ruby 3.3.11  # ou use rbenv/asdf
bundle install
bundle exec puma -b tcp://0.0.0.0:3000 config.ru
# Acesse: http://localhost:3000
```

## Pré-requisitos

| Opção            | Requerido                                                |
| ---------------- | -------------------------------------------------------- |
| **Container**    | `podman` ou `docker` + `podman-compose`/`docker-compose` |
| **Local**        | Ruby 3.3+ + Bundler                                      |
| **DevContainer** | VS Code + Dev Containers extension                       |

Variáveis de ambiente: `.env` (padrão: `APP_COLOR=blue`)

## Telemetria & Observabilidade

Executar o juiz para medir latência e memory delta:

```bash
ruby carat/judge.rb
# Saída: carat/results.json com histórico
```

**Exemplo de resultado:**
```json
{
  "timestamp": "2026-04-29T06:06:47Z",
  "status_code": 200,
  "latency_ms": 2.35,
  "memory_delta_bytes": 1119745,
  "previous": { ... }
}
```

⚠️ **Alert**: Se memory delta > 10%, aciona warning antes de commit.

## Branch Switching & Visual Validation

Testar mudanças de cor (ou config) entre branches:

```bash
# Criar feature branch
git checkout -b green-branch
echo 'APP_COLOR=#228b22' > .env

# Reiniciar app com nova cor
podman compose down && ./bin/dev
# OU use o helper:
./scripts/switch.sh green-branch '#228b22'

# Validar visualmente em http://localhost:3000
# ➜ Telemetria automática captura deltas
```

## Construir Imagem com Buildah

```bash
# Auto-detecta buildah ou fallback para podman
./bin/buildah [tag]
# exemplo: ./bin/buildah carat:production
```

## Troubleshooting

### Bundle Install Crash (Ruby 3.3)

Algumas builds Ruby têm bugs com paralelismo. Solução automática em `bin/dev`:

```bash
# Ou force manualmente:
export BUNDLE_JOBS=1
bundle install
```

### Container em Uso

```bash
podman compose down  # Remove containers antigos
./bin/dev           # Reinicia
```

### Porta 3000 Ocupada

```bash
lsof -tiTCP:3000 -sTCP:LISTEN | xargs kill -9
./bin/dev
```

## Estrutura de Arquivos

```
carat/
├── app.rb                  # Sinatra app (renderiza COLOR via APP_COLOR)
├── config.ru               # Rackup config para Puma
├── carat/
│   └── judge.rb           # Telemetria runner (ObjectSpace + Net::HTTP)
├── scripts/
│   └── switch.sh          # Git branch + color + restart helper
├── bin/
│   ├── dev                # Podman/Docker/Local launch script
│   └── buildah            # Image builder (Buildah/Podman)
├── .devcontainer/         # VS Code DevContainer config (512MB limit)
├── docker-compose.yml     # Podman/Docker compose (Puma on :3000)
├── Dockerfile             # Alpine Ruby 3.3 (slim)
├── Gemfile                # Minimal: sinatra, puma, webrick
├── .tool-versions         # mise/asdf: ruby 3.3.11
├── .env                   # APP_COLOR=blue (default)
├── .gitignore             # Ignores tmp/, bundle/, editor files
└── README.md              # This file
```

## Performance Baseline

**Containerized (Podman):**
- Latência: ~2–7 ms
- Memory delta: ~1.1 MB (per request)
- Container limit: 512 MB (respects SRE constraints)

**Local (Ruby 3.3.11):**
- Latência: ~7–8 ms
- Memory delta: ~42 KB (per request)

## Roadmap

- [ ] Load test mode (concurrent requests)
- [ ] Multi-color palette presets
- [ ] Prometheus metrics exporter
- [ ] Kamal 2 deployment example
- [ ] K8s probe endpoints (readiness/liveness)

## Contribuindo

Pull requests são bem-vindas! Siga SRE principles:
1. Mantenha memory footprint baixo
2. Adicione telemetria observável
3. Teste em ambientes restritos (512MB)

## License

MPL-2.0 LICENSE
