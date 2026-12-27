# Command-line demo for ARA 5209 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5209"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5209.summary(lang)
puts Ara5209.privacy_note(lang)
puts
puts "== Ideas =="
Ara5209::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5209.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5209.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5209.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5209::Task.new("venue", true), Ara5209::Task.new("cake")]
guests = [Ara5209::Guest.new("Ana", 1, true), Ara5209::Guest.new("Bob", 1)]
moments = [Ara5209::Moment.new("19:00", "arrival"), Ara5209::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5209.tasks_done(tasks)}/#{tasks.size} (#{Ara5209.progress(Ara5209.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5209.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5209.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5209.budget_share(195.5, guests.size)}"
puts Ara5209.retrospective(moments, lang)
puts Ara5209.welcome("Allyson", lang)
