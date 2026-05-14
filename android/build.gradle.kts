// ================= CONFIGURACIÓN GLOBAL DEL PROYECTO =================

// Definimos los plugins principales del proyecto
plugins {

    // Plugin de Android (NO se ejecuta aquí, solo se declara)
    id("com.android.application") version "8.11.1" apply false

    // Plugin de Kotlin para Android
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false

    // 🔥 IMPORTANTE: Plugin de Google Services (Firebase)
    // Este es el que permite que Firebase funcione en Android
    id("com.google.gms.google-services") version "4.4.2" apply false
}



// ================= REPOSITORIOS =================

allprojects {
    repositories {

        // Repositorio de Google (necesario para Firebase)
        google()

        // Repositorio central de Maven
        mavenCentral()
    }
}



// ================= CONFIGURACIÓN DE BUILD =================

// Definimos nueva carpeta de compilación (más ordenado)
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()

// Aplicamos la nueva ruta de build al proyecto raíz
rootProject.layout.buildDirectory.value(newBuildDir)


// Aplicamos la misma configuración a todos los subproyectos
subprojects {

    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)

    project.layout.buildDirectory.value(newSubprojectBuildDir)
}


// Asegura que el módulo "app" se evalúe primero
subprojects {
    project.evaluationDependsOn(":app")
}



// ================= LIMPIEZA DEL PROYECTO =================

// Tarea para limpiar archivos compilados
tasks.register<Delete>("clean") {

    delete(rootProject.layout.buildDirectory)
}