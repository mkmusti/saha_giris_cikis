allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // --- NAMESPACE HATASINI ÇÖZEN KISIM ---
    afterEvaluate {
        if (project.hasProperty("android")) {
            val android = project.extensions.findByName("android")
            try {
                // Namespace tanımlanmamışsa otomatik olarak proje grubunu ata
                val getNamespace = android?.javaClass?.getMethod("getNamespace")
                val currentNamespace = getNamespace?.invoke(android)

                if (currentNamespace == null) {
                    val setNamespace = android?.javaClass?.getMethod("setNamespace", String::class.java)
                    setNamespace?.invoke(android, project.group.toString())
                }
            } catch (e: Exception) {
                // Belirli bir metot bulunamazsa veya hata oluşursa sessizce devam et
            }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

