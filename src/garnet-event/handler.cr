require "./event"

abstract struct Garnet::Event::Handler
  abstract def handle(event : Event)
end
