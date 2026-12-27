# Olist: анализ бразильского маркетплейса

Учебный проект на открытом датасете
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

## Главный результат

Оценки 1–2 стоят в 9% отзывов при доставке вовремя и в 62% при опоздании. При задержке 4–7 дней
плохих оценок уже 68%. Это связь, а не доказанная причина.

[Читать отчёт с графиками и рекомендациями](docs/04_delivery_delay_reviews_1.md)

![Доля оценок 1–2 по сроку задержки](images/delay_groups.png)

## Занятия

| № | Тема | Ноутбук | Разбор |
|---|------|---------|--------|
| 1 | Знакомство с таблицей `orders`: статус заказа и дата доставки | [ноутбук](notebooks/01_orders_status_delivery.ipynb) | [разбор](docs/01_orders_status_delivery.md) |
| 2 | Опоздания и отзывы: оценки, слова, триграммы | [ноутбук](notebooks/02_delivery_delay_reviews.ipynb) | [разбор](docs/02_delivery_delay_reviews.md) |
| 3 | Популярные и прибыльные категории товаров, принцип Парето | [ноутбук](notebooks/03_marketplace_revenue.ipynb) | [разбор](docs/03_category_profit.md) |
| 4 | Продуктовый анализ на SQL: опоздания, оценки и повторные покупки | [ноутбук](notebooks/04_delivery_delay_reviews_1.ipynb) | [отчёт](docs/04_delivery_delay_reviews_1.md) |

## Запуск

1. Скачайте датасет с Kaggle. Данные в репозиторий не входят.
2. Установите библиотеки: `pip install pandas matplotlib duckdb jupyter`.
3. Положите CSV-файлы в `data/` (так их читает занятие 4).
4. В занятиях 1–3 путь к данным прописан локально, замените его на свой.

## Структура

```
olist/
├── README.md    # описание проекта
├── notebooks/   # ноутбуки
├── docs/        # разборы и отчёты
├── sql/         # SQL-запросы
├── images/      # графики
└── data/        # датасет (не хранится в репозитории)
```

Источник данных: Olist, лицензия CC BY-NC-SA 4.0.
