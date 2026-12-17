# Odin allocator and debugging examples

## Pick a lifetime

| Example | Choice | Check |
| --- | --- | --- |
| Per-frame formatting | Temporary allocator owned by the frame | Consume or copy the text before reset. A nested helper must not reset its caller's scratch data. |
| Parser producing a tree | Caller-owned arena for the tree, separate scratch for tokens | Reset scratch before reading the tree. Copy any token bytes the tree needs, or keep the source alive. |
| Independently removed cache entries | Allocator that supports individual release | Free each owned value on replacement, eviction and shutdown. Test replacement failure. |
| Small fixed command buffer | Fixed-capacity storage | Exercise the last valid append and the overflow policy. |

## Track a failure

For a stale slice after append, record the owner, length and capacity before
the append. Force growth with a small initial capacity. Check whether a caller
keeps a view into the old storage. Reacquire the view after mutation or keep a
stable handle. Re-run the growth case under `-sanitize:address` when supported.

For a leak, run the smallest repeated operation with `mem.Tracking_Allocator`
installed before the first acquisition. Ensure the affected procedures and
threads actually use it. Finish normal teardown before inspecting outstanding
allocations. A clean report says nothing about a separate foreign allocator.
Use the [pinned test runner](toolchain.md#test-runner) for failure settings.

## Profile a hot loop

For a frame-time spike, replay the same scene with the same entity count.
Measure the frame distribution and allocation count at the shipped optimization
level. Sample the expensive frames and compare time in container growth,
copying and the update itself. If growth dominates, try reserving the expected
capacity and compare peak memory as well as frame time. Verify the resulting
state is identical. Keep tracking and sanitizer runs separate from timings.
