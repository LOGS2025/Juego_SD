extends Control

@onready var tlacuache_1: MeshInstance3D = $SubViewportContainer/SubViewport/MeshInstance3D
@onready var panel_nombre: Panel = $PanelNombre
@onready var input_nombre: LineEdit = $PanelNombre/LineEdit
@onready var btn_tlacuache_1: Button = $BtnTlacuache1

var velocidad_giro: float = 0.8
var escala_normal: Vector3 = Vector3(1.0, 1.0, 1.0)
var escala_hover: Vector3 = Vector3(1.15, 1.15, 1.15)
var escala_objetivo: Vector3 = escala_normal

# Variables de selección y hover
var seleccionado: bool = false
var hover_activo: bool = false
var posicion_centro: Vector3 = Vector3(0.0, 0.0, 0.5)

# Ajusta estos grados hasta que mire exactamente de frente (prueba 90, -90 o 180)
var angulo_frente: float = deg_to_rad(280.0)

func _process(delta: float) -> void:
	if not tlacuache_1:
		return

	if not seleccionado:
		if hover_activo:
			# Solo gira si el cursor está encima
			tlacuache_1.rotate_y(velocidad_giro * delta)
		else:
			# Si no hay cursor encima, se queda mirando de frente
			tlacuache_1.rotation.y = lerp_angle(tlacuache_1.rotation.y, angulo_frente, 5.0 * delta)
			
		tlacuache_1.scale = tlacuache_1.scale.lerp(escala_objetivo, 10.0 * delta)
	else:
		tlacuache_1.position = tlacuache_1.position.lerp(posicion_centro, 5.0 * delta)
		tlacuache_1.rotation.y = lerp_angle(tlacuache_1.rotation.y, angulo_frente, 5.0 * delta)
		tlacuache_1.scale = tlacuache_1.scale.lerp(escala_hover, 5.0 * delta)

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/menu.tscn")

func _on_btn_tlacuache_1_pressed() -> void:
	seleccionado = true
	Global.personaje_elegido = "Tlacuache_1"
	btn_tlacuache_1.visible = false
	panel_nombre.visible = true
	input_nombre.grab_focus()

func _on_btn_tlacuache_1_mouse_entered() -> void:
	if not seleccionado:
		hover_activo = true
		escala_objetivo = escala_hover

func _on_btn_tlacuache_1_mouse_exited() -> void:
	if not seleccionado:
		hover_activo = false
		escala_objetivo = escala_normal

func _on_btn_confirmar_pressed() -> void:
	var texto = input_nombre.text.strip_edges()
	if texto != "":
		Global.nombre_jugador = texto
		print("Jugador: ", Global.nombre_jugador, " | Personaje: ", Global.personaje_elegido)
		# Proxima escena
		# get_tree().change_scene_to_file("res://Escenas/nivel_1.tscn")
