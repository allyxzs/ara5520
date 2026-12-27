# Command-line demo for ARA 5520 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5520"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5520.summary(lang)
puts Ara5520.privacy_note(lang)
puts
puts "== Ideas =="
Ara5520::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5520.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5520.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5520.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5520::Task.new("venue", true), Ara5520::Task.new("cake")]
guests = [Ara5520::Guest.new("Ana", 1, true), Ara5520::Guest.new("Bob", 1)]
moments = [Ara5520::Moment.new("19:00", "arrival"), Ara5520::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5520.tasks_done(tasks)}/#{tasks.size} (#{Ara5520.progress(Ara5520.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5520.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5520.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5520.budget_share(195.5, guests.size)}"
puts Ara5520.retrospective(moments, lang)
puts Ara5520.welcome("Allyson", lang)
