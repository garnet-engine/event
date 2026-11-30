require "../event"

class Garnet::Event::MousePosition < Garnet::Event::Event
  getter :dx
  getter :dy

  def initialize(@dx : Float64, @dy : Float64)
  end
end

class Garnet::Event::Scrolled < Garnet::Event::MousePosition
end

class Garnet::Event::Moved < Garnet::Event::MousePosition
end
