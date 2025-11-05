RSpec.describe "UserImports" do
  describe "GET /user_imports/new" do
    it "returns http success" do
      get new_user_import_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /user_imports" do
    context "when form is valid" do
      let(:valid_csv) do
        fixture_file_upload("spec/fixtures/files/valid_users.csv", "text/csv")
      end

      it "returns success and turbo stream response" do
        post user_imports_path, params: {user_import_form: {csv_file: valid_csv}}, headers: {"Accept" => "text/vnd.turbo-stream.html"}

        expect(response).to have_http_status(:success)
        expect(response.media_type).to eq("text/vnd.turbo-stream.html")
        expect(response.body).to include('turbo-stream action="replace" target="results"')
      end

      it "creates users from CSV" do
        expect {
          post user_imports_path, params: {user_import_form: {csv_file: valid_csv}}, headers: {"Accept" => "text/vnd.turbo-stream.html"}
        }.to change(User, :count).by(2)
      end
    end

    context "when form is invalid" do
      let(:invalid_csv) do
        fixture_file_upload("spec/fixtures/files/wrong_headers.csv", "text/csv")
      end

      it "returns unprocessable entity and turbo stream response" do
        post user_imports_path, params: {user_import_form: {csv_file: invalid_csv}}, headers: {"Accept" => "text/vnd.turbo-stream.html"}

        expect(response).to have_http_status(:unprocessable_entity)
        expect(response.media_type).to eq("text/vnd.turbo-stream.html")
        expect(response.body).to include('turbo-stream action="replace" target="upload_form"')
      end

      it "does not create any users" do
        expect {
          post user_imports_path, params: {user_import_form: {csv_file: invalid_csv}}, headers: {"Accept" => "text/vnd.turbo-stream.html"}
        }.not_to change(User, :count)
      end
    end
  end
end
