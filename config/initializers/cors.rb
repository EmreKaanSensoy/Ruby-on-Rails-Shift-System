# config/initializers/cors.rb

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # origins '*' tüm kaynaklara (Postman, web tarayıcıları vb.) izin verir.
    # Geliştirme (development) için bu uygundur.
    origins '*' 

    resource '*',
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head],

      # Bu satır çok önemli!
      # Postman'in 'Authorization' başlığını (JWT token) görebilmesi
      # ve okuyabilmesi için bu gereklidir.
      expose: ['Authorization'] 
  end
end