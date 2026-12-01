import psycopg
from datetime import datetime

# CONEXION A POSTGRESQL

def conectar():
    try:
        conexion = psycopg.connect(
            dbname="bd_renta_vehiculos",
            user="postgres",
            password="TU_CONTRASEÑA",
            host="localhost",
            port="5432"
        )
        return conexion

    except Exception as error:
        print("Error al conectar con la base de datos:", error)
        return None
    if conexion:
        print ("¡Conexion exitosa!")
        conexion.close()

        definicion_mostrar_vehiculos_disponibles()
    conexion = conectar()
    
    if conexion is None:
        return

    try:
        with conexion.cursor() as cursor:
            

            vehiculos = cursor.fetchall()

            for vehiculo in vehiculos:
                print(vehiculo)

    except Exception as error:
        print("Error:", error)

    finally:
        conexion.close()
    def mostrar_vehiculos_disponibles():

     conectar()

    if conexion is None:

        return

    try:

        with conexion.cursor() as cursor:
            cursor.execute ("""  (id_vehiculo,))

    INSERT INTO reservaciones
    id_reservacion = cursor.fetchone()[0]
    cursor.execute("""

                SELECT precio_diario

                FROM vehiculos

                WHERE id_vehiculo = %s;

            """, (id_vehiculo,))
            resultado = cursor.fetchone()

            if resultado is None:

                raise ValueError("El vehículo no existe.")

            precio = resultado[0]
            cursor.execute("""

                INSERT INTO detalle_reservacion

                (id_reservacion, id_vehiculo, precio_acordado)

                VALUES (%s, %s, %s);

            """, (id_reservacion, id_vehiculo, precio))
           conexion.commit()

        print("¡Reservación registrada correctamente!")

        print("Número de reservación:", id_reservacion)
        except Exception as error:

        conexion.rollback()

        print("Error al registrar la reservación:", error)

    finally:

        conexion.close()

    (id_cliente, fecha_inicio, fecha_devolucion, estado)

    VALUES (%s, %s, %s, 'Pendiente')

    RETURNING id_reservacion;

""", (id_cliente, fecha_inicio, fecha_devolucion))

            cursor.execute("""

                SELECT id_vehiculo, marca, modelo, placas, precio_diario

                FROM vehiculos

                WHERE disponibilidad = 'Disponible'

                ORDER BY marca;

            """)

            vehiculos = cursor.fetchall()

            for vehiculo in vehiculos:

                print(vehiculo)

    except Exception as error:

        print("Error:", error)

    finally:

        conexion.close()   
def mostrar_vehiculos_disponibles():

    conexion = conectar()

    if conexion is None:

        return

    try:

        with conexion.cursor() as cursor:

            cursor.execute("""

                SELECT id_vehiculo, marca, modelo, placas, precio_diario

                FROM vehiculos

                WHERE disponibilidad = 'Disponible'

                ORDER BY marca;

            """)

            vehiculos = cursor.fetchall()

            for vehiculo in vehiculos:

                print(vehiculo)

    except Exception as error:

        print("Error:", error)

    finally:

        conexion.close()
mostrar_vehiculos_disponibles()
def mostrar_catalogo_clientes():

    conexion = conectar()

    if conexion is None:

        return

    try:

        with conexion.cursor() as cursor:

            cursor.execute("""

                SELECT id_cliente, nombre, correo, telefono

                FROM clientes

                ORDER BY nombre;

            """)

            clientes = cursor.fetchall()

            print("\nCATÁLOGO DE CLIENTES")

            for cliente in clientes:

                print(cliente)

    except Exception as error:

        print("Error:", error)

    finally:

        conexion.close()
        mostrar_vehiculos_disponibles()

mostrar_catalogo_clientes()
def registrar_reservacion():




    print ("ENTRE A REGISTRAR RESEVACION")

    conexion = conectar()

    if conexion is None:

        return

    try:

        id_cliente = int(input("ID del cliente: "))

        id_vehiculo = int(input("ID del vehículo: "))

        fecha_inicio = input("Fecha de inicio (AAAA-MM-DD): ")

        fecha_devolucion = input("Fecha de devolución (AAAA-MM-DD): ")

        with conexion.cursor() as cursor:

           
            id_reservacion = cursor.fetchone()[0]

            cursor.execute("""

                SELECT precio_diario

                FROM vehiculos

                WHERE id_vehiculo = %s;

            """, (id_vehiculo,))

            resultado = cursor.fetchone()

            if resultado is None:

                raise ValueError("El vehículo no existe.")

            precio = resultado[0]

            cursor.execute("""

                INSERT INTO detalle_reservacion

                (id_reservacion, id_vehiculo, precio_acordado)

                VALUES (%s, %s, %s);

            """, (id_reservacion, id_vehiculo, precio))

        conexion.commit()

        print("¡Reservación registrada correctamente!")

        print("Número de reservación:", id_reservacion)

    except Exception as error:

        conexion.rollback()

        print("Error al registrar la reservación:", error)

    finally:

        conexion.close()
mostrar_vehiculos_disponibles()
mostrar_catalogo_clientes()
registrar_reservacion()