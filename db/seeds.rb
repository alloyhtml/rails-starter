# Three sample tasks, so the page has something to show.
if Task.none?
  Task.create!(title: "Open the menu on this row")
  Task.create!(title: "Add a task with the New task button")
  Task.create!(title: "Read the Alloy CSS docs", done: true)
end
