# Command-line demo for ARA 5637 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5637"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5637.summary(lang)
puts Ara5637.privacy_note(lang)
puts
puts "== Ideas =="
Ara5637::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5637.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5637.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5637.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5637::Task.new("venue", true), Ara5637::Task.new("cake")]
guests = [Ara5637::Guest.new("Ana", 1, true), Ara5637::Guest.new("Bob", 1)]
moments = [Ara5637::Moment.new("19:00", "arrival"), Ara5637::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5637.tasks_done(tasks)}/#{tasks.size} (#{Ara5637.progress(Ara5637.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5637.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5637.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5637.budget_share(195.5, guests.size)}"
puts Ara5637.retrospective(moments, lang)
puts Ara5637.welcome("Allyson", lang)
