class GamesController < ApplicationController
  require 'net/http'
  require 'json'

  def new
    @letters = []
    for i in (1..10)
      @letters << ("A".."Z").to_a.sample
    end
  end

  def score
    url = URI("https://dictionary.lewagon.com/#{params[:user_input]}")
    response = Net::HTTP.get(url) # GET simple
    data = JSON.parse(response)

    @score = if data["found"] && params[:user_input].upcase.chars.all? {|chars| params[:letters].upcase.chars.count(chars) > 0}
              "<strong>Congratulations!</strong> #{params[:user_input]} is a valid word".html_safe
            elsif data["found"]
              "Sorry but <strong>#{params[:user_input]}</strong> can't be built out of #{params[:letters].upcase.chars.join(", ")}".html_safe
            else
              "Sorry but <strong>#{params[:user_input]}</strong> does not seem to be a valid English word".html_safe
            end
  end

end
