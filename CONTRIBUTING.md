# Desarrollo

## Herramientas

- Xcode y el toolchain de Swift compatible con el proyecto.
- Swift 6.2 o posterior para resolver el paquete SwiftPM.
- La extensión oficial Swift para VS Code y `xcode-build-server` para SourceKit-LSP.
- `swift-format` para formato consistente, usando la configuración del repositorio.
- SwiftLint para detectar problemas comunes de estilo y mantenibilidad.

Instala las herramientas de calidad con Homebrew si aún no están disponibles:

```sh
brew install swift-format swiftlint xcode-build-server
```

Para habilitar navegación y diagnósticos de SourceKit-LSP en un proyecto Xcode sin `Package.swift`:

```sh
xcode-build-server config -project TaskFlow.xcodeproj -scheme TaskFlow
```

Este comando genera `buildServer.json` con rutas locales; el archivo se ignora en Git. En este repositorio, usa el target SwiftPM y no generes ese archivo: SourceKit-LSP debe usar un solo sistema de compilación para obtener sus opciones.

`Package.swift` expone el código de la app como una biblioteca SwiftPM para la indexación de SourceKit-LSP. Excluye el punto de entrada de la app; el destino Xcode sigue siendo la forma de compilar y ejecutar la app iOS.

La configuración de VS Code usa `/usr/bin` para que Swift y SourceKit-LSP provengan del toolchain seleccionado en Xcode y no de una versión de Swiftly incompatible con el SDK.

## Verificaciones

Desde la raíz del repositorio:

```sh
swift-format lint --recursive TaskFlow TaskFlowTests TaskFlowUITests
swiftlint lint
```

Para aplicar el formato de forma explícita, revisa el diff después:

```sh
swift-format format --in-place --recursive TaskFlow TaskFlowTests TaskFlowUITests
```

Ejecuta las pruebas desde Xcode o con `xcodebuild test` usando un simulador iOS instalado.

## Criterios de ingeniería

- Sigue las [Swift API Design Guidelines](https://www.swift.org/documentation/api-design-guidelines/) y mantén los cambios acotados.
- Conserva el aislamiento de actores y usa concurrencia estructurada para trabajo asíncrono.
- En SwiftUI, expresa la propiedad del estado de forma explícita y añade identificadores de accesibilidad a controles interactivos.
- Añade pruebas enfocadas para cambios de comportamiento y valida los cambios con el destino de Xcode correspondiente.
