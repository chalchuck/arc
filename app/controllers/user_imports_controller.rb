class UserImportsController < ApplicationController
  def new
    @import_form = UserImportForm.new
  end

  def create
    @import_form = UserImportForm.new(csv_file: user_import_params[:csv_file])

    respond_to do |format|
      if @import_form.save
        format.turbo_stream
      else
        format.turbo_stream { render :create, status: :unprocessable_entity }
      end
    end
  end

  private

  def user_import_params
    params.require(:user_import_form).permit(:csv_file)
  end
end
