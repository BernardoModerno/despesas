class LancamentosController < ApplicationController
  before_action :carregar_lancamento, only: [ :edit, :update, :destroy ]
  before_action :carregar_categorias, only: [ :new, :create, :edit, :update ]

  def index
    authorize Lancamento
    @filtro = FiltroDeLancamentos.new(**params.permit(:mes, :de, :ate, :tipo).to_h.symbolize_keys)
    @filtro.validate
    filtrados = LancamentosFiltradosQuery.new(policy_scope(Lancamento), @filtro).call
    @lancamentos = filtrados.includes(:categoria).order(data: :desc, id: :desc)
    @saldo = SaldoReport.new(filtrados).saldo if @filtro.ativo?
    @meses = meses_do_filtro
  end

  def new
    @lancamento = current_usuario.lancamentos.build(data: Date.current)
    authorize @lancamento
  end

  def create
    @lancamento = current_usuario.lancamentos.build(parametros)
    authorize @lancamento

    if @lancamento.save
      redirect_to lancamentos_path, notice: "Lançamento criado."
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @lancamento.update(parametros)
      redirect_to lancamentos_path, notice: "Lançamento atualizado.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @lancamento.destroy!
    redirect_to lancamentos_path, notice: "Lançamento excluído.", status: :see_other
  end

  private

  # Busca só entre os lançamentos do usuário: o de outra pessoa responde 404.
  def carregar_lancamento
    @lancamento = policy_scope(Lancamento).find(params.expect(:id))
    authorize @lancamento
  end

  # Os meses com lançamentos e o escolhido, do mais novo ao mais antigo.
  def meses_do_filtro
    meses = MesesComLancamentosQuery.new(policy_scope(Lancamento)).call
    (meses | [ @filtro.mes ].compact).sort.reverse
  end

  def carregar_categorias
    @categorias = policy_scope(Categoria).order(:tipo, :nome)
  end

  def parametros
    params.expect(lancamento: [ :descricao, :valor, :data, :categoria_id ])
  end
end
