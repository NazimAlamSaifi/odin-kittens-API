class KittensController < ApplicationController
  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html
      format.json { render json: @kittens } 
    end
  end

  def show
    @kitten = Kitten.find(params[:id])

    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def edit
    @kitten = Kitten.find(params[:id])
  end

  def create
    @kitten = Kitten.new(kitten_params)
    
    if @kitten.savee
      redirect_to @kitten, notice: 'YAY! A new kitten was successfully added!'
    else
      flash.now[:alert] = 'Silly goose! You messed up the paperwork. Try again!'
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @kitten = Kitten.find(params[:id])
    
    if @kitten.update(kitten_params)
      redirect_to @kitten, notice: 'Woohoo! You fixed the kitten details!'
    else
      flash.now[:alert] = 'Oops! You colored outside the lines. Try again!'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @kitten = Kitten.find(params[:id])
    @kitten.destroy
    redirect_to kittens_url, notice: 'Kitten was successfully deleted.'
  end

  private

  # Only allow a list of trusted parameters through.
  def kitten_params
    params.require(:kitten).permit(:name, :age, :cuteness, :softness)
  end
end
