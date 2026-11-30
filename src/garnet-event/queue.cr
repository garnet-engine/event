require "./event"

class Garnet::Event::Queue < Deque(Garnet::Event::Event)
  # Removes and yields queued events in order until *limit* is reached.
  #
  # A negative limit drains the queue. Returning `false` from the block stops
  # processing after removing the current event.
  def process(limit = -1)
    while size > 0 && limit != 0
      break if false == yield shift
      limit -= 1
    end
  end
end
