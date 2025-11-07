# app/controllers/api/v1/shifts_controller.rb

# Not: Bu controller, ApplicationController'dan miras alır
# bu yüzden 'before_action :authenticate_user!' filtresi
# burada otomatik olarak etkindir.
class Api::V1::ShiftsController < ApplicationController

  # :show, :update, :destroy metotları çalışmadan önce
  # @shift'i bulması için 'set_shift' metodunu çalıştır.
  before_action :set_shift, only: [:show, :update, :destroy]

  # GET /api/v1/shifts
  # Sadece o an giriş yapmış kullanıcının vardiyalarını listeler
  def index
    @shifts = current_user.shifts.all.order(start_time: :desc)
    render json: @shifts
  end

  # GET /api/v1/shifts/:id
  def show
    # 'set_shift' metodu @shift'i zaten buldu
    render json: @shift
  end

  # POST /api/v1/shifts
  def create
    # Vardiyayı doğrudan 'current_user' (giriş yapmış kullanıcı)
    # üzerinden oluşturuyoruz. Bu, güvenliği sağlar.
    @shift = current_user.shifts.new(shift_params)

    if @shift.save
      # BAŞARILI DURUM (201 Created)
      # Modeldeki validasyonlar başarılı oldu
      render json: @shift, status: :created
    else
      # --- KIRMIZI ÇIKTI (422) ---
      # Modeldeki validasyonlar (presence, çakışma, tarih sırası)
      # başarısız oldu. Hataları JSON olarak döndür.
      render json: { errors: @shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /api/v1/shifts/:id
  def update
    if @shift.update(shift_params)
      # BAŞARILI DURUM (200 OK)
      render json: @shift
    else
      # --- KIRMIZI ÇIKTI (422) ---
      # Güncelleme sırasında validasyonlar başarısız oldu
      render json: { errors: @shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/shifts/:id
  def destroy
    @shift.destroy
    # Başarılı silme (204 No Content)
    head :no_content 
  end

  private # --- Bu metotlar sadece bu dosya içinden çağrılabilir ---

  def set_shift
    # Sadece o an giriş yapmış kullanıcının vardiyaları arasından ara.
    # Bu, başkasının vardiyasını (örn: /shifts/123) görmesini engeller.
    @shift = current_user.shifts.find(params[:id])

  # --- KIRMIZI ÇIKTI (404) ---
  # Vardiya bulunamazsa (veya başkasına aitse) bu hatayı yakala
  # Mongoid'in hatası: Mongoid::Errors::DocumentNotFound
  rescue Mongoid::Errors::DocumentNotFound
    render json: { error: "Vardiya bulunamadı veya bu vardiyaya erişim yetkiniz yok" }, status: :not_found
  end

  # Güvenlik için: Postman'den gelen hangi alanlara izin verileceği
  def shift_params
    # user_id'yi ASLA dışarıdan almayız, her zaman 'current_user' kullanırız
    params.require(:shift).permit(:start_time, :end_time, :status)
  end
end