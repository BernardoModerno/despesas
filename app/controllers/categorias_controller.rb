class CategoriasController < ApplicationController
  before_action :carregar_categoria, only: [ :edit, :update, :destroy ]
  after_action :verify_authorized

  def index
    authorize Categoria
    @categorias = policy_scope(Categoria).order(:tipo, :nome)
  end

  def new
    @categoria = current_usuario.categorias.build(tipo: "saida")
    authorize @categoria
  end

  def create
    @categoria = current_usuario.categorias.build(parametros)
    authorize @categoria

    if @categoria.save
      redirect_to categorias_path, notice: "Categoria criada."
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @categoria.update(parametros)
      redirect_to categorias_path, notice: "Categoria atualizada.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @categoria.destroy!
    redirect_to categorias_path, notice: "Categoria excluída.", status: :see_other
  end

  private

  # Busca só entre as categorias do usuário: a de outra pessoa responde 404.
  def carregar_categoria
    @categoria = policy_scope(Categoria).find(params.expect(:id))
    authorize @categoria
  end

  def parametros
    params.expect(categoria: [ :nome, :tipo ])
  end
end
