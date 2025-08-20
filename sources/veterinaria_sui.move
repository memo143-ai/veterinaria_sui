module veterinaria_sui::veterinaria_sui {

    const E_PAGO_INSUFICIENTE: u64 = 1;
    const E_DEPOSITO_INSUFICIENTE: u64 = 2;
    const DEPOSITO_CITA: u64 = 500_000_000; // 0.5 SUI

    public struct AdminCap has key, store {
        id: sui::object::UID
    }

    public struct Producto has key, store {
        id: sui::object::UID,
        nombre: vector<u8>,
        descripcion: vector<u8>,
        precio: u64
    }

    public struct Cita has key, store {
        id: sui::object::UID,
        nombre_paciente: vector<u8>,
        fecha_cita_ms: u64,
        cliente: address,
        deposito: sui::balance::Balance<sui::sui::SUI>
    }

    fun init(ctx: &mut sui::tx_context::TxContext) {
        sui::transfer::public_transfer(AdminCap {
            id: sui::object::new(ctx)
        }, sui::tx_context::sender(ctx))
    }

    public entry fun agregar_producto(
        _: &AdminCap,
        nombre: vector<u8>,
        descripcion: vector<u8>,
        precio: u64,
        ctx: &mut sui::tx_context::TxContext
    ) {
        let producto = Producto {
            id: sui::object::new(ctx),
            nombre,
            descripcion,
            precio
        };
        sui::transfer::public_transfer(producto, sui::tx_context::sender(ctx));
    }

    public entry fun comprar_producto(
        producto: Producto,
        pago: sui::coin::Coin<sui::sui::SUI>,
        beneficiario: address,
        ctx: &mut sui::tx_context::TxContext
    ) {
        assert!(sui::coin::value(&pago) >= producto.precio, E_PAGO_INSUFICIENTE);
        sui::transfer::public_transfer(producto, sui::tx_context::sender(ctx));
        sui::transfer::public_transfer(pago, beneficiario);
    }

    public entry fun agendar_cita(
        nombre_paciente: vector<u8>,
        fecha_cita_ms: u64,
        deposito: sui::coin::Coin<sui::sui::SUI>,
        _clock: &sui::clock::Clock,
        ctx: &mut sui::tx_context::TxContext
    ) {
        assert!(sui::coin::value(&deposito) >= DEPOSITO_CITA, E_DEPOSITO_INSUFICIENTE);
        let cita = Cita {
            id: sui::object::new(ctx),
            nombre_paciente,
            fecha_cita_ms,
            cliente: sui::tx_context::sender(ctx),
            deposito: sui::coin::into_balance(deposito)
        };
        sui::transfer::public_transfer(cita, sui::tx_context::sender(ctx));
    }
}