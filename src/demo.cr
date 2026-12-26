# Command-line demo for ARA 4364 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4364"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4364.summary(lang)
puts Ara4364.privacy_note(lang)
puts
puts "== Ideas =="
Ara4364::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4364.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4364.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4364.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4364::Task.new("venue", true), Ara4364::Task.new("cake")]
guests = [Ara4364::Guest.new("Ana", 1, true), Ara4364::Guest.new("Bob", 1)]
moments = [Ara4364::Moment.new("19:00", "arrival"), Ara4364::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4364.tasks_done(tasks)}/#{tasks.size} (#{Ara4364.progress(Ara4364.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4364.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4364.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4364.budget_share(195.5, guests.size)}"
puts Ara4364.retrospective(moments, lang)
puts Ara4364.welcome("Allyson", lang)
