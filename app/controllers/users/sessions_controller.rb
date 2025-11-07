# app/controllers/users/sessions_controller.rb

class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    # Başarılı giriş
    render json: {
      status: { code: 200, message: 'Giriş başarılı.' },
      data: { user: resource.email, role: resource.role }
    }, status: :ok
  end

  def respond_to_on_destroy
    # Başarılı çıkış
    render json: {
      status: 200,
      message: "Çıkış başarılı."
    }, status: :ok
  end
end