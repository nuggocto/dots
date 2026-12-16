# Middleware, deployment, and observability

## Request path

- Check middleware order: the last middleware added wraps earlier middleware.
  Store request state inside each call. Prefer pure ASGI middleware where
  context propagation, body accounting, or streaming matters.
- Trust forwarded headers only from configured proxies. Check host validation,
  TLS termination, and the path prefix seen by the ASGI server. Configure
  `root_path` consistently with the proxy and pinned server. Verify redirects,
  OpenAPI URLs, and generated links through the deployed prefix.
- Set request timeouts, keep-alive, concurrency, and WebSocket limits using
  options supported by the selected server. Keep edge and app body limits
  consistent with the [request limits guide](streaming.md).

## Workers and shutdown

Use the project's server command. For new services with the FastAPI CLI,
`fastapi dev` is for development and `fastapi run` is the production entry
point. Do not use development reload as a production supervisor.

Each worker has its own lifespan, memory, pools, and thread capacity. Size
workers from measured memory and concurrency needs. Prefer platform-managed
replication when the orchestrator already handles scaling. Keep one-time
migrations outside worker startup.

Use exec-form container commands so termination signals reach the server.
Run as a non-root user from a locked artifact. Distinguish readiness from
liveness. Stop accepting traffic before shutdown and allow enough time for
active requests, streams, in-process tasks, and lifespan teardown. Test the
actual entrypoint and termination sequence when those paths change.

## Observability

Check what the installed stack already instruments. For FastAPI's native
OpenTelemetry integration, automatic exporter configuration became opt-in
in 0.143.0. Use `FASTAPI_OTEL_AUTO_CONFIGURE=true` or
`FastAPI(telemetry={"auto_configure": True})` with the required exporters
only when FastAPI should own that setup. Avoid duplicate providers and exports.

Capture unexpected exceptions once. Redact sensitive details from logs and
spans, propagate trace context to downstream calls, and bound exporter work.
For telemetry changes, check that a representative request produces the
expected signals once and that shutdown flushes pending data.

See [FastAPI OpenTelemetry](https://fastapi.tiangolo.com/advanced/opentelemetry/).
