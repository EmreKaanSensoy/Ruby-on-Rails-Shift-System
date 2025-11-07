# app/models/shift.rb

class Shift
  include Mongoid::Document
  include Mongoid::Timestamps

  # --- ALANLAR ---
  # Veritabanında bu isimlerle saklanacaklar
  field :start_time, type: DateTime
  field :end_time,   type: DateTime
  field :status,     type: String, default: 'pending' # (örn: pending, approved, completed)

  # --- İLİŞKİ ---
  # Bu vardiyanın bir sahibinin (User) olması zorunlu
  belongs_to :user

  # --- VALİDASYONLAR (KIRMIZI ÇIKTILARIN SEBEBİ) ---

  # 1. Temel varlık kontrolleri
  validates :start_time, presence: { message: "Başlangıç saati boş bırakılamaz" }
  validates :end_time, presence: { message: "Bitiş saati boş bırakılamaz" }
  validates :user, presence: true

  # 2. Özel (Custom) validasyonlar
  # Bu metotlar aşağıda 'private' içinde tanımlandı
  validate :end_time_must_be_after_start_time
  validate :no_overlapping_shifts_for_user

  private

  # 422 Testi #1: Bitiş saati başlangıçtan önce olamaz
  def end_time_must_be_after_start_time
    # Sadece iki alan da doluysa bu kontrolü yap
    if start_time.present? && end_time.present? && end_time <= start_time
      # Hata 'errors' listesine eklenir
      errors.add(:end_time, "başlangıç saatinden sonra olmalıdır")
    end
  end

  # 422 Testi #2: Vardiyalar çakışamaz
  def no_overlapping_shifts_for_user
    # Gerekli alanlar boşsa bu kontrolü atla (yukarıdaki 'presence' validasyonu yakalar)
    return if user.nil? || start_time.nil? || end_time.nil?

    # Mongoid Sorgu Söz Dizimi:
    # Bu kullanıcı için çakışan başka bir vardiya olup olmadığını kontrol et
    overlapping = user.shifts
                      .where(id: { '$ne': id }) # Kendisi hariç ($ne = not equal)
                      .where(
                        :start_time.lt => end_time, # (Diğer vardiyanın başlangıcı < Bu vardiyanın bitişi)
                        :end_time.gt   => start_time  # VE (Diğer vardiyanın bitişi > Bu vardiyanın başlangıcı)
                      )

    # Eğer 'overlapping' sorgusu 1 tane bile sonuç bulursa:
    if overlapping.exists?
      errors.add(:base, "Bu kullanıcı için belirtilen saat aralığında zaten bir vardiya mevcut (çakışma var)")
    end
  end
end