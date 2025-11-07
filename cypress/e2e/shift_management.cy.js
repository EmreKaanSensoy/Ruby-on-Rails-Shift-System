describe('Özellik: Vardiya Yönetimi', () => {
  const newShiftPage = '/dashboard/vardiyalarim/yeni';
  const shiftsDashboard = '/dashboard/vardiyalarim';

  beforeEach(() => {
    // Gerçek TDD sürecinde burada API üzerinden kimlik doğrulama yapılabilir.
    // Şimdilik yalnızca istenen sayfayı ziyaret etmeyi deniyoruz.
    cy.visit(newShiftPage);
  });

  it('Senaryo: Başarılı bir şekilde yeni vardiya oluşturma', () => {
    cy.get('[data-testid="vardiya-baslangic-saati"]').type('2025-12-02T09:00');
    cy.get('[data-testid="vardiya-bitis-saati"]').type('2025-12-02T17:00');
    cy.contains('button', 'Vardiyayı Kaydet').click();

    cy.contains('Vardiya başarıyla oluşturuldu');
    cy.url().should('include', shiftsDashboard);
    cy.contains('02 Aralık 2025, 09:00 - 17:00');
    cy.wait(2000);
  });

  it('Senaryo: Bitiş saati başlangıç saatinden önce olduğunda hata alma', () => {
    cy.get('[data-testid="vardiya-baslangic-saati"]').type('2025-12-01T17:00');
    cy.get('[data-testid="vardiya-bitis-saati"]').type('2025-12-01T09:00');
    cy.contains('button', 'Vardiyayı Kaydet').click();

    cy.contains('Bitiş saati başlangıç saatinden sonra olmalıdır');
    cy.url().should('include', newShiftPage);
    cy.wait(2000);
  });
});

