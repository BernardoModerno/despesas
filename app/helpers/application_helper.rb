module ApplicationHelper
  # Item do menu, destacado quando é a tela atual.
  def item_do_menu(nome, caminho, icone, controlador)
    atual = controller_path == controlador

    tag.li(class: [ "nav-item", ("active" if atual) ]) do
      link_to caminho, class: "nav-link", aria: { current: ("page" if atual) } do
        tag.i(class: "fa-solid fa-#{icone} me-2", aria: { hidden: true }) + tag.span(nome, class: "text-truncate")
      end
    end
  end
end
