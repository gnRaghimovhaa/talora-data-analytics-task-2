# Data Dictionary

## Applications Table

| Sütun | Data Type | İzah |
|---|---|---|
| application_id | INTEGER | Müraciətin unikal identifikasiya nömrəsi |
| created_at | DATE | Müraciətin yaradıldığı tarix |
| status | TEXT | Müraciətin vəziyyəti (approved, rejected, pending) |
| score | INTEGER | Müraciət üçün verilmiş qiymətləndirmə balı |

## Status dəyərləri

| Status | İzah |
|---|---|
| approved | Qəbul edilmiş müraciət |
| rejected | Rədd edilmiş müraciət |
| pending | Hələ qərar verilməmiş müraciət |