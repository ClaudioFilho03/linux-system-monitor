# Linux System Monitor

Script desenvolvido em Bash para monitorar recursos de um sistema Linux.


## Funcionalidades

- Monitoramento de memória RAM.
- Monitoramento de armazenamento em disco.
- Monitoramento de utilização da CPU.
- Monitoramento de disponibilidade do sistema.
- Listagem dos processos em execução.
- Registro de informações em arquivos de log.
- Sistema de alertas para situações críticas.
- Execução automática utilizando Cron.

## Tecnologias utilizadas

- Ubuntu Linux 25.04
- Bash (Shell Script)
- GNU/Linux utilities:
  - free
  - df
  - uptime
  - top
  - awk
- Cron

## Como executar

Para executar o monitor, utilize:

```bash
./system-monitor.sh
```

## Arquivos de log

O projeto utiliza dois arquivos para armazenar informações:

- `system-monitor.log`: armazena informações sobre o monitoramento do sistema, incluindo RAM, disco, CPU, disponibilidade e processos.
- `alerts.log`: armazena alertas quando algum recurso atinge os níveis de atenção ou crítico.

Os arquivos ficam armazenados no diretório `logs/`.

## Níveis de alerta

O monitor utiliza os seguintes limites para identificar possíveis problemas:

| Recurso | Atenção | Crítico |
|---|---:|---:|
| RAM | 80% | 90% |
| DISCO | 80% | 90% |
| CPU | 80% | 90% |

