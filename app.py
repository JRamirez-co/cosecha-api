import sqlite3
from flask import Flask, request, jsonify

app = Flask(__name__)

def conectar():
    con = sqlite3.connect("marketplace.db")
    con.row_factory = sqlite3.Row
    con.execute("PRAGMA foreign_keys = ON")
    return con

@app.get("/")
def inicio():
    return "Hola, Julián"
@app.get("/api/productos")
def listar_productos():
    con = conectar()
    filas = con.execute("SELECT * FROM productos").fetchall()
    con.close()
    return jsonify([dict(fila) for fila in filas])
@app.get("/api/productos/<int:id>")
def ver_producto(id):
    con = conectar()
    fila = con.execute("SELECT * FROM productos WHERE id = ?", (id,)).fetchone()
    con.close()
    if fila is None:
        return jsonify({"error": "Producto no encontrado"}), 404
    return jsonify(dict(fila))

@app.post("/api/productos")
def crear_producto():
    datos = request.get_json()
    con = conectar()
    try:
        cursor = con.execute(
            "INSERT INTO productos (campesino_id, nombre, categoria, unidad, precio, stock)"
            "VALUES (?, ?, ?, ?, ?, ?)",
            (datos["campesino_id"], datos["nombre"], datos["categoria"],
             datos["unidad"], datos["precio"], datos.get("stock", 0)),
        )
        con.commit()
        return jsonify({"id": cursor.lastrowid}), 201
    except KeyError as e:
        return jsonify({"error": f"Falta el dato {e}"}), 400
    except sqlite3.Error as e:
        return jsonify({"error": str(e)}), 400
    finally:
        con.close()
@app.put("/api/productos/<int:id>")
def modificar_producto(id):
    datos = request.get_json()
    con = conectar()
    try:
        cursor = con.execute(
            "UPDATE productos SET precio = ?, stock = ? WHERE id = ?",
            (datos["precio"], datos["stock"], id),
        )
        con.commit()
        if cursor.rowcount == 0:
            return jsonify({"error": "Producto no encontrado"}), 404
        return jsonify({"mensaje": "Producto actualizado"})
    except KeyError as e:
        return jsonify({"error": f"Falta el dato {e}"}), 400
    except sqlite3.Error as e:
        return jsonify({"error": str(e)}), 400
    finally:
        con.close()
@app.delete("/api/productos/<int:id>")
def eliminar_producto(id):
    con = conectar()
    try:
        cursor = con.execute("DELETE FROM productos WHERE id = ?", (id,))
        con.commit()
        if cursor.rowcount == 0:
            return jsonify({"error": "Producto no encontrado"}), 404
        return jsonify({"mensaje": "Producto eliminado"})
    except sqlite3.Error as e:
        return jsonify({"error": str(e)}), 400
    finally:
        con.close()
app.run(debug=True)