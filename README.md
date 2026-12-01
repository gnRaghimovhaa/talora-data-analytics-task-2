# SQL ilə KPI Təhlili

## Layihə haqqında

Bu layihə Talora Data Analytics Internship proqramının 2-ci tapşırığı çərçivəsində hazırlanmışdır.

---

## Layihənin Məqsədi

Layihənin məqsədi sintetik müraciət məlumatları üzərində SQL sorğularından istifadə edərək əsas performans göstəricilərini (KPI) hesablamaq və nəticələri yoxlamaqdır.

---

## Həll edilən problem-KPI hesablanmalari

- Sintetik müraciət məlumatları əsasında SQL vasitəsilə əsas KPI-ların hesablanması və nəticələrin düzgünlüyünün yoxlanılması

- Hazırlanmış sintetik məlumat əsasında:

        - Ümumi müraciət sayı müəyyən edildi.

        - Qəbul edilmiş müraciətlərin sayı hesablandi.

        - Qəbul faizi (Approval Rate) hesablanaraq müraciətlərin neçə faizinin uğurlu olduğu göstərildi.

-  Müraciətlərin vəziyyətlər üzrə paylanması göstərildi.

        - **Biznes mənası:** Müraciətlərin hansı mərhələdə olduğunu və qəbul/redd nisbətini izləməyə imkan verir.

        -SQL nəticəsində approved:33, pending:33, rejected:34 çap olundu. 

- Müraciətlərin orta qiymətləndirmə səviyyəsini ölçüldü

        -**Biznes mənası:** Bu göstərici müraciətlərin ümumi keyfiyyət səviyyəsini qiymətləndirməyə kömək edir.

        - SQL nəticəsində orta bal 49.5 bal çap olundu.

-Ümumi müraciətlər arasında rədd edilmiş müraciətlərin faizini hesablandi.

        -**Biznes mənası:**  Bu göstərici müraciətlərin neçə faizinin uğursuz nəticələndiyini göstərir və seçim prosesində rədd səviyyəsini analiz etməyə kömək edir. 

        - SQL nəticəsində rədd edilmiş müraciətlər 34 , 34 faiz çap olundu.

- Müraciətlər arasında əldə edilmiş ən yüksək bal müəyyən edildi.

        - **Biznes mənası:** Bu göstərici ən yüksək qiymətləndirilmiş müraciəti və maksimum nəticə səviyyəsini göstərməyə kömək edir.

        - SQL nəticəsində ən yüksək bal 99 bal çap olundu.

---

## SQL Sorğuları

Əsas KPI-ların hesablanması üçün SQL sorğularından istifadə edilmişdir. Əsas SQL sorğuları `data/queries.sql` faylında saxlanılmışdır.

---
## Test və Yoxlama

Layihədə SQL sorğularının düzgün işləməsini yoxlamaq üçün aşağıdakı testlər həyata keçirilmişdir.

### 1. Approval Rate hesablamasının yoxlanılması

Qəbul edilmiş müraciətlərin ümumi müraciətlərə nisbəti hesablanaraq nəticənin düzgünlüyü yoxlanılmışdır.

- `Approved` statuslu müraciətlərin sayı ümumi müraciət sayına bölünmüşdür.

### 2. Boş cədvəldə sıfıra bölünmə testinin yoxlanılması

Müraciət olmayan boş cədvəl yaradılaraq faiz hesablamasında sıfıra bölünmə problemi yoxlanılmışdır.

- `NULLIF()` funksiyasından istifadə edilərək sıfıra bölünmənin qarşısı alınmışdır.

### 3. SQL nəticələrinin Google Sheets ilə uyğunluğunun yoxlanılması

KPI nəticələri Google Sheets-də ayrıca hesablanaraq SQL nəticələri ilə müqayisə edilmişdir.

Yoxlanılan göstəricilər:
- Ümumi müraciət sayı
- Approved müraciət sayı
- Pending müraciət sayı
- Rejected müraciət sayı
- Approval Rate (%)
- Orta score göstəricisi

Nəticə: - SQL və Google Sheets hesablamaları uyğun nəticələr göstərmişdir.

---

## İstifadəçi

Bu layihə HR komandaları, biznes analitikləri və məlumat analitikası ilə məşğul olan şəxslər üçün nəzərdə tutulmuş nümunə layihədir.

---


## Məlumat dəsti

Layihədə yalnız sintetik məlumatlardan istifadə olunmuşdur.

Əsas cədvəl:

- `applications`

İstifadə olunan sütunlar:

- `application_id`
- `created_at`
- `status`
- `score`

---

## Hesablanan KPI-lar

Bu layihədə aşağıdakı KPI-lar hesablanır:

- Ümumi müraciət sayı
- Qəbul olunan müraciət sayı
- Rədd olunan müraciət sayı
- Gözləmədə olan müraciət sayı
- Qəbul faizi (%)

Qəbul faizi düsturu:

```
(Qəbul olunan müraciətlər / Ümumi müraciətlər) × 100
```

---

## İstifadə olunan texnologiyalar

- SQLite
- SQL
- Google Sheets
- Visual Studio
- GitHub

---

## Layihə strukturu

```
task-2/
│
├── data/
│   ├── applications.csv
│   └── clean.csv
│
├── database/
│   └── kpi.db
│
├── reports/
│   ├── kpi_check.md
│   └── summary.md
│
├── screenshots/
│   ├── avarage_score_kpi_result_table.png
│   ├── status_kpi_percentagr_result_table.png
│   ├── highest_score_kpi_result_table.png
│   ├── rejected_count_and_percentage_result_table.png
│   ├── kpi_comparision_sql_and_sheets.png
│   ├── status_kpi_result_table.png
│   └── status_rate_kpi_result_table.png
|   └── manual_check.png
|   └── dublicate_yoxlanma.png
│
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── kpi.sqbpro
│
├── Data_Dictionary.md
│
└── README.md
```
---

## Manual Sample Yoxlanma

Manual sample yoxlaması Google Sheets üzərində aparılmış və SQL nəticələri ilə müqayisə edilmişdir.

---


## Yoxlanacaqlar

Layihə hazırlanarkən aşağıdakı hallar yoxlanılmışdır:

- NULL dəyərlər
- Təkrarlanan qeydlər
- Sıfıra bölünmə halı
- SQL nəticələrinin Google Sheets ilə uyğunluğu

---


## Qeyd

Bu layihə yalnız tədris məqsədi ilə hazırlanmışdır və istifadə olunan bütün məlumatlar sintetikdir.