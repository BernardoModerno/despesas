class CategoriaPolicy < ApplicationPolicy
  def index?
    true
  end

  def create?
    dono?
  end

  def update?
    dono?
  end

  def destroy?
    dono?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.where(usuario: user)
    end
  end

  private

  def dono?
    record.usuario_id == user.id
  end
end
