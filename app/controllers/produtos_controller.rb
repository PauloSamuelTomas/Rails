class ProdutosController < ApplicationController
  before_action :set_produto, only:[:show, :edit, :update, :destroy]
  def index
    @produtos = Produto.all
  end

  def show
  end

  def new
    @produto = Produto.new
  end

  def create
    @produto = Produto.new(produto_params)
    if @produto.save
      redirect_to produtos_url, notice: 'Produto criado com sucesso'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @produto.update(produto_params)
      redirect_to produtos_url(@produto), notice: 'Produto alterado com sucesso'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    if @produto.destroy
      redirect_to produtos_url, notice: 'Produto eliminado com sucesso'
    else
      redirect_to @produto, alert: 'Não foi possivel eliminar o produto'
    end
    
  end

  private
  def produto_params
    params.require(:produto).permit(:nome, :preco, :quantidade)
  end

  def set_produto
    @produto =  Produto.find(params[:id])
  end
end
