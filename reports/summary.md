# Layihə Xülasəsi

## Layihə haqqında

Bu layihə Talora Data Analytics Internship proqramının 2-ci tapşırığı çərçivəsində hazırlanmışdır. Layihədə sintetik müraciət məlumatları üzərində SQL istifadə edilərək əsas biznes göstəriciləri (KPI) hesablanmış və nəticələrin düzgünlüyü yoxlanılmışdır.

---

## İstifadə olunan məlumat

Əsas məlumat cədvəli:

- `applications`

İstifadə olunan sütunlar:

- `application_id`
- `created_at`
- `status`
- `score`

Məlumat dəsti 100 sintetik müraciətdən ibarətdir.

---

## Hesablanan KPI nəticələri

| KPI | Nəticə |
|---|---|
| Ümumi müraciət sayı | 100 |
| Approved müraciət sayı | 33 |
| Pending müraciət sayı | 33 |
| Rejected müraciət sayı | 34 |
| Approval Rate | 33% |
| Orta score | 49.5 |
| Ən yüksək score | 99 |

---

## Keyfiyyət yoxlamaları

Layihə çərçivəsində aşağıdakı yoxlamalar aparılmışdır:

- NULL dəyərlərin yoxlanılması
- Duplicate qeydlərin yoxlanılması
- Sıfıra bölünmə halının yoxlanılması
- SQL nəticələrinin Google Sheets ilə müqayisəsi
- Manual sample yoxlaması

Nəticə olaraq:
- NULL dəyərlər aşkar edilməmişdir.
- Duplicate qeydlər aşkar edilməmişdir.
- SQL nəticələri Google Sheets hesablamaları ilə uyğun gəlmişdir.

---

## Nəticə

Bu layihə SQL vasitəsilə məlumatların analiz edilməsi, KPI hesablanması və nəticələrin yoxlanılması prosesini nümayiş etdirir. Hazırlanmış analiz HR və biznes komandalarının müraciət prosesini izləməsinə və qərarverməni dəstəkləməsinə kömək edə bilər.
