class CertificatesController < ApplicationController
  before_action :set_certificate, only: %i[show update destroy]

  # GET /certificates
  def index
    certificates = current_user.certificates.includes(file_attachment: :blob).order(created_at: :desc)
    render json: certificates.map { |c| serialize(c) }, status: :ok
  end

  # GET /certificates/:id
  def show
    render json: serialize(@certificate), status: :ok
  end

  # POST /certificates
  def create
    certificate = current_user.certificates.build(create_params)

    if certificate.save
      render json: serialize(certificate), status: :created
    else
      render json: { errors: certificate.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH /certificates/:id
  def update
    if @certificate.update(update_params)
      render json: serialize(@certificate), status: :ok
    else
      render json: { errors: @certificate.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /certificates/:id
  def destroy
    @certificate.destroy
    render json: { message: "Certificado removido com sucesso." }, status: :ok
  end

  private

  def set_certificate
    @certificate = current_user.certificates.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Certificado não encontrado." }, status: :not_found
  end

  # Apenas name e file no create
  def create_params
    params.permit(:name, :description, :file)
  end

  # Update permite somente name e description — arquivo não pode ser trocado
  def update_params
    params.permit(:name, :description)
  end

  def serialize(certificate)
    {
      id:          certificate.id,
      name:        certificate.name,
      description: certificate.description,
      file:        certificate.file.attached? ? {
        filename:     certificate.file.filename.to_s,
        content_type: certificate.file.content_type,
        size:         certificate.file.blob.byte_size,
        url:          url_for(certificate.file)
      } : nil,
      created_at:  certificate.created_at,
      updated_at:  certificate.updated_at
    }
  end
end
