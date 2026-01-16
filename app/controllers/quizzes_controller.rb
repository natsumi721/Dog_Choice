class QuizzesController < ApplicationController
  def show
    # 初級の犬をランダムに1匹選ぶ（正解）
    @correct_dog = Dog.beginner.order("RANDOM()").first
    
    # 初級の犬から3匹選ぶ（不正解の選択肢）
    wrong_choices = Dog.beginner.where.not(id: @correct_dog.id).order("RANDOM()").limit(3)
    
    # 正解と不正解を混ぜてシャッフル
    @choices = ([*wrong_choices] + [@correct_dog]).shuffle
  end
end