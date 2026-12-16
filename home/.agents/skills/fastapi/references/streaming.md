# Request limits, uploads, and streaming

## Body and form limits

Check the installed FastAPI and Starlette versions before choosing settings.
Keep upstream limits and timeouts in place, especially on older stacks.

- **FastAPI 0.164.0+**: `max_body_size` limits bytes read from the entire
  HTTP body, including uploaded files and multipart overhead. Set a default
  on the app and override it on a router or route as needed. `None` inherits
  the enclosing limit, or leaves the body unlimited if none exists. `0`
  permits only an empty body. Reads exceeding the limit return 413 if the
  response has not started. Middleware that reads before routing uses the
  app limit, even if a route permits larger uploads.
- **FastAPI 0.165.0+**: `form_limits` configures automatic form parsing.
  `max_fields` and `max_files` bound counts; `max_part_size` bounds each
  text field, not file contents. Settings inherit individually. Exceeding
  a parser limit returns 400. For manual parsing, pass limits on the first
  `request.form()` call because the parsed form is cached.
- Limit per-file bytes and decompressed data separately when required.
  Test the relevant boundary and one over it. Include a request without
  `Content-Length` if the service accepts chunked bodies.

See [Request Body Limits](https://fastapi.tiangolo.com/advanced/request-body-limits/).

## Uploads and form data

Use `UploadFile` for substantial uploads. A `bytes` parameter reads the file
into memory. Generate storage names, distrust filenames and declared media
types, and close temporary files on failure or cancellation. Consider direct
object-storage uploads for large objects.

Check empty text, omitted checkboxes, unselected files, and named zero-byte
files against the pinned stack. An unchecked browser checkbox is usually
omitted. Declare a false default when that matches the contract. Do not
assume JSON nulls and missing form fields behave alike.

## Streams and WebSockets

- Choose one request-body consumption strategy. After consuming
  `Request.stream()`, do not rely on later buffered reads or form parsing.
- Validate prerequisites before sending headers. A failure after streaming
  begins cannot be replaced with a different HTTP error response.
- A raw `StreamingResponse` bypasses response-model validation. FastAPI
  added native JSON Lines streaming in 0.134.0 and SSE in 0.135.0. For typed
  generators, check the serialized items against the public schema. Validate
  raw chunks and transport-specific wrappers explicitly.
- Keep stream-owned resources alive until iteration ends. Bound buffers
  and upstream waits, propagate cancellation, and release resources in
  `finally`. Do not hold a database transaction open for a slow client.
- Authenticate WebSocket connections, check allowed browser origins, and
  authorize each subscription or action. Validate messages and bound size,
  rate, outbound queues, and idle time. Clean up on disconnect. Use external
  coordination for cross-worker subscriptions.
- Test cancellation with a client that actually delivers incremental chunks.
  If the test transport buffers the whole response, use a live test server
  and confirm cleanup after an early disconnect.
