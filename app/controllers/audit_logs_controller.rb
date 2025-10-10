class AuditLogsController < ApplicationController
  before_action :audit_log, only: [ :show ]
  before_action :get_audit_log_by_entity, only: [ :search_by_entity ]

  # GET /audit_logs or /audit_logs.json
  def index
    @audit_logs = AuditLog.all
    render json: @audit_logs
  end

  # GET /audit_logs/1 or /audit_logs/1.json
  def show
    return render json: @audit_log if @audit_log.present?

    render json: record_not_found, status: :not_found
  end

  def search_by_entity


    return render json: @audit_log_by_entity if @audit_log_by_entity.present?

    return render json: { message: "Debes pasar por parámetro el tipo de entidad" } if params[:entity_type].blank?
    return render json: { message: "Debes pasar por parámetro el id de la entidad" } if params[:entity_id].blank?

    render json: record_not_found, status: :not_found
  end

  # POST /audit_logs or /audit_logs.json
  def create
    @audit_log = AuditLog.new(audit_log_params)

    if @audit_log&.save
      render json: {
        success: true,
        audit: @audit_log
      }, status: :created
    else
      render json: {
        success: false,
        audit: @audit_log
      }, status: :unprocessable_entity
    end

  rescue StandardError => error
    render json: {
      success: false,
      error: error.message
    }, status: :unprocessable_entity
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def audit_log
      @audit_log = AuditLog.find(params[:id])
    rescue Mongoid::Errors::DocumentNotFound
      @audit_log = nil
    end

    def get_audit_log_by_entity
      @audit_log_by_entity = AuditLog.all.where(
        entity_type: params[:entity_type],
        entity_id: params[:entity_id]) if params[:entity_type].present? && params[:entity_id].present?

    rescue StandardError
      @audit_log_by_entity = nil
    end

    def record_not_found
      { message: "Auditoria no encontrada" }
    end

    # Only allow a list of trusted parameters through.
    def audit_log_params
      params.permit(:entity_type, :entity_id, :action_type_cd, :details)
    end
end
