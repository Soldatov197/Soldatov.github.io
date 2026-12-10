workspace "CRM фитнес-клуба" "Задание 2. C4 Container Diagram" {
    model {
        client = person "Клиент" "Записывается на занятия и оплачивает абонемент."
        admin = person "Администратор" "Ведет клиентов, расписание и посещения."
        payment = softwareSystem "Платежный сервис" "Внешний провайдер приема платежей." {
            tags "External"
        }
        provider = softwareSystem "SMS/email-провайдер" "Внешняя доставка сообщений клиентам." {
            tags "External"
        }
        crm = softwareSystem "CRM фитнес-клуба" "Управляет занятиями, клиентами и абонементами." {
            web = container "Web-приложение администратора" "Управление клиентами, расписанием и посещениями." "React / TypeScript"
            mobile = container "Мобильное приложение клиента" "Просмотр расписания, запись и оплата абонемента." "Flutter / Dart"
            api = container "Backend API" "Правила записи, учет абонементов и обработка платежей." "Java / Spring Boot"
            db = container "База данных CRM" "Клиенты, абонементы, занятия, записи и посещения." "PostgreSQL" {
                tags "Database"
            }
            notify = container "Сервис уведомлений" "Независимо развертываемый сервис напоминаний и подтверждений записи." "Java / Spring Boot"
        }
        client -> mobile "Просматривает расписание, записывается и оплачивает"
        admin -> web "Ведет клиентов, занятия и посещения"
        web -> api "Управляет данными клуба" "HTTPS / JSON"
        mobile -> api "Запрашивает расписание, создает запись и платеж" "HTTPS / JSON"
        api -> db "Читает и сохраняет данные CRM" "SQL / TLS"
        api -> notify "Передает подтверждения записи и напоминания" "HTTPS / JSON"
        api -> payment "Создает платеж и проверяет его статус" "HTTPS / JSON"
        notify -> provider "Передает сообщения для доставки" "HTTPS / JSON"
    }
    views {
        container crm "FitnessContainers" {
            include *
            autoLayout tb
            title "Задание 2. CRM фитнес-клуба — C4 Container Diagram (L2)"
            description "Область: CRM фитнес-клуба. Технологии выбраны как учебное допущение. Backend и сервис уведомлений развертываются отдельно."
        }
        styles {
            element "Element" {
                shape RoundedBox
                color #ffffff
                background #438dd5
                fontSize 24
            }
            element "Person" {
                shape Person
                background #08427b
            }
            element "External" {
                background #777777
            }
            element "Database" {
                shape Cylinder
            }
            relationship "Relationship" {
                color #444444
                fontSize 22
            }
        }
    }
}
