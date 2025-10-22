require 'rails_helper'

RSpec.describe "Greetings API", type: :request do
  describe "POST /greet" do
    it "returns a greeting message when name is provided" do
      post "/greet", params: { name: "Aayush" }

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["message"]).to eq("Hi Aayush")
    end
  end
end
