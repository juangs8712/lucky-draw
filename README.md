# LuckyDraw

## Para cambiar el nombre de la aplicacion ##
- Instalar el paquete: `change_app_package_name` en las dependencias de desarrollo.
```
dart run change_app_package_name:main com.lucky.draw.random
```

## Para Cambiar el icono de la aplicación ##
- Instalar el paquete [icons_launcher](https://pub.dev/packages/icons_launcher/example) en las dependencias de desarrollo.
```yaml
icons_launcher:
  image_path: 'assets/icon.png'
  platforms:
    android:
      enable: true
    ios:
      enable: true
```

- Ejecutar el comando: `dart run icons_launcher:create`

## Configurar el Splash Screen y el color de fondo ##
- Instalar el paquete `flutter_native_splash: ^2.3.0`. Este si se instala en las dependencias del proyecto.
- Ejecutar el comando `dart run flutter_native_splash:create`

## Para cambiar el nombre de la aplicación que se muestra al usuario ##
- Instalar el paquete `rename_app` en la dependencias de desarrollo
- Ejecutar el siguiente comando: 
```sh
dart run rename_app:main all="LuckyDraw"
```
- Con este paquete se puede configurar incluso un nombre diferente para cada plataforma. [Para más detalle ver documentación en pub.dev](https://pub.dev/packages/rename_app)

### Con el comando anterior no es necesario hacer lo siguiente, ya que este seria la forma manual de hacerlo ###
- Modificar los archivos de configuración específicos de cada plataforma.
  - Para Android, modificar el archivo AndroidManifest.xml que se encuentra en la ruta `android/app/src/main/AndroidManifest.xml`. Buscar la etiqueta <application> y cambiar el atributo android:label al nombre que desees.
  ```xml
  <application
        android:name="io.flutter.app.FlutterApplication"
        android:label="LuckyDraw"
        android:icon="@mipmap/ic_launcher">
  ```
  - Para iOS, modificar el archivo `Info.plist` que se encuentra en la ruta `ios/Runner/Info.plist`. Buscar la clave `CFBundleName` y cambiar su valor al nombre deseado:
  ```
  <key>CFBundleName</key>
  <string>Nombre de la App</string>
  ```

---
### Crear una llave para firmar la aplicacion. ###
- [Guia oficial para firmar la app](https://docs.flutter.dev/deployment/android)

