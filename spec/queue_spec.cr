require "spec"
require "../src/garnet-event/queue"

include Garnet::Event

class TestEvent < Event
end

describe Queue do
  describe "#new" do
    it "constructs" do
      queue = Queue.new
      queue.should be_a(Queue)
    end
  end

  describe "#process" do
    it "full queue processes all events" do
      queue = Queue.new
      events = [
        TestEvent.new,
        TestEvent.new
      ]

      events.each do |event|
        queue << event
      end

      called = 0
      queue.process do |e|
        e.should eq(events[called])
        called += 1
      end

      called.should eq(events.size)
    end

    it "empty queue does not run processor block" do
      queue = Queue.new
      event = TestEvent.new

      called = 0
      queue.process do |e|
        called += 1
      end

      called.should eq(0)
    end

    it "processes events queued after starting" do
      queue = Queue.new
      queue << TestEvent.new

      called = 0
      queue.process do |e|
        called += 1

        queue << TestEvent.new if called < 5
      end

      called.should eq(5)
    end

    it "respect event limit" do
      queue = Queue.new
      queue << TestEvent.new

      called = 0
      queue.process(3) do |e|
        called += 1

        queue << TestEvent.new if called < 5
      end

      called.should eq(3)
    end

    it "respect bailout" do
      queue = Queue.new
      queue << TestEvent.new

      called = 0
      queue.process do |e|
        called += 1

        queue << TestEvent.new if called < 5
        false if called == 2
      end

      called.should eq(2)
    end
  end
end
