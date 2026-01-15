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
    { name: "トイ・プードル", image: "toy_poodle.jpg", difficulty: :beginner },
    { name: "チワワ", image: "chihuahua.jpg", difficulty: :beginner },
    { name: "ポメラニアン", image: "pomeranian.jpg", difficulty: :beginner },
    { name: "柴犬", image: "shiba.jpg", difficulty: :beginner },
    { name: "ミニチュア・ダックスフンド", image: "dachshund.jpg", difficulty: :beginner },
    { name: "ハスキー", image: "husky.jpg", difficulty: :beginner },
    { name: "パピヨン", image: "papillon.jpg", difficulty: :beginner },
    { name: "コーギー", image: "corgi.jpg", difficulty: :beginner },
    { name: "ミニチュア・シュナウザー", image: "schnauzer.jpg", difficulty: :beginner },
    { name: "ボーダー・コリー", image: "border_collie.jpg", difficulty: :beginner },
    { name: "ミニチュア・ピンシャー", image: "miniature_pinscher.jpg", difficulty: :beginner },
    { name: "シェパード", image: "shepherd.jpg", difficulty: :beginner },
    { name: "ヨークシャー・テリア", image: "yorkshire_terrier.jpg", difficulty: :beginner },
    { name: "ノーリッチ・テリア", image: "norwich_terrier.jpg", difficulty: :beginner },
    { name: "ノーフォーク・テリア", image: "norfolk_terrier.jpg", difficulty: :beginner },
    { name: "フレンチ・ブルドッグ", image: "french_bulldog.jpg", difficulty: :beginner },
    { name: "ビーグル", image: "beagle.jpg", difficulty: :beginner },
    { name: "シェットランド・シープドッグ", image: "shetland_sheepdog.jpg", difficulty: :beginner },
    { name: "ゴールデン・レトリバー", image: "golden_retriever.jpg", difficulty: :beginner },
    { name: "ラブラドール・レトリバー", image: "labrador_retriever.jpg", difficulty: :beginner },
    { name: "ビション・フリーゼ", image: "bichon_frise.jpg", difficulty: :beginner },
    { name: "マルチーズ", image: "maltese.jpg", difficulty: :beginner },
    { name: "パグ", image: "pug.jpg", difficulty: :beginner },
    { name: "ジャック・ラッセル・テリア", image: "jack_russell_terrier.jpg", difficulty: :beginner },
    { name: "ペキニーズ", image: "pekingese.jpg", difficulty: :beginner },
]
Dog.create!(beginner_dogs)

# 中級
intermediate_dogs = [
    { name:"バーニーズ・マウンテン・ドッグ", image:"bernese_mountain_dog.jpg", difficulty: :intermediate },
    { name: "オーストラリアン・シェパード", image: "australian_shepherd.jpg", difficulty: :intermediate },
    { name: "グレート・ピレニーズ", image: "great_pyrenees.jpg", difficulty: :intermediate },
    { name: "ボルゾイ", image: "borzoi.jpg", difficulty: :intermediate },
    { name: "サルーキ", image: "saluki.jpg", difficulty: :intermediate },
    { name: "チャウチャウ", image: "chow_chow.jpg", difficulty: :intermediate },
    { name: "グレート・デーン", image: "great_dane.jpg", difficulty: :intermediate },
    { name: "ロットワイラー", image: "rottweiler.jpg", difficulty: :intermediate },
    { name: "ボクサー", image: "boxer.jpg", difficulty: :intermediate },
    { name: "スキッパーキー", image: "schipperke.jpg", difficulty: :intermediate },
    { name: "秋田犬", image: "akita.jpg", difficulty: :intermediate },
    { name: "ドーベルマン", image: "doberman.jpg", difficulty: :intermediate },
    { name: "甲斐犬", image: "kai.jpg", difficulty: :intermediate },
    { name: "コーイケルホンディエ", image: "koi_kelhondje.jpg", difficulty: :intermediate },
    { name: "狆", image: "chin.jpg", difficulty: :intermediate },
    { name: "サモエド", image: "samoyed.jpg", difficulty: :intermediate },
    { name: "イタリアン・グレーハウンド", image: "italian_greyhound.jpg", difficulty: :intermediate },
    { name: "ボストン・テリア", image: "boston_terrier.jpg", difficulty: :intermediate },
    { name: "ウェスト・ハイランド・ホワイト・テリア", image: "west_highland_white_terrier.jpg", difficulty: :intermediate },

]

Dog.create!(intermediate_dogs)

# 上級
advanced_dogs = [
    { name: "コモンドール", image: "komondor.jpg", difficulty: :advanced },
    { name: "アラスカン・マラミュート", image: "alaskan_malamute.jpg", difficulty: :advanced },
    { name: "ブリュッセル・グリフォン", image: "brussels_griffon.jpg", difficulty: :advanced },
    { name:"ニューファンドランド", image:"newfoundland.jpg", difficulty: :advanced },
    { name: "オールド・イングリッシュ・シープドッグ", image: "old_english_sheepdog.jpg", difficulty: :advanced },
    { name: "ブリタニー・スパニエル", image: "brittany_spaniel.jpg", difficulty: :advanced },
    { name: "キースホンド", image: "keeshond.jpg", difficulty: :advanced },
    { name: "バセット・ハウンド", image: "basset_hound.jpg", difficulty: :advanced },
    { name: "オーストラリアン・キャトル・ドッグ", image: "australian_cattle_dog.jpg", difficulty: :advanced },
    { name: "ナポリタン・マスティフ", image: "neapolitan_mastiff.jpg", difficulty: :advanced },
    { name: "レオンベルガー", image: "leonberger.jpg", difficulty: :advanced },
    { name: "アフガン・ハウンド", image: "afghan_hound.jpg", difficulty: :advanced },
    { name: "セント・バーナード", image: "saint_bernard.jpg", difficulty: :advanced },
    { name: "ボロニーズ", image: "bolognese.jpg", difficulty: :advanced },
    { name: "ウェルシュ・テリア", image: "welsh_terrier.jpg", difficulty: :advanced },
    { name: "チャイニーズ・クレステッド・ドッグ", image: "chinese_crested_dog.jpg", difficulty: :advanced },
    { name: "ウィペット", image: "whippet.jpg", difficulty: :advanced },

]
Dog.create!(advanced_dogs)
puts "Seeded #{Dog.count} dogs."
