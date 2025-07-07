class AdminriesController < ApplicationController
  before_action :set_adminry, only: %i[ show edit update destroy ]

  # GET /adminries or /adminries.json
  def index
    @adminries = Adminry.all
  end

  # GET /adminries/1 or /adminries/1.json
  def show
  end

  # GET /adminries/new
  def new
    @adminry = Adminry.new
  end

  # GET /adminries/1/edit
  def edit
  end

  # POST /adminries or /adminries.json
  def create
    @adminry = Adminry.new(adminry_params)

    respond_to do |format|
      if @adminry.save
        format.html { redirect_to @adminry, notice: "Adminry was successfully created." }
        format.json { render :show, status: :created, location: @adminry }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @adminry.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /adminries/1 or /adminries/1.json
  def update
    respond_to do |format|
      if @adminry.update(adminry_params)
        format.html { redirect_to @adminry, notice: "Adminry was successfully updated." }
        format.json { render :show, status: :ok, location: @adminry }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @adminry.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /adminries/1 or /adminries/1.json
  def destroy
    @adminry.destroy!

    respond_to do |format|
      format.html { redirect_to adminries_path, status: :see_other, notice: "Adminry was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_adminry
      @adminry = Adminry.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def adminry_params
      params.expect(adminry: [ :name, :description ])
    end
end
