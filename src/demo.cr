# Command-line demo for ARA 5206 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5206"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5206.summary(lang)
puts Ara5206.privacy_note(lang)
puts
puts "== Ideas =="
Ara5206::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5206.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5206.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5206.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5206::Task.new("venue", true), Ara5206::Task.new("cake")]
guests = [Ara5206::Guest.new("Ana", 1, true), Ara5206::Guest.new("Bob", 1)]
moments = [Ara5206::Moment.new("19:00", "arrival"), Ara5206::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5206.tasks_done(tasks)}/#{tasks.size} (#{Ara5206.progress(Ara5206.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5206.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5206.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5206.budget_share(195.5, guests.size)}"
puts Ara5206.retrospective(moments, lang)
puts Ara5206.welcome("Allyson", lang)
