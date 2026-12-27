require "spec"
require "../src/ara5206"

describe Ara5206 do
  it "identifies itself in three languages" do
    Ara5206.summary("en").should contain("ARA 5206")
    Ara5206.summary("pt").should contain("ARA 5206")
    Ara5206.summary("es").should contain("ARA 5206")
  end

  it "has ideas in EN, PT and ES" do
    Ara5206::IDEAS.size.should eq(4)
    Ara5206::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5206.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5206::Task.new("a", true), Ara5206::Task.new("b")]
    Ara5206.tasks_done(tasks).should eq(1)
    guests = [Ara5206::Guest.new("Ana", 1, true), Ara5206::Guest.new("Bob", 2)]
    Ara5206.confirmed_count(guests).should eq(1)
    Ara5206.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5206.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5206::Moment.new("20:00", "toast"), Ara5206::Moment.new("19:00", "arrival")]
    Ara5206.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5206.search_ideas("", "en").size.should eq(4)
    Ara5206.privacy_note("en").should contain("device")
    Ara5206.privacy_note("pt").should contain("aparelho")
    Ara5206.privacy_note("es").should contain("dispositivo")
  end
end
