# Persistence and transactions

## Resource ownership

- Create the engine or pool once per worker in lifespan. Budget connections
  across replicas, workers, pool overflow, and other database clients.
- Give each request or explicit unit of work its own session. Concurrent tasks
  need separate sessions. Background jobs should open their own resources.
- Match async sessions to async drivers. Keep synchronous database operations
  off the event loop, including implicit queries during serialization.
- Let the application operation own commit and rollback. Complete any commit
  that determines HTTP success before reporting success. Post-response cleanup
  cannot change the status the caller received.
- Roll back failed operations, re-raise or translate the error, and always
  close the session. Avoid transactions spanning remote calls, slow streams,
  WebSocket conversations, or queued work.

## Models and migrations

Preserve the repository's ORM and migration tooling. Check SQLModel, SQLAlchemy,
Alembic, and driver compatibility together when upgrading. Do not force a
transitive version without checking the resolved stack.

Define explicit keys, nullability, constraints, and indexes. Keep `table=True`
models separate from public schemas when field exposure differs. Fetch the
relationships the response needs before closing the session. Choose eager
loading such as `selectinload` or `joinedload` from the actual query shape.
Use explicit response contracts to keep internal fields private.

For schema, index, transaction, or query performance work, use the matching
database guidance. Run migrations once in a dedicated step. Account for locks
and overlapping app versions, split incompatible changes into compatible
stages, and run large backfills in bounded batches. Document irreversible steps.

## Checks

Use an isolated real database when the result depends on SQL, isolation,
constraints, migrations, or connection reuse. For transaction changes, check
the persisted state after both success and failure. For ORM response changes,
check for unexpected queries and serialization after session teardown.
