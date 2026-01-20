# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Dog.destroy_all

# 初級
beginner_dogs = [
    { name: "トイ・プードル", image: "toy_poodle.jpg", difficulty: 0 },
    { name: "チワワ", image: "chihuahua.jpg", difficulty: 0 },
    { name: "ポメラニアン", image: "pomeranian.jpg", difficulty: 0 },
    { name: "柴犬", image: "shiba.jpg", difficulty: 0 },
    { name: "ミニチュア・ダックスフンド", image: "dachshund.jpg", difficulty: 0 },
    { name: "ハスキー", image: "husky.jpg", difficulty: 0 },
    { name: "パピヨン", image: "papillon.jpg", difficulty: 0 },
    { name: "コーギー", image: "corgi.jpg", difficulty: 0 },
    { name: "ミニチュア・シュナウザー", image: "schnauzer.jpg", difficulty: 0 },
    { name: "ボーダー・コリー", image: "border_collie.jpg", difficulty: 0 },
    { name: "ミニチュア・ピンシャー", image: "miniature_pinscher.jpg", difficulty: 0 },
    { name: "シェパード", image: "shepherd.jpg", difficulty: 0 },
    { name: "ヨークシャー・テリア", image: "yorkshire_terrier.jpg", difficulty: 0 },
    { name: "ノーリッチ・テリア", image: "norwich_terrier.jpg", difficulty: 0 },
    { name: "ノーフォーク・テリア", image: "norfolk_terrier.jpg", difficulty: 0 },
    { name: "フレンチ・ブルドッグ", image: "french_bulldog.jpg", difficulty: 0 },
    { name: "ビーグル", image: "beagle.jpg", difficulty: 0 },
    { name: "シェットランド・シープドッグ", image: "shetland_sheepdog.jpg", difficulty: 0 },
    { name: "ゴールデン・レトリバー", image: "golden_retriever.jpg", difficulty: 0 },
    { name: "ラブラドール・レトリバー", image: "labrador_retriever.jpg", difficulty: 0 },
    { name: "ビション・フリーゼ", image: "bichon_frise.jpg", difficulty: 0 },
    { name: "マルチーズ", image: "maltese.jpg", difficulty: 0 },
    { name: "パグ", image: "pug.jpg", difficulty: 0 },
    { name: "ジャック・ラッセル・テリア", image: "jack_russell_terrier.jpg", difficulty: 0 },
    { name: "ペキニーズ", image: "pekingese.jpg", difficulty: 0 },
    { name: "キャバリア・キング・チャールズ・スパニエル", image: "cavalier_king_charles_spaniel.jpg", difficulty: 0 },
    { name: "ブルドッグ", image: "bulldog.jpg", difficulty: 0 }
]
Dog.create!(beginner_dogs)

# 中級
intermediate_dogs = [
    { name: "バーニーズ・マウンテン・ドッグ", image: "bernese_mountain_dog.jpg", difficulty: 1 },
    { name: "オーストラリアン・シェパード", image: "australian_shepherd.jpg", difficulty: 1 },
    { name: "グレート・ピレニーズ", image: "great_pyrenees.jpg", difficulty: 1 },
    { name: "ボルゾイ", image: "borzoi.jpg", difficulty: 1 },
    { name: "サルーキ", image: "saluki.jpg", difficulty: 1 },
    { name: "チャウチャウ", image: "chow_chow.jpg", difficulty: 1 },
    { name: "グレート・デーン", image: "great_dane.jpg", difficulty: 1 },
    { name: "ロットワイラー", image: "rottweiler.jpg", difficulty: 1 },
    { name: "ボクサー", image: "boxer.jpg", difficulty: 1 },
    { name: "スキッパーキー", image: "schipperke.jpg", difficulty: 1 },
    { name: "秋田犬", image: "akita.jpg", difficulty: 1 },
    { name: "ドーベルマン", image: "doberman.jpg", difficulty: 1 },
    { name: "甲斐犬", image: "kai.jpg", difficulty: 1 },
    { name: "コーイケルホンディエ", image: "koi_kelhondje.jpg", difficulty: 1 },
    { name: "狆", image: "chin.jpg", difficulty: 1 },
    { name: "サモエド", image: "samoyed.jpg", difficulty: 1 },
    { name: "イタリアン・グレーハウンド", image: "italian_greyhound.jpg", difficulty: 1 },
    { name: "ボストン・テリア", image: "boston_terrier.jpg", difficulty: 1 },
    { name: "ウェスト・ハイランド・ホワイト・テリア", image: "west_highland_white_terrier.jpg", difficulty: 1 },
    { name: "ブルテリア", image: "bull_terrier.jpg", difficulty: 1 },
    { name: "アメリカン・コッカー・スパニエル", image: "american_cocker_spaniel.jpg", difficulty: 1 }

]

Dog.create!(intermediate_dogs)

# 上級
advanced_dogs = [
    { name: "コモンドール", image: "komondor.jpg", difficulty: 2 },
    { name: "アラスカン・マラミュート", image: "alaskan_malamute.jpg", difficulty: 2 },
    { name: "ブリュッセル・グリフォン", image: "brussels_griffon.jpg", difficulty: 2 },
    { name: "ニューファンドランド", image: "newfoundland.jpg", difficulty: 2 },
    { name: "オールド・イングリッシュ・シープドッグ", image: "old_english_sheepdog.jpg", difficulty: 2 },
    { name: "ブリタニー・スパニエル", image: "brittany_spaniel.jpg", difficulty: 2 },
    { name: "キースホンド", image: "keeshond.jpg", difficulty: 2 },
    { name: "バセット・ハウンド", image: "basset_hound.jpg", difficulty: 2 },
    { name: "オーストラリアン・キャトル・ドッグ", image: "australian_cattle_dog.jpg", difficulty: 2 },
    { name: "ナポリタン・マスティフ", image: "neapolitan_mastiff.jpg", difficulty: 2 },
    { name: "レオンベルガー", image: "leonberger.jpg", difficulty: 2 },
    { name: "アフガン・ハウンド", image: "afghan_hound.jpg", difficulty: 2 },
    { name: "セント・バーナード", image: "saint_bernard.jpg", difficulty: 2 },
    { name: "ボロニーズ", image: "bolognese.jpg", difficulty: 2 },
    { name: "ウェルシュ・テリア", image: "welsh_terrier.jpg", difficulty: 2 },
    { name: "チャイニーズ・クレステッド・ドッグ", image: "chinese_crested_dog.jpg", difficulty: 2 },
    { name: "ウィペット", image: "whippet.jpg", difficulty: 2 }

]
Dog.create!(advanced_dogs)
puts "Seeded #{Dog.count} dogs."
