class QuizzesController < ApplicationController

  def top
    reset_session
  end

  def show
    # 難易度の取得（初回のみparamsから、2回目以降はsessionから）
    if params[:difficulty].present?
      session[:difficulty] = params[:difficulty]
      session[:question_count] = 0
      session[:correct_count] = 0
    end

    difficulty = session[:difficulty] || "beginner"
    
    # 10問終わったら結果ページへ
    if session[:question_count].to_i >= 10
      redirect_to quizzes_final_result_path
      return
    end

    # 問題番号をカウントアップ
    session[:question_count] = session[:question_count].to_i + 1

    # ランダムに犬を選択
    @correct_dog = Dog.where(difficulty: difficulty).order("RANDOM()").first
    
    # 不正解の選択肢を3つ取得
    wrong_choices = Dog.where(difficulty: difficulty)
                       .where.not(id: @correct_dog.id)
                       .order("RANDOM()")
                       .limit(3)
    
    # 選択肢をシャッフル
    @choices = ([*wrong_choices] + [@correct_dog]).shuffle
    
    # 現在の問題番号を表示用に設定
    @question_number = session[:question_count]
  end

  def answer
    selected_dog = Dog.find(params[:dog_id])
    correct_dog = Dog.find(params[:correct_dog_id])
    
    # 正解判定
    if selected_dog.id == correct_dog.id
      session[:correct_count] = session[:correct_count].to_i + 1
      @result = 'correct'
      @message = '🎉 正解です！'
    else
      @result = 'incorrect'
      @message = "😢 不正解です。正解は「#{correct_dog.name}」でした。"
    end
    
    # 現在の正解数と問題番号を表示用に設定
    @correct_count = session[:correct_count]
    @question_count = session[:question_count]
  end

  def final_result
    @correct_count = session[:correct_count].to_i
    @total_questions = 10
    
    # 得点に応じたメッセージ
    @message = case @correct_count
               when 0..3
                 'わんわんマスター目指して頑張って！🐶'
               when 4..6
                 'もう少し、、、！💪'
               when 7..9
                 'あとひと息！！🔥'
               when 10
                 'あなたはわんわんマスターです⭐️'
               end
  end
end
