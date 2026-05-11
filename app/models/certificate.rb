class Certificate < ApplicationRecord
  belongs_to :user
  has_one_attached :file

  validates :name, presence: true
  validate  :file_must_be_attached
  validate  :file_content_type
  validate  :file_size

  ALLOWED_TYPES = %w[application/pdf image/jpeg image/png].freeze
  MAX_SIZE      = 10.megabytes

  private

  def file_must_be_attached
    errors.add(:file, "é obrigatório") unless file.attached?
  end

  def file_content_type
    return unless file.attached?

    unless ALLOWED_TYPES.include?(file.content_type)
      errors.add(:file, "deve ser PDF, JPG ou PNG")
    end
  end

  def file_size
    return unless file.attached?

    if file.blob.byte_size > MAX_SIZE
      errors.add(:file, "deve ter no máximo 10MB")
    end
  end
end
