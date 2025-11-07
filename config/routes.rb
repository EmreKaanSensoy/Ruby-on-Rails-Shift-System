# config/routes.rb

Rails.application.routes.draw do

  # API için Devise rotaları (Adım 2'deki controller'ları kullanır)
  # URL'leri 'login', 'logout' ve 'signup' olarak adlandırıyoruz
  devise_for :users, path: '', path_names: {
    sign_in: 'login',
    sign_out: 'logout',
    registration: 'signup'
  },
  controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }

  # API versiyonlaması (İyi pratiktir)
  # Tüm vardiya URL'leri '/api/v1/' ile başlayacak
  namespace :api do
    namespace :v1 do
      # Bu komut :index, :show, :create, :update, :destroy 
      # rotalarının tümünü otomatik oluşturur.
      resources :shifts 
    end
  end

end