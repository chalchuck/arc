basic plan(just super high level)

app/assets/stylesheets
-> csv_uploads.css

app/javascripts
- csv_uploads_controller.js

app/controllers
-> users_controller#create (csv_uploads_controller? maybe?)

app/validators
-> csv_validator (check for valid/malformed CSV, blank CSV, maybe duplicated data(could be overthinking)?, invalid headers?(must be (name and password))
-> password_validator (strength and complexity according to requirements: minimum length(10), maximum length(16), lowercase(at least one), uppercase(at least one), digit(at least one), no three consecutive repeating characters)

app/models
-> user.rb

app/forms
-> user_onboarding_form.rb (all the magic happens here) (maybe call it csv_uploader?)

Start with BE
- Add user model
- Add validation specs for password and name
- Implement user and password validations (actual code)
- Add user_onboarding_form (plus relevant specs)

Next FE:
- Add Rails controller
- Add Stimulus controller
- Add relevant specs
- Beautify with openprops and basic CSS?

Deploy
- Setup CI/CD pipeline
- Setup kamal
- Deploy to production (Hetzner, ECR) https://nearcut.charlesongao.com


CSV::MalformedCSVError

CSV.foreach
file.content_type != "text/csv" && !file.original_filename.end_with?(".csv")
