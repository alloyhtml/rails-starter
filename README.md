# Rails starter with Alloy CSS

A small task list in Rails 8, styled with [Alloy CSS](https://alloyhtml.com).

There's no JavaScript and no build step: no importmap, no Stimulus, no Tailwind. The "New task" dialog is a `<dialog>`, each row's menu is a popover, and every action is a plain form with Rails' authenticity token, so it all works with JavaScript turned off. Turbo works with it too if you add it later.

A walkthrough of what's in here: [alloyhtml.com/articles/rails-css-without-build](https://alloyhtml.com/articles/rails-css-without-build/).

## Run it

```
bundle install
bin/rails db:prepare
bin/rails server
```

Then open http://localhost:3000. `db:prepare` also loads three sample tasks from `db/seeds.rb`. Run the tests with `bin/rails test`.

## What's where

| File | What it holds |
|---|---|
| `app/views/layouts/application.html.erb` | The page shell, with the three stylesheet links |
| `app/views/tasks/index.html.erb` | The list, the row menus and the dialog |
| `app/controllers/tasks_controller.rb` | List, add, mark done, delete |
| `test/controllers/tasks_controller_test.rb` | Tests for each of them |
| `AGENTS.md` | Notes telling AI tools to write Alloy CSS |

## Using Alloy CSS in your own app

Add these to your layout's `<head>`:

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@alloyhtml/css@1/dist/alloy.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@alloyhtml/css@1/dist/fonts/fonts.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@alloyhtml/css@1/dist/themes/dark.min.css" media="(prefers-color-scheme: dark)">
```

Every class is in the [docs](https://alloyhtml.com/docs). If an AI writes your views, point it at [alloyhtml.com/llms.txt](https://alloyhtml.com/llms.txt), and check what it wrote with:

```
npx @alloyhtml/css check app/views/
```

## License

MIT
