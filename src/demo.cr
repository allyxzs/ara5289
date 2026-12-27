# Command-line demo for ARA 5289 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5289"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5289.summary(lang)
puts Ara5289.privacy_note(lang)
puts
puts "== Ideas =="
Ara5289::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5289.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5289.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5289.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5289::Task.new("venue", true), Ara5289::Task.new("cake")]
guests = [Ara5289::Guest.new("Ana", 1, true), Ara5289::Guest.new("Bob", 1)]
moments = [Ara5289::Moment.new("19:00", "arrival"), Ara5289::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5289.tasks_done(tasks)}/#{tasks.size} (#{Ara5289.progress(Ara5289.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5289.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5289.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5289.budget_share(195.5, guests.size)}"
puts Ara5289.retrospective(moments, lang)
puts Ara5289.welcome("Allyson", lang)
