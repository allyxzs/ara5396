# Command-line demo for ARA 5396 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5396"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5396.summary(lang)
puts Ara5396.privacy_note(lang)
puts
puts "== Ideas =="
Ara5396::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5396.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5396.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5396.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5396::Task.new("venue", true), Ara5396::Task.new("cake")]
guests = [Ara5396::Guest.new("Ana", 1, true), Ara5396::Guest.new("Bob", 1)]
moments = [Ara5396::Moment.new("19:00", "arrival"), Ara5396::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5396.tasks_done(tasks)}/#{tasks.size} (#{Ara5396.progress(Ara5396.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5396.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5396.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5396.budget_share(195.5, guests.size)}"
puts Ara5396.retrospective(moments, lang)
puts Ara5396.welcome("Allyson", lang)
