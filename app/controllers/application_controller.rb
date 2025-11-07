# app/controllers/application_controller.rb

class ApplicationController < ActionController::API
  # Bu satır, bu controller'dan miras alan TÜM controller'ları
  # (örn: ShiftsController) koruma altına alır.
  # API isteğinde geçerli bir JWT token yoksa 401 hatası döndürür.
  before_action :authenticate_user!
end