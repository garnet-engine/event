require "../event"

class Garnet::Event::GamePad < Garnet::Event::Event
  getter :id

  def initialize(@id : Int32)
  end
end

class Garnet::Event::GamePadButton < Garnet::Event::GamePad
  enum Button
    A
    B
    X
    Y
    LEFT_BUMPER
    RIGHT_BUMPER
    BACK
    START
    GUIDE
    LEFT_THUMB
    RIGHT_THUMB
    DPAD_UP
    DPAD_RIGHT
    DPAD_DOWN
    DPAD_LEFT
  end

  getter :button

  def initialize(id : Int32, @key : Button)
    super(id)
  end

  def repeat?
    false
  end

  def down?
    false
  end

  def up?
    false
  end
end

class Garnet::Event::GamePadButtonRepeat < Garnet::Event::GamePadButton
  def repeat?
    true
  end
end

class Garnet::Event::GamePadButtonDown < Garnet::Event::GamePadButton
  def down?
    true
  end
end

class Garnet::Event::GamePadButtonUp < Garnet::Event::GamePadButton
  def up?
    true
  end
end

class Garnet::Event::GamePadAxis < Garnet::Event::GamePad
  enum Button
    A
    B
    X
    Y
    LEFT_BUMPER
    RIGHT_BUMPER
    BACK
    START
    GUIDE
    LEFT_THUMB
    RIGHT_THUMB
    DPAD_UP
    DPAD_RIGHT
    DPAD_DOWN
    DPAD_LEFT
  end

  getter :button

  def initialize(id : Int32, @key : Button)
    super(id)
  end

  def repeat?
    false
  end

  def down?
    false
  end

  def up?
    false
  end
end
