class QuizzesController < ApplicationController

  def top

  end

 def show
  # 難易度の取得
  if params[:difficulty].present?
    session[:difficulty] = params[:difficulty]
    session[:question_count] = 0
    session[:correct_count] = 0
    session[:used_dog_ids] = []
    Rails.logger.debug "新しいゲーム開始: #{params[:difficulty]}"
  end

  # セッションの初期化（nilの場合のフォールバック）
  session[:difficulty] ||= "beginner"
  session[:question_count] ||= 0
  session[:correct_count] ||= 0
  session[:used_dog_ids] ||= []
  
  difficulty = session[:difficulty]
  
  # 10問終わったら結果ページへ
  if session[:question_count].to_i >= 10
    redirect_to quizzes_final_result_path
    return
  end

  # 使用済みIDの条件
  used_ids = session[:used_dog_ids] || []
  condition = used_ids.any? ? Dog.where.not(id: used_ids) : Dog.all

  # 正解の犬をランダムに選択
  @correct_dog = condition
    .where(difficulty: Dog.difficulties[difficulty])
    .order("RANDOM()")
    .first

  # 犬が見つからない場合のエラーハンドリング
  unless @correct_dog
    flash[:alert] = "問題を生成できませんでした。最初からやり直してください。"
    redirect_to root_path
    return
  end

  # 使用済みIDに追加
  session[:used_dog_ids] << @correct_dog.id

  # 不正解の選択肢を3つ選択
  @incorrect_dogs = Dog
    .where(difficulty: Dog.difficulties[difficulty])
    .where.not(id: @correct_dog.id)
    .order("RANDOM()")
    .limit(3)

  # 選択肢をシャッフル
  @choices = [@correct_dog, *@incorrect_dogs].shuffle

  @question_count = session[:question_count] + 1  
  @correct_count = session[:correct_count]
end

  def answer
    selected_dog = Dog.find(params[:dog_id])
    correct_dog = Dog.find(params[:correct_dog_id])
    
    # 正解判定
    if selected_dog.id == correct_dog.id
      session[:correct_count] = session[:correct_count].to_i + 1
      @result = 'correct'
      @message = '🎉 正解です!'
    else
      @result = 'incorrect'
      @message = "😢 不正解。正解は<br>「#{correct_dog.name}」でした。".html_safe
    end

    # 問題数をカウント
    session[:question_count] = session[:question_count].to_i + 1

    # 10問終わったかどうかをビューに渡す
    @is_final_question = session[:question_count] >= 10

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

    # 得点に応じた演出データ
    @result_style = case @correct_count
                    when 0..3
                      { color: 'beginner', icon: '🐶', effect: 'tryagain' }
                    when 4..6
                      { color: 'good', icon: '💪', effect: 'good' }
                    when 7..9
                      { color: 'great', icon: '🔥', effect: 'great' }
                    when 10
                      { color: 'perfect', icon: '⭐', effect: 'perfect' }
                    end
  end
end