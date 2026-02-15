class GameController < ApplicationController
  def index
    session[:turn] ||= 1
    session[:def_chain] ||= 0

    next_chain = session[:def_chain] + 1

    @session_rate =
      case next_chain
      when 1
        100
      when 2
        40
      when 3
        15
      else
        5
      end    
  end

  def action
    session[:turn] ||= 1
    session[:def_chain] ||= 0

    session[:turn] += 1

    if params[:choice] == "guard"
      session[:def_chain] += 1
    else
      session[:def_chain] = 0
    end

    redirect_to root_path
  end
end
