require "spec"
require "../../src/garnet-event/events/cursor"

include Garnet::Event

describe Cursor do
  describe "enter" do
    it "constructs" do
      event = CursorEntered.new()
      event.should be_a(Cursor)
    end
  end

  describe "exit" do
    it "constructs" do
      event = CursorExited.new()
      event.should be_a(Cursor)
    end
  end
end
