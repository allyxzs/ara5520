require "spec"
require "../src/ara5520"

describe Ara5520 do
  it "identifies itself in three languages" do
    Ara5520.summary("en").should contain("ARA 5520")
    Ara5520.summary("pt").should contain("ARA 5520")
    Ara5520.summary("es").should contain("ARA 5520")
  end

  it "has ideas in EN, PT and ES" do
    Ara5520::IDEAS.size.should eq(4)
    Ara5520::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5520.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5520::Task.new("a", true), Ara5520::Task.new("b")]
    Ara5520.tasks_done(tasks).should eq(1)
    guests = [Ara5520::Guest.new("Ana", 1, true), Ara5520::Guest.new("Bob", 2)]
    Ara5520.confirmed_count(guests).should eq(1)
    Ara5520.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5520.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5520::Moment.new("20:00", "toast"), Ara5520::Moment.new("19:00", "arrival")]
    Ara5520.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5520.search_ideas("", "en").size.should eq(4)
    Ara5520.privacy_note("en").should contain("device")
    Ara5520.privacy_note("pt").should contain("aparelho")
    Ara5520.privacy_note("es").should contain("dispositivo")
  end
end
