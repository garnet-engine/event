require "spec"
require "../../src/garnet-event/events/mouse_button"

include Garnet::Event

describe MouseButton do
  describe "press" do
    it "constructs" do
      event = MousePressed.new(MouseButton::Code::Left)
      event.should be_a(MouseButton)
      event.button.should eq(MouseButton::Code::Left)
      event.pressed?.should eq(true)
      event.released?.should eq(false)
    end
  end

  describe "release" do
    it "constructs" do
      event = MouseReleased.new(MouseButton::Code::Left)
      event.should be_a(MouseButton)
      event.button.should eq(MouseButton::Code::Left)
      event.pressed?.should eq(false)
      event.released?.should eq(true)
    end
  end
end
