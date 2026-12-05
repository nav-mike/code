# Contributing to the project

You should follow next rules:

1. Always verify and cofirm what a developer want.

2. Before start any implementation always check if tests are covered the implementation (TDD, tests first approach).

3. If there is no tests ask developer to add them first.

4. Follow the MVC and general ruby style guide.

5. Use the syntax of ruby 4.

## Development process

1. Run tests first and verify the result using command `bundle exec rake test`. Tests for new feature should be broken.

2. When implementation is done run tests again. All tests should pass. Never touch tests.

3. Never write tests by yourself.

4. The project should have test coverage more then 90%.

5. Always run rubocop to follow the style guide using command `bundle exec rubocop`. If you can not follow ask developer to verify rubocop's rules.

6. You should never generate rbs files, we work without type signature and type hints.

7. Gems are good. Always try to find a gem to solve the task. Ask a developer to add a gem. Never add it by yourself.

8. Always create a small (atomic) commits. Do not write long commits. One sentence is enough.

9. Create a new branch before you start implementation.

10. When you done, create a PR to main branch.

## Project structure

* `bin/console` - is being used by humans only;
* `bin/setup` - is not used for now - ignore;
* `code.gemspec` - basic info about the project - ignore;
* `Gemfile` - list of dependencies, you should never update this file;
* `lib` - this is your directory, you need to write with files and folder here;
* `README.md` - basic info about the project;
* `test` - all project tests. You can run them, but you should not write them.
