const API ="/api/productos"

// GET
async function cargarProductos() {
    const respuesta = await fetch(API)
    const productos = await respuesta.json()

    console.log(respuesta)
    console.log(productos)

    const tabla = document.getElementById("tabla-productos")
    tabla.innerHTML = ""

    for(const producto of productos)
        {
        tabla.innerHTML += `
    
    <tr> 
    <td>${producto.id}</td>
    <td>${producto.nombre}</td>
    <td>${producto.categoria}</td>
    <td>${producto.unidad}</td>
    <td>${producto.precio}</td>
    <td>${producto.stock}</td>   
    <td> <button class="editar"  onclick="editarProducto(${producto.id})">Editar</button>
         <button class="eliminar"  onclick="eliminarProducto(${producto.id})">Eliminar</button></td>
    
    </tr>
    `
        }
}

// Crear un producto (POST)

async function crearProducto(event){
    event.preventDefault()

    console.log("crear")

    const nuevo= {
            campesino_id: Number(document.getElementById("campesino_id").value),
            nombre: document.getElementById("nombre").value,
            categoria: document.getElementById("categoria").value,
            unidad: document.getElementById("unidad").value,
            precio: Number(document.getElementById("precio").value),
            stock: Number(document.getElementById("stock").value)
    }
    console.log(nuevo)

        const respuesta = await fetch (API, {
            method: "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(nuevo)
        })

        const datos = await respuesta.json()

        if (respuesta.ok){
            document.getElementById("mensaje").textContent = "exitoso"
        document.getElementById("form-producto").reset()
        cargarProductos()
    }    else{
        document.getElementById("mensaje").textContent = "error: "
        alert(datos.error)
        
    }   
}    

async function eliminarProducto(id) {
    if (!confirm("¿Estás seguro que deseas borrar este producto? No podrás reestablecerlo luego de borrarlo")) {
    return
}
    await fetch(`${API}/${id}`,{     
        method: "DELETE"

    })
    cargarProductos()
}
async function editarProducto(id) {
    const precio = prompt("¿Cuál es su nuevo precio?")
    const stock = prompt("¿Cuál es la nueva cantidad total del stock?")
    console.log(precio, stock)
    if (precio === null || stock === null){
        return
    }
    const respuesta = await fetch(`${API}/${id}`,{     
        method: "PUT",
        headers: {"Content-Type": "application/json"},
            body: JSON.stringify({ precio: Number(precio), stock: Number(stock) })
    })

    const datos = await respuesta.json()
    if (respuesta.ok) {
       cargarProductos()
}   else {
    alert(datos.error)
}
}
    

document.getElementById("form-producto").addEventListener("submit", crearProducto)
cargarProductos()