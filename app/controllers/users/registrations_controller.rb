# app/controllers/users/registrations_controller.rb

class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    if resource.persisted?
      # Başarılı kayıt
      render json: {
        status: { code: 200, message: 'Kayıt başarılı.' },
        data: { user: resource.email, role: resource.role }
      }, status: :ok
    else
      # Başarısız kayıt (Validasyon hatası, 422)
      # Postman'de "Kırmızı Çıktı" alacağımız ilk yer burası olacak!
      render json: {
        status: { message: "Kullanıcı oluşturulamadı." },
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end