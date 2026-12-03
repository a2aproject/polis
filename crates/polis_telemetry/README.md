# polis_telemetry

OpenTelemetry setup and tracing sinks for runtimes and command-line tools.

Three entry points: `init` for a binary that owns its subscriber, `layers` for
one that composes its own, and `shutdown` to flush the exporter before exit.

## Configuration

| Variable | Effect |
| --- | --- |
| `OTEL_EXPORTER_OTLP_ENDPOINT` | Send spans to an OTLP collector |
| `OTEL_SERVICE_NAME` | Override the service name passed in by the caller |
| `SHADI_OTEL_CONSOLE` | Also write spans to the console |
| `SHADI_OTEL_FILE` | Also write spans to a file |

The `SHADI_` prefix predates the split and is kept for now.

With none of them set, tracing is inert.
