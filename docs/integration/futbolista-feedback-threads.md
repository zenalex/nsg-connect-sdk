# NSG Connect → Futbolista: комнаты поддержки и ветки обращений (S2S)

Статус: **на проде с 07.11.2026** (`api.chatista.me`), PR zenalex/nsg-connect#232.
Задача Futbolista: NSG-SOFT/futbolista-tasks#4317.

## Как вызывать

Все три метода — серверные вызовы от продукта, без пользовательского токена.

```
POST https://api.chatista.me/managedRoom
Content-Type: application/json

{ "method": "<имя метода>", ...параметры по имени }
```

Авторизация в теле каждого запроса:

| поле | значение |
|---|---|
| `tenantExternalKey` | `futbolista` |
| `productExternalKey` | `futbolista` |
| `serviceSecret` | сервисный секрет tenant-а в Connect (уже выдан Futbolista) |

Ошибки приходят как HTTP 400 с `{"className": "...", "data": {...}}`. Различать их нужно по `className`, а не по HTTP-коду: Serverpod не отдаёт 409 как код.

Лимиты: 60 запросов в минуту на tenant, 10 неудачных авторизаций за 15 минут.

## 1. Комната пары — `replace`

Создаёт или обновляет приватную комнату «пользователь + получатель». Состав полностью задаёт Futbolista.

| параметр | тип | |
|---|---|---|
| `roomKind` | string | `organizerSupport` (и для организатора, и для поддержки платформы) |
| `stableKey` | string ≤200 | стабильный ключ пары, например `v1:futbolista:<userId>:organizer:<organizerId>` или `v1:futbolista:<userId>:platform` |
| `displayName` | string | название комнаты |
| `sourceRevision` | int | ревизия состава; растёт на 1 при каждом изменении |
| `idempotencyKey` | string | ключ запроса |
| `members` | `[{externalUserId, role, label?}]` | `role` — `reader` или `writer`; `externalUserId` — ID пользователя Futbolista; `label` — необязательная подпись участника в этой комнате (см. ниже) |
| `revoked` | bool | **передавать явно**, обычно `false` |

Ответ `ManagedRoomResult`: `state` (`ready` | `pending` | `revoked`), `sourceRevision`, `roomId`, `retryAfterSeconds`.

### Подпись участника — `label` (#5663)

`label` — роль человека в ЭТОЙ комнате: «Организатор «СЭЖ»», «Тренер «Зенит-2014»», «Родитель игрока Сидоров С.». Имя не включать: SDK показывает подпись строкой под именем отправителя в ленте и вместо matrix id в списке участников. У одного человека в разных комнатах подписи свои.

- Необязательна. Без `label` (или с пустой строкой) всё работает как раньше; старые вызовы не меняются.
- Сервер нормализует: bidi-управляющие (U+200E/F, U+202A–202E, U+2066–2069) и невидимые символы нулевой ширины вырезаются (ZWJ для эмодзи остаётся), переводы строк и управляющие символы → пробел, trim, длина ≤ 128 символов — длиннее обрезается с «…». Подпись не бывает причиной отказа `replace`.
- Смена подписи — смена состава: новая `sourceRevision` и новый `idempotencyKey`. Членство при этом не пересоздаётся. Открытая комната у участников обновляется сама (событие `roomStateChanged{roomStateField: memberLabel}`).
- В Matrix подпись хранится state-событием `me.nsg.member_label` от сервисного участника, `state_key` — `member:<matrix id участника>` (голый matrix id нельзя: по auth rules Matrix ключ, начинающийся с `@`, вправе ставить только сам этот пользователь). Сам участник подпись поменять не может. Подписи пишутся после публикации итоговых прав комнаты; сверка идёт с фактическим state комнаты, поэтому подпись ушедшего участника снимается и тогда, когда он вышел сам.

`pending` означает, что состав принят, но ещё не применён. Например, участник ни разу не входил в чат, и для него нет идентичности. Повторите тот же запрос через `retryAfterSeconds`.

## 2. Ветка обращения — `ensureFeedbackThread`

| параметр | тип | лимит |
|---|---|---|
| `roomKind`, `stableKey` | как в `replace` | — |
| `feedbackId` | string | ≤200, один корень на обращение |
| `idempotencyKey` | string | ≤200 |
| `title` | string | ≤300, например «Обращение №17» |
| `statusText` | string | ≤200, текущий статус |
| `fields` | `[{name, value}]` | ≤20 строк; name ≤100, value ≤500 (турнир, команда, игрок…) |
| `linkUrl`, `linkLabel` | string? | http(s), ≤2000 / ≤100 |
| `body` | string | ≤4000, текст обращения |

Длиннее лимита — отказ `ManagedRequestInvalidException`, текст не обрезается.

Корень ветки — карточка статуса в комнате пары. Её отправляет служебный участник комнаты, инициатор указывается в карточке.

Ответ `FeedbackThreadResult`:
- `ready`: есть `roomId` и `threadRootEventId`;
- `pending`: комната ещё не применена или Matrix не подтвердил отправку. Повторите **тот же** запрос через `retryAfterSeconds`.

Идемпотентность:
- тот же `idempotencyKey` и то же содержимое → те же `roomId`/`threadRootEventId`;
- тот же ключ, но другое содержимое → `ManagedRequestConflictException{reason: idempotency_mismatch}`;
- другой ключ для уже созданного `feedbackId` → `ManagedRequestConflictException{reason: feedback_exists}`;
- повтор после таймаута второго корня не создаёт: запись ветки сохраняется до отправки, и повтор использует тот же Matrix-txnId.

## 3. Статус в ветку — `appendFeedbackStatusEvent`

| параметр | |
|---|---|
| `roomKind`, `stableKey`, `feedbackId` | ветка, созданная через `ensureFeedbackThread` |
| `transitionId` | уникальный ID перехода (≤200) |
| `fromStatus` | прежний статус, может быть пустым |
| `toStatus` | новый статус («Взято в работу», «Решено») |
| `text` | string?, необязательный комментарий (≤4000) |

Ответ `FeedbackStatusEventResult`: `state` (`ready` | `pending`), `eventId`, `retryAfterSeconds`.

- Тот же `transitionId` → то же событие.
- Тот же `transitionId` с другим содержимым → `idempotency_mismatch`.
- Реальный повторный переход в тот же статус отправляйте с **новым** `transitionId`.
- Ветки нет, она ещё не создана, пара другая или комната отозвана → `RoomUnavailableException`. Подробностей в отказе нет: это защита от перебора.

## Ошибки

| `className` | что значит |
|---|---|
| `InvalidTokenException` (`managed_room_denied`) | неверный tenant или секрет |
| `ProductNotFoundException` | нет такого продукта у tenant-а |
| `RateLimitExceededException` | превышен лимит, см. `retryAfterSeconds` |
| `ManagedRequestInvalidException` | вход не прошёл проверку, причина в `reason` |
| `ManagedRequestConflictException` | 409: `idempotency_mismatch` или `feedback_exists` |
| `RoomUnavailableException` | комната или ветка недоступна |

## Что видят участники

- Вложения в managed-комнатах принимаются только загруженные через Connect.
- Отозванный участник теряет доступ к новым событиям, истории и медиа через Connect API (вариант Б). То, что уже было загружено на устройство, не отзывается.
- Вебхук-подписки получают события managed-комнаты, только если проходят проверку текущего состава. Это перепроверяется при каждой повторной доставке.
