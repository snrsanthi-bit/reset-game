class GameController < ApplicationController
  def index
    session[:turn] ||= 1
    session[:def_chain] ||= 0
    session[:dead] ||= false

    next_chain = session[:def_chain] + 1

    @session_rate =
      case next_chain
      when 1
        100
      when 2
        60
      when 3
        30
      else
        10
      end  
  end

  def action
    session[:turn] ||= 1
    session[:def_chain] ||= 0
    session[:dead] ||= false

    session[:turn] += 1

    if params[:choice] == "guard"

      # 次に守った場合の成功率を決める
      next_chain = session[:def_chain] + 1

     success_rate =
      case next_chain
      when 1
        100
      when 2
        60
      when 3
        30
      else
        10
      end

      # 守る成功判定
      if rand(100) < success_rate
        session[:def_chain] += 1
      else
        session[:def_chain] = 0
        session[:dead] = true if rand < 0.5
      end

    else
      session[:def_chain] = 0
      session[:dead] = true if rand < 0.3
    end
    redirect_to root_path
  end

  def reset
    session[:turn] = 1
    session[:def_chain] = 0
    session[:dead] = false
    redirect_to root_path
  end
end
