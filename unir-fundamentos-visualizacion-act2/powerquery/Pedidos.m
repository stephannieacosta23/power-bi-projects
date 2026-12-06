// Consulta "Pedidos" (Home > Transform data > Advanced Editor). Cambiar la ruta del archivo.
let
    Origen = Excel.Workbook(File.Contents("C:\RUTA\datos\pedidos_2023_distribuciones_alborada.xlsx"), null, true),
    Hoja = Origen{[Item="Hoja1",Kind="Sheet"]}[Data],
    Encabezados = Table.PromoteHeaders(Hoja, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Encabezados,{
        {"id_pedido", type text}, {"fecha_pedido", type date}, {"cliente", type text},
        {"tipo_cliente", type text}, {"provincia", type text}, {"canal_venta", type text},
        {"producto", type text}, {"categoría", type text}, {"unidades", Int64.Type},
        {"precio_unitario", type number}, {"total", type number}, {"estado_entrega", type text},
        {"entregado_a_tiempo", type text}, {"tiempo_entrega_días", type number}, {"agente", type text},
        {"horas_formación", type number}, {"método_pago", type text}, {"satisfacción_cliente", Int64.Type}}),
    // 1 = entregado a tiempo, 0 = entregado con retraso, null = pendiente (no entra en el cálculo)
    FlagATiempo = Table.AddColumn(Tipos, "a_tiempo_flag",
        each if [estado_entrega] = "Entregado" then (if [entregado_a_tiempo] = "Sí" then 1 else 0) else null, Int64.Type),
    // 1 = pedido atendido por agente con 12 h o más de formación
    FlagFormado = Table.AddColumn(FlagATiempo, "agente_formado_flag",
        each if [horas_formación] >= 12 then 1 else 0, Int64.Type)
in
    FlagFormado
