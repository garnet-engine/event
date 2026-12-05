# garnet-event

> **Deprecated (legacy shard):** Superseded by `garnet-input` (high-level
> gameplay actions, rebinding, contexts, multi-seat local co-op, and replay
> tapes) and `World#emit` / `World#events` in `garnet-ecs` (typed ECS events).
> Retained only for historical compatibility; new code should not depend on it.

Low-level input event types and FIFO queue for Garnet engine hosts.

## API

- `Garnet::Event::Event` — abstract base class for raw input events.
- `Garnet::Event::Handler` — abstract struct with `handle(event : Event)`.
- `Garnet::Event::Queue < Deque(Event)` — FIFO queue with `#process(limit = -1) { |event| ... }`. Returning `false` from the block stops draining early.
- Concrete events:
  - Keyboard: `Key`, `KeyDown`, `KeyUp`, `KeyRepeat` (`Key::Code`, `Key::Modifier`).
  - Mouse: `MouseButton`, `MousePressed`, `MouseReleased` (`MouseButton::Code`), `MousePosition`, `Moved`, `Scrolled`, `Cursor`, `CursorEntered`, `CursorExited`.
  - Gamepad: `GamePad`, `GamePadButton`, `GamePadButtonDown`, `GamePadButtonUp`, `GamePadButtonRepeat`, `GamePadAxis`.

## Usage

```crystal
require "garnet-event"

queue = Garnet::Event::Queue.new
queue << Garnet::Event::KeyDown.new(Garnet::Event::Key::Code::Space)
queue << Garnet::Event::Moved.new(4.0, -2.0)

queue.process do |event|
  case event
  when Garnet::Event::KeyDown
    puts "Key pressed: #{event.key}"
  when Garnet::Event::Moved
    puts "Mouse delta: (#{event.dx}, #{event.dy})"
  end
end
```

## Development

```sh
crystal spec
```
