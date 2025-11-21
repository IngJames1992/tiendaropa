-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 15-11-2025 a las 20:33:37
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tienda_ropa`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descripcion`) VALUES
(1, 'Camisas', 'Camisas para hombre y mujer'),
(2, 'Pantalones', 'Jeans y pantalones casuales'),
(3, 'Chaquetas', 'Abrigos y chaquetas ligeras'),
(4, 'Zapatos', 'Calzado deportivo y casual'),
(5, 'Accesorios', 'Cinturones, bufandas y más'),
(6, 'Vestidos', 'Vestidos casuales y formales'),
(7, 'Deportiva', 'Ropa deportiva unisex'),
(8, 'Formal', 'Ropa elegante para eventos'),
(9, 'Ropa interior', 'Prendas íntimas'),
(10, 'Ofertas', 'Productos en descuento');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `fecha_registro` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nombre`, `apellido`, `correo`, `telefono`, `direccion`, `fecha_registro`) VALUES
(1, 'Laura', 'Gómez', 'laura.gomez@example.com', '3204567890', 'Calle 10 #23-45', '2025-11-15'),
(2, 'Carlos', 'Pérez', 'carlos.perez@example.com', '3125678901', 'Carrera 15 #12-34', '2025-11-15'),
(3, 'Andrea', 'López', 'andrea.lopez@example.com', '3106789012', 'Av. Las Palmas 45', '2025-11-15'),
(4, 'Luis', 'Martínez', 'luis.martinez@example.com', '3137890123', 'Calle 8 #14-22', '2025-11-15'),
(5, 'María', 'Torres', 'maria.torres@example.com', '3158901234', 'Calle 25 #7-11', '2025-11-15'),
(6, 'David', 'Ramírez', 'david.ramirez@example.com', '3119012345', 'Carrera 9 #30-15', '2025-11-15'),
(7, 'Sofía', 'Ruiz', 'sofia.ruiz@example.com', '3201234567', 'Calle 100 #20-05', '2025-11-15'),
(8, 'Juan', 'Castro', 'juan.castro@example.com', '3102345678', 'Carrera 40 #22-55', '2025-11-15'),
(9, 'Natalia', 'García', 'natalia.garcia@example.com', '3153456789', 'Calle 55 #10-40', '2025-11-15'),
(10, 'Felipe', 'Mendoza', 'felipe.mendoza@example.com', '3164567890', 'Carrera 18 #12-90', '2025-11-15');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detallepedido`
--

CREATE TABLE `detallepedido` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL CHECK (`cantidad` > 0),
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) GENERATED ALWAYS AS (`cantidad` * `precio_unitario`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detallepedido`
--

INSERT INTO `detallepedido` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
(1, 1, 1, 1, 45000.00),
(2, 1, 2, 1, 80000.00),
(3, 2, 3, 1, 80000.00),
(4, 3, 4, 1, 95000.00),
(5, 4, 6, 1, 120000.00),
(6, 5, 1, 1, 45000.00),
(7, 5, 5, 1, 55000.00),
(8, 5, 8, 1, 75000.00),
(9, 6, 7, 1, 65000.00),
(10, 7, 3, 1, 120000.00),
(11, 7, 9, 1, 25000.00),
(12, 8, 6, 1, 110000.00),
(13, 9, 10, 1, 35000.00),
(14, 10, 4, 1, 90000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `id_empleado` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `cargo` enum('Administrador','Vendedor','Bodega') NOT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`id_empleado`, `nombre`, `apellido`, `cargo`, `correo`, `telefono`) VALUES
(1, 'Camilo', 'Ruiz', 'Administrador', 'camilo.ruiz@tiendaropa.com', '3102223344'),
(2, 'Mónica', 'García', 'Vendedor', 'monica.garcia@tiendaropa.com', '3204456677'),
(3, 'Andrés', 'Patiño', 'Vendedor', 'andres.patino@tiendaropa.com', '3133344556'),
(4, 'Valentina', 'Suárez', 'Bodega', 'valentina.suarez@tiendaropa.com', '3125566778'),
(5, 'Jorge', 'Martínez', 'Vendedor', 'jorge.martinez@tiendaropa.com', '3156677889'),
(6, 'Diana', 'Rojas', 'Administrador', 'diana.rojas@tiendaropa.com', '3167788990'),
(7, 'Sebastián', 'Muñoz', 'Bodega', 'sebastian.munoz@tiendaropa.com', '3112233445'),
(8, 'Carolina', 'López', 'Vendedor', 'carolina.lopez@tiendaropa.com', '3109988776'),
(9, 'Santiago', 'Ramírez', 'Administrador', 'santiago.ramirez@tiendaropa.com', '3174455667'),
(10, 'Paula', 'Jiménez', 'Bodega', 'paula.jimenez@tiendaropa.com', '3181122334');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `fecha_pedido` datetime DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL CHECK (`total` >= 0),
  `estado` enum('Pendiente','Pagado','Enviado','Entregado','Cancelado') DEFAULT 'Pendiente',
  `id_cliente` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `fecha_pedido`, `total`, `estado`, `id_cliente`, `id_empleado`) VALUES
(1, '2025-11-15 14:32:16', 135000.00, 'Pagado', 1, 2),
(2, '2025-11-15 14:32:16', 80000.00, 'Pendiente', 2, 3),
(3, '2025-11-15 14:32:16', 95000.00, 'Pagado', 3, 5),
(4, '2025-11-15 14:32:16', 120000.00, 'Enviado', 4, 2),
(5, '2025-11-15 14:32:16', 175000.00, 'Pagado', 5, 1),
(6, '2025-11-15 14:32:16', 65000.00, 'Pendiente', 6, 8),
(7, '2025-11-15 14:32:16', 155000.00, 'Entregado', 7, 9),
(8, '2025-11-15 14:32:16', 110000.00, 'Pagado', 8, 4),
(9, '2025-11-15 14:32:16', 35000.00, 'Cancelado', 9, 3),
(10, '2025-11-15 14:32:16', 90000.00, 'Pagado', 10, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL CHECK (`precio` > 0),
  `stock` int(11) NOT NULL CHECK (`stock` >= 0),
  `talla` enum('XS','S','M','L','XL') NOT NULL,
  `color` varchar(50) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `id_proveedor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_producto`, `nombre`, `descripcion`, `precio`, `stock`, `talla`, `color`, `id_categoria`, `id_proveedor`) VALUES
(1, 'Camisa blanca', 'Camisa algodón unisex', 45000.00, 25, 'M', 'Blanco', 1, 1),
(2, 'Jean azul', 'Jean clásico corte recto', 80000.00, 30, 'L', 'Azul', 2, 3),
(3, 'Chaqueta negra', 'Chaqueta impermeable ligera', 120000.00, 15, 'L', 'Negro', 3, 4),
(4, 'Tenis deportivos', 'Tenis livianos para correr', 95000.00, 20, 'M', 'Gris', 4, 5),
(5, 'Cinturón cuero', 'Cinturón de cuero genuino', 55000.00, 18, 'L', 'Marrón', 5, 6),
(6, 'Vestido floral', 'Vestido casual estampado', 110000.00, 12, 'S', 'Rosa', 6, 2),
(7, 'Pantalón deportivo', 'Pantalón cómodo para ejercicio', 65000.00, 25, 'M', 'Negro', 7, 5),
(8, 'Camisa formal', 'Camisa manga larga elegante', 70000.00, 15, 'M', 'Celeste', 8, 6),
(9, 'Boxer algodón', 'Ropa interior masculina', 25000.00, 50, 'L', 'Gris', 9, 9),
(10, 'Blusa en oferta', 'Blusa de mujer con descuento', 35000.00, 22, 'S', 'Beige', 10, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `id_proveedor` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `contacto` varchar(100) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`id_proveedor`, `nombre`, `contacto`, `telefono`, `correo`, `direccion`) VALUES
(1, 'ModaExpress', 'Carolina Díaz', '3205551111', 'contacto@modaexpress.com', 'Calle 22 #10-30'),
(2, 'FashionCo', 'Ricardo López', '3104442222', 'ventas@fashionco.com', 'Carrera 15 #8-90'),
(3, 'RopaMax', 'Santiago Pérez', '3153333333', 'info@ropamax.com', 'Av. Libertador 34'),
(4, 'StyleHouse', 'Andrea Ramírez', '3112224444', 'contact@stylehouse.com', 'Calle 56 #12-15'),
(5, 'DeportivaPro', 'Luis Torres', '3165556666', 'ventas@deportivapro.com', 'Carrera 70 #45-18'),
(6, 'ElegantWear', 'Marta Gómez', '3107778888', 'info@elegantwear.com', 'Calle 100 #25-60'),
(7, 'CasualLife', 'Pedro Suárez', '3149990000', 'contact@casuallife.com', 'Carrera 18 #80-45'),
(8, 'UrbanStyle', 'Camila Rodríguez', '3123335555', 'ventas@urbanstyle.com', 'Av. Norte 50'),
(9, 'ChicZone', 'Laura Vega', '3171112222', 'info@chiczone.com', 'Calle 72 #9-34'),
(10, 'OutletRopa', 'Carlos Ruiz', '3188887777', 'contacto@outletropa.com', 'Carrera 5 #14-80');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `detallepedido`
--
ALTER TABLE `detallepedido`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`id_empleado`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `id_proveedor` (`id_proveedor`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`id_proveedor`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `detallepedido`
--
ALTER TABLE `detallepedido`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `id_proveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detallepedido`
--
ALTER TABLE `detallepedido`
  ADD CONSTRAINT `detallepedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detallepedido_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedor` (`id_proveedor`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
