require "spec"
require "../../src/garnet-event/events/mouse_position"

include Garnet::Event

describe MousePosition do
  describe "scroll" do
    it "constructs" do
      event = Scrolled.new(1f32, 2f32)
      event.should be_a(MousePosition)
      event.dx.should eq(1f32)
      event.dy.should eq(2f32)
    end
  end

  describe "move" do
    it "constructs" do
      event = Moved.new(1f32, 2f32)
      event.should be_a(MousePosition)
      event.dx.should eq(1f32)
      event.dy.should eq(2f32)
    end
  end
end
