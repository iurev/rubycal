require "spec_helper"
require_relative "../app/greeter"

RSpec.describe Greeter do
  subject { Greeter.new("World") }

  it "returns a greeting with the name" do
    expect(subject.greet).to eq("Hello, World!")
  end

  it "works with different names" do
    greeter = Greeter.new("Ruby")
    expect(greeter.greet).to eq("Hello, Ruby!")
  end
end
