class UserImportsController < ApplicationController
  def new
    @import_form = UserImportForm.new
  end

  def create
    @import_form = UserImportForm.new(csv_file: user_import_params[:csv_file])

    if @import_form.save
      render turbo_stream: turbo_stream.replace(
        "results",
        partial: "user_imports/results",
        locals: { import_form: @import_form }
      )
    else
      render turbo_stream: turbo_stream.replace(
        "upload_form",
        partial: "user_imports/form",
        locals: { import_form: @import_form }
      ), status: :unprocessable_entity
    end
  end

  private

  def user_import_params
    params.require(:user_import_form).permit(:csv_file)
  end
end
