class Dog < ApplicationRecord
    validates :name, presence: true
    validates :image, presence: true
    validates :difficulty, presence: true

    enum defficulty: { beginner: 0, intermediate: 1, advanced: 2 }
end
