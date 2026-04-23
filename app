import gi
gi.require_version('Gtk', '4.0')
gi.require_version('Adw', '1')
from gi.repository import Gtk, Adw

class VentanaPrincipal(Adw.ApplicationWindow):
    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.set_title("Mi Primera App GNOME")
        self.set_default_size(400, 300)
        self.contador = 0
        caja = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=16)
        caja.set_margin_top(32)
        caja.set_margin_bottom(32)
        caja.set_margin_start(32)
        caja.set_margin_end(32)
        self.etiqueta = Gtk.Label(label="Hola, GNOME con GTK4!")
        self.etiqueta.add_css_class("title-2")
        self.contador_label = Gtk.Label(label="Clics: 0")
        self.contador_label.add_css_class("body")
        btn_sumar = Gtk.Button(label="Sumar")
        btn_sumar.add_css_class("suggested-action")
        btn_sumar.connect("clicked", self.sumar)
        btn_restar = Gtk.Button(label="Restar")
        btn_restar.add_css_class("destructive-action")
        btn_restar.connect("clicked", self.restar)
        btn_reset = Gtk.Button(label="Reiniciar")
        btn_reset.connect("clicked", self.reiniciar)
        btn_multiplicar = Gtk.Button(label="Multiplicar x2")
        btn_multiplicar.add_css_class("suggested-action")
        btn_multiplicar.connect("clicked", self.multiplicar_x2)
        caja.append(self.etiqueta)
        caja.append(self.contador_label)
        caja.append(btn_sumar)
        caja.append(btn_restar)
        caja.append(btn_reset)
        caja.append(btn_multiplicar)
        self.set_content(caja)

    def sumar(self, boton):
        self.contador += 1
        self.actualizar_label()

    def restar(self, boton):
        self.contador -= 1
        self.actualizar_label()

    def reiniciar(self, boton):
        self.contador = 0
        self.actualizar_label()

    def multiplicar_x2(self, boton):
        self.contador *= 2
        self.actualizar_label()

    def actualizar_label(self):
        self.contador_label.set_text(f"Clics: {self.contador}")

class MiApp(Adw.Application):
    def __init__(self):
        super().__init__(application_id="org.uajs.basicognome")

    def do_activate(self):
        ventana = VentanaPrincipal(application=self)
        ventana.present()

if __name__ == "__main__":
    app = MiApp()
    app.run()
