---
name: networking
description: >
  Implement socket I/O and protocol framing, or diagnose DNS, connection,
  TLS, proxy, timeout and transport failures in an application. Use for
  network behavior between known peers. Skip ordinary endpoint business
  logic and API schema design.
---

# Networking

Trace one exchange between the intended client and server. Establish the
protocol, logical hostname, actual peer, port, address family, intermediaries
and deadline. Compare a working and failing exchange from the same client
environment when possible.

## Locate the failing stage

| Stage | Useful observation |
| --- | --- |
| Before connection | Time waiting for a worker, pool slot or reusable connection. |
| Name resolution | Resolver result, cache age, selected address and family as seen by the client. |
| Transport | Destination, listener binding, route, refusal, reset or elapsed connect time. |
| TLS | Requested server name, certificate identity, trust chain, clock and negotiated protocol. Preserve verification. |
| Application | Request write, first response byte, status, framing, body completion and which peer generated the response. |
| Reuse | Compare a fresh connection with an idle pooled connection. Check both peers' idle timeouts. |

Use existing logs and local fixtures first. Limit checks to the configured
peers and operation in scope. Prefer timings and error codes over capturing
payloads. Keep credentials, cookies and private message contents out of traces.

## Implement the transport contract

- TCP is a byte stream. Define framing, byte order, maximum message size and
  incomplete-frame handling. Retain surplus bytes for the next frame. Advance
  by bytes actually written and resume after readiness on would-block.
- For datagrams, account for truncation, loss, reordering and duplication.
  Define any delivery or ordering guarantees the application needs.
- Bound buffering per connection and across peers. Decide how slow consumers
  affect producers. Give each socket an owner for cancellation and close.
- Use an overall deadline including queueing and retries. Give individual
  phases time limits within that budget. Distinguish total duration from idle
  time for long-lived streams.
- A timeout after a write leaves the remote outcome uncertain. Retry only
  when the operation is safe to repeat or the receiver can deduplicate it.
  Bound attempts, spread retries with jitter and avoid nested retry loops.

## Verify the exchange

For a length-prefixed stream, feed the decoder a split header, a split body,
two frames in one read, an oversized length and EOF halfway through a frame.
Check the output and remaining bytes after each step. Use a local peer for
delay, disconnect and cancellation cases. Confirm resource release and that
the caller gets a useful error within its budget.

For diagnosis, report the last successful stage, first failing observation
and the smallest change or check that distinguishes the remaining causes.
