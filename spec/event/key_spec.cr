require "spec"
require "../../src/garnet-event/events/key"

include Garnet::Event

describe Key do
  describe "down" do
    it "constructs" do
      event = KeyDown.new(Key::Code::Enter)
      event.should be_a(Key)
      event.key.should eq(Key::Code::Enter)
      event.modifier.should eq(Key::Modifier::None)
      event.down?.should eq(true)
      event.repeat?.should eq(false)
      event.up?.should eq(false)
    end

    it "constructs with modifier" do
      event = KeyDown.new(Key::Code::Enter, Key::Modifier::Shift)
      event.should be_a(Key)
      event.key.should eq(Key::Code::Enter)
      event.modifier.should eq(Key::Modifier::Shift)
      event.down?.should eq(true)
      event.repeat?.should eq(false)
      event.up?.should eq(false)
    end
  end

  describe "repeat" do
    it "constructs" do
      event = KeyRepeat.new(Key::Code::Enter)
      event.should be_a(Key)
      event.key.should eq(Key::Code::Enter)
      event.modifier.should eq(Key::Modifier::None)
      event.down?.should eq(false)
      event.repeat?.should eq(true)
      event.up?.should eq(false)
    end

    it "constructs with modifier" do
      event = KeyRepeat.new(Key::Code::Enter, Key::Modifier::Shift)
      event.should be_a(Key)
      event.key.should eq(Key::Code::Enter)
      event.modifier.should eq(Key::Modifier::Shift)
      event.down?.should eq(false)
      event.repeat?.should eq(true)
      event.up?.should eq(false)
    end
  end

  describe "up" do
    it "constructs" do
      event = KeyUp.new(Key::Code::Enter)
      event.should be_a(Key)
      event.key.should eq(Key::Code::Enter)
      event.modifier.should eq(Key::Modifier::None)
      event.down?.should eq(false)
      event.repeat?.should eq(false)
      event.up?.should eq(true)
    end

    it "constructs with modifier" do
      event = KeyUp.new(Key::Code::Enter, Key::Modifier::Shift)
      event.should be_a(Key)
      event.key.should eq(Key::Code::Enter)
      event.modifier.should eq(Key::Modifier::Shift)
      event.down?.should eq(false)
      event.repeat?.should eq(false)
      event.up?.should eq(true)
    end
  end
end
