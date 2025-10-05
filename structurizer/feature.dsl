workspace {

    model {
        // Пользователь
        user = person "Пользователь" {
            description "Пользователь системы"
        }

        // Системы
        systemA = softwareSystem "Система A" {
            description "Первый программный продукт"

            webAppA = container "Веб-приложение A" {
                description "Фронтенд для взаимодействия с пользователем"
                technology "React"
            }

            serviceA1 = container "Сервис A1" {
                description "Сервис обработки данных"
                technology "Java Spring Boot"
            }

            serviceA2 = container "Сервис A2" {
                description "Сервис хранения и поиска информации"
                technology "Node.js"
            }

            databaseA = container "База данных A" {
                description "Хранение данных системы A"
                technology "PostgreSQL"
            }

            // Взаимодействия между контейнерами
            webAppA -> serviceA1 "Вызывает для обработки данных"
            webAppA -> serviceA2 "Запрашивает информацию"
            serviceA1 -> databaseA "Сохраняет данные"
            serviceA2 -> databaseA "Читает данные"
        }

        systemB = softwareSystem "Система B" {
            description "Второй программный продукт"

            webAppB = container "Веб-приложение B" {
                description "Фронтенд для пользователя"
                technology "Angular"
            }

            serviceB1 = container "Сервис B1" {
                description "Обработка транзакций"
                technology "Java Spring Boot"
            }

            serviceB2 = container "Сервис B2" {
                description "Сервис аналитики"
                technology "Python Flask"
            }

            databaseB = container "База данных B" {
                description "Хранение данных системы B"
                technology "MySQL"
            }

            // Взаимодействия между контейнерами
            webAppB -> serviceB1 "Отправляет транзакции"
            webAppB -> serviceB2 "Запрашивает аналитику"
            serviceB1 -> databaseB "Сохраняет транзакции"
            serviceB2 -> databaseB "Читает аналитические данные"
        }

        // Взаимодействия пользователя с системами
        user -> webAppA "Использует для X"
        user -> webAppB "Использует для Y"

        // Взаимодействие между системами
        serviceA2 -> serviceB2 "Отправляет данные для аналитики"
    }

    views {
        systemContext systemA {
            include *
            autolayout lr
            title "System Context - Система A"
        }

        container systemA {
            include *
            autolayout lr
            title "Container - Система A"
        }

        systemContext systemB {
            include *
            autolayout lr
            title "System Context - Система B"
        }

        container systemB {
            include *
            autolayout lr
            title "Container - Система B"
        }

         dynamic systemA {
            title "какое-то действие"
            1.1: webAppA -> serviceA1 "Вызывает для обработки данных"
            1.2: webAppA -> serviceA2 "Запрашивает информацию"
            2.1: serviceA1 -> databaseA "Сохраняет данные"
            2.2: serviceA2 -> databaseA "Читает данные"
         }


        theme default
    }

}
