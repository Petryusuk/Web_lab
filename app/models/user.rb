class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { user: 0, admin: 1, editor: 2 }

  has_many :payments, dependent: :destroy
  has_many :seats, through: :payments

  def self.grouped_collection_by_role
    User.all.group_by(&:role).map { |key, value| [key, value.take(2)] }.sort
  end
end
