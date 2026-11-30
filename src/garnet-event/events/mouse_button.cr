require "../event"

class Garnet::Event::MouseButton < Garnet::Event::Event
  enum Code
    One    = 0
    Two    = 1
    Three  = 2
    Four   = 3
    Five   = 4
    Six    = 5
    Seven  = 6
    Eight  = 7

    Last   = 7
    Left   = 0
    Right  = 1
    Middle = 2
  end

  getter :button

  def initialize(@button : Code)
  end

  def pressed?
    false
  end

  def released?
    false
  end
end

class Garnet::Event::MousePressed < Garnet::Event::MouseButton
  def pressed?
    true
  end
end

class Garnet::Event::MouseReleased < Garnet::Event::MouseButton
  def released?
    true
  end
end
