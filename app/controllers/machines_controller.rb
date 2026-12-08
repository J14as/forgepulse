class MachinesController < ApplicationController
  def index
    @machines = Machine.all
  end

  def new
    @machine = Machine.new
  end 
  def create
    @machine = Machine.new(machine_params)

    if @machine.save
      redirect_to @machine, notice: "Machine was successfully created."
    else
      render :new
    end
  end
  def show
    Rails.logger.info "Turbo Frame: #{request.headers['Turbo-Frame']}"
    @machine = Machine.find(params[:id])
  end

  private

  def machine_params
    params.require(:machine).permit(:name, :serial_number, :status, :location)
  end
end
