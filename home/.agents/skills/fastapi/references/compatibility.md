# FastAPI compatibility

Resolve the supported Python range and FastAPI, Starlette, Pydantic, HTTP
client and ASGI server versions from project metadata, the lockfile, CI and
the interpreter that runs the service. Check the oldest supported combination
as well as the current one. Keep unrelated pins stable.

For new services, check [package metadata](https://pypi.org/project/fastapi/)
and resolve the stack together. For upgrades, verify relevant boundaries below
against the [release notes](https://fastapi.tiangolo.com/release-notes/) and
test the affected behavior in the assembled app.

| Area | Release checkpoint | What to check |
| --- | --- | --- |
| Python support | 0.162.6 | The minimum moved from Python 3.10 to 3.11. Verify the selected release and transitive requirements. |
| Nested routing | 0.137.2 | Check for `iter_route_contexts()` before using it. Verify the actual exposed routes. |
| Request cleanup | 0.118.0 | Post-response cleanup for `yield` dependencies was restored. Test the last streamed item and disconnect. |
| Function scope | 0.121.0 | `Depends(provider, scope="function")` releases before response delivery. Check for late reads. |
| Lifespan scope | 0.166.0 | Check support for `Depends(provider, scope="lifespan")`. Earlier stacks can use a lifespan handler. |
| Dependency aliases | 0.167.0 | Check annotated aliases in `dependencies=[...]`. Use `Depends(provider)` entries on earlier versions. |
| Context managers | 0.168.0 | Check support for decorated providers passed directly to `Depends`. Otherwise wrap them in a generator dependency. |
| Parameter defaults | 0.148.0 | Omitted defaults normally skip validation. Check `validate_default=True` where required. |
| JSON media type | 0.132.0 | Check strict `Content-Type` defaults and test missing or incorrect headers. |

For streaming and request limits, see [streaming](streaming.md). For startup
and middleware behavior, see [deployment](deployment.md).
