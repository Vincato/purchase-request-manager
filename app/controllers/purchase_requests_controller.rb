class PurchaseRequestsController < ApplicationController
  before_action :set_purchase_request, only: [:show, :edit, :update, :destroy, :change_status]

  # GET /purchase_requests
  def index
    @status_filter = params[:statusFilter]
    @department_filter = params[:departmentFilter]

    @status_list = status_list             # => ["draft", "submitted", ...]
    @departments = Department.order(:name)

    @purchase_requests = PurchaseRequest
                           .includes(:department, :currency)
                           .all

    if @status_filter.present?
      # usiamo la chiave dell'enum, es: "draft"
      @purchase_requests = @purchase_requests.where(status: @status_filter)
    end

    if @department_filter.present?
      @purchase_requests = @purchase_requests.where(department_id: @department_filter)
    end
  end

  # GET /purchase_requests/new
  def new
    load_dropdown_data

    @status_list = status_list
    @purchase_request = PurchaseRequest.new(status: :draft) # default
  end

  # POST /purchase_requests
  def create
    load_dropdown_data
    @status_list = status_list

    @purchase_request = PurchaseRequest.new(purchase_request_params)

    @purchase_request.request_code = generate_request_code
    @purchase_request.created_at = Time.current
    @purchase_request.updated_at = Time.current

    if @purchase_request.save
      redirect_to purchase_requests_path, notice: "Purchase request created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotUnique => e
    Rails.logger.error("Error while creating PurchaseRequest, regenerating request_code: #{e.message}")

    @purchase_request.request_code = generate_request_code

    if @purchase_request.save
      redirect_to purchase_requests_path, notice: "Purchase request created successfully."
    else
      Rails.logger.error("Second failure while creating PurchaseRequest")
      flash.now[:alert] = "An error occurred while saving the request. Please try again."
      render :new, status: :unprocessable_entity
    end
  end

  # GET /purchase_requests/:id/edit
  def edit
    if final_status?(@purchase_request.status)
      flash[:alert] = "The request in APPROVED or REJECTED status can no longer be modified."
      redirect_to purchase_request_path(@purchase_request) and return
    end

    load_dropdown_data
    @status_list = allowed_next_statuses(@purchase_request.status) # es: ["draft","submitted"]
  end

  # PATCH/PUT /purchase_requests/:id
  def update
    load_dropdown_data
    @status_list = allowed_next_statuses(@purchase_request.status)

    if @purchase_request.update(editable_params.merge(updated_at: Time.current))
      redirect_to purchase_requests_path, notice: "Purchase request updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  rescue => e
    Rails.logger.error("Unexpected error while editing PurchaseRequest id=#{@purchase_request.id}: #{e.message}")
    redirect_to error_path
  end

  # GET /purchase_requests/:id
  def show
  end

  # DELETE /purchase_requests/:id
  def destroy
    @purchase_request.destroy
    redirect_to purchase_requests_path, notice: "Purchase request deleted."
  end

  # POST /purchase_requests/:id/change_status
  def change_status
    new_status = params[:newStatus] # "draft", "submitted", ...

    unless valid_transition?(@purchase_request.status, new_status)
      flash[:alert] = "Invalid status transition from #{@purchase_request.status} to #{new_status}."
      redirect_to purchase_request_path(@purchase_request) and return
    end

    @purchase_request.update(status: new_status, updated_at: Time.current)

    flash[:alert] = nil
    redirect_to purchase_request_path(@purchase_request)
  end

  private

  def set_purchase_request
    @purchase_request = PurchaseRequest.find(params[:id])
  end

  def purchase_request_params
    params.require(:purchase_request).permit(
      :title,
      :requester_name,
      :department_id,
      :currency_id,
      :amount,
      :status
    )
  end

  def editable_params
    purchase_request_params
  end

  def load_dropdown_data
    @departments = Department.order(:name)
    @currencies  = Currency.order(:code)
  end

  def generate_request_code
    year = Time.current.year

    last_code = PurchaseRequest
                  .where("request_code LIKE ?", "PR-#{year}-%")
                  .order(request_code: :desc)
                  .limit(1)
                  .pluck(:request_code)
                  .first

    next_number = 1

    if last_code.present?
      parts = last_code.split("-")
      if parts.length == 3 && parts[2].to_i > 0
        next_number = parts[2].to_i + 1
      end
    end

    format("PR-%<year>d-%<num>04d", year: year, num: next_number)
  end

  # 👇 ORA usa le chiavi enum, non le stringhe maiuscole
  def status_list
    PurchaseRequest.statuses.keys
    # => ["draft", "submitted", "approved", "rejected"]
  end

  def final_status?(status)
    status == "approved" || status == "rejected"
  end

  def allowed_next_statuses(current_status)
    case current_status
    when "draft"
      %w[draft submitted]
    when "submitted"
      %w[submitted approved rejected]
    when "approved", "rejected"
      [current_status]
    else
      [current_status]
    end
  end

  def valid_transition?(from, to)
    return true if from == to

    case [from, to]
    when ["draft", "submitted"],
         ["submitted", "approved"],
         ["submitted", "rejected"]
      true
    else
      false
    end
  end
end