// Registre aqui os controllers do Stimulus:
// application.register("nome", NomeController)
import { Application } from "@hotwired/stimulus"
import DataController from "./data_controller"
import GraficoController from "./grafico_controller"
import MoedaController from "./moeda_controller"
import SelecaoController from "./selecao_controller"

const application = Application.start()
window.Stimulus = application

application.register("data", DataController)
application.register("grafico", GraficoController)
application.register("moeda", MoedaController)
application.register("selecao", SelecaoController)
