# app/models/user.rb

class User
  include Mongoid::Document
  include Mongoid::Timestamps # created_at, updated_at ekler

  # Devise modülleri
  # :jwt_authenticatable eklediğimize dikkat edin
  devise :database_authenticatable, :registerable,
         :jwt_authenticatable, jwt_revocation_strategy: Devise::JWT::RevocationStrategies::Null

  ## Database authenticatable
  field :email,              type: String, default: ""
  field :encrypted_password, type: String, default: ""

  ## Recoverable (Şifre sıfırlama)
  field :reset_password_token,   type: String
  field :reset_password_sent_at, type: Time

  ## Rememberable (Beni hatırla)
  field :remember_created_at, type: Time

  # Bizim eklediğimiz alan
  field :role, type: String, default: 'employee' # Örn: 'admin', 'employee'

  # İlişki: Bir kullanıcının birden fazla vardiyası olabilir
  # (Bunu bir sonraki adımda Shift modelini oluşturunca kullanacağız)
  has_many :shifts, dependent: :destroy

  # Validasyon
  validates :email, presence: true, uniqueness: true
end