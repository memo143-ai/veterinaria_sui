# Smart Contract de Veterinaria en Sui (Veterinaria SUI)

Este proyecto es un smart contract desarrollado en el lenguaje Move para la blockchain de Sui. Simula las operaciones de backend para una veterinaria, permitiendo la gestión de productos y la programación de citas de forma descentralizada.

Este proyecto fue desarrollado como parte de los requisitos de una certificación, demostrando el uso de objetos, funciones `entry` y la interacción con tokens SUI en la red.

##  Funcionalidades Principales

El contrato expone una lógica de negocio clara con tres acciones principales:

1.  **Administración:**
    * El desplegador del contrato recibe un objeto `AdminCap` (Capability de Administrador).
    * Solo el poseedor de este `AdminCap` puede llamar a la función `agregar_producto` para crear nuevos artículos para la venta en la veterinaria.

2.  **Compra de Productos:**
    * Cualquier usuario puede llamar a la función `comprar_producto`.
    * El usuario debe proveer el `Producto` que desea comprar y una `Coin<SUI>` con el monto suficiente para cubrir el precio del artículo.
    * Si el pago es correcto, el objeto `Producto` es transferido al comprador y los fondos al beneficiario (la dirección del administrador/veterinaria).

3.  **Agendamiento de Citas:**
    * Cualquier usuario puede llamar a la función `agendar_cita` para reservar un espacio.
    * La reserva requiere un depósito fijo en SUI (actualmente 0.5 SUI) que queda guardado dentro del objeto `Cita`.
    * El usuario recibe un objeto `Cita` como comprobante de su reserva, el cual contiene los detalles de la cita y el balance del depósito.

## ¿Cómo Usarlo?

Para compilar, desplegar e interactuar con este contrato, necesitas tener el [Sui CLI instalado](https://docs.sui.io/guides/developer/getting-started/sui-install) y una billetera con fondos (para Testnet o Mainnet).

### 1. Compilación
Navega a la raíz del proyecto y ejecuta el siguiente comando para compilar los módulos de Move:
```bash
sui move build

2. Despliegue en la Red
# Cambia a la red deseada (ej. testnet)
sui client switch --env testnet

# Publica el contrato
sui client publish --gas <ID_DE_UNA_MONEDA_GAS> --gas-budget 50000000

3. Interacción con el Contrato (Ejemplos de Comandos)
Reemplaza <PACKAGE_ID>, <ADMIN_CAP_ID> y otros placeholders con los valores reales.

Añadir un producto (solo admin):
sui client call --package <PACKAGE_ID> \
  --module veterinaria_sui \
  --function agregar_producto \
  --args <ADMIN_CAP_ID> "Nombre del Producto" "Descripción del producto" 500000000 \
  --gas-budget 20000000

Nota: 500000000 son 0.5 SUI en MISTs.

Comprar un producto (cualquier usuario):
sui client call --package <PACKAGE_ID> \
  --module veterinaria_sui \
  --function comprar_producto \
  --args <PRODUCTO_ID> <COIN_ID_PARA_PAGO> <DIRECCION_BENEFICIARIO> \
  --gas-budget 20000000

Agendar una cita (cualquier usuario):
sui client call --package <PACKAGE_ID> \
  --module veterinaria_sui \
  --function agendar_cita \
  --args "Nombre de la Mascota" 1756857600000 <COIN_ID_PARA_DEPOSITO> 0x6 \
  --gas-budget 30000000
