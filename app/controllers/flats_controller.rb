require "open-uri"
require "json"

class FlatsController < ApplicationController
  def index
    url = "https://raw.githubusercontent.com/lewagon/flats-boilerplate/master/flats.json"
    flats_json = URI.open(url).read
    @flats = JSON.parse(flats_json)
  end

  def show
    # retrieve the data for a specific flat
    url = "https://raw.githubusercontent.com/lewagon/flats-boilerplate/master/flats.json"
    flats_json = URI.open(url).read
    @flats = JSON.parse(flats_json)
    id = params[:id].to_i
    @flat = @flats.find do |flat|
      flat["id"] == id
    end
  end
end
