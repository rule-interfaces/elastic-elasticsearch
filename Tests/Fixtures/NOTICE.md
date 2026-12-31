# Notice

`elasticsearch-openapi.json` in this folder is Elastic's description of the Elasticsearch API, copied unchanged from
https://github.com/elastic/elasticsearch-specification, where its path on `main` is
`output/openapi/elasticsearch-openapi.json`. The weekly update (`.github/workflows/update.yml`) copies it again,
from the address in `source.json`, so the history of the file says when each copy was made.
It is licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged from `LICENSE` there; the update stops
when that text changes.

The file was not changed by us.

## Corrections

The generator reads the description with the corrections of `profile.json`. The first column says what they change. They were written
from the repository at commit `667599f291f22a57ec9920a1fa1a5e014bda4ab7`.

| Correction | Source |
|---|---|
| the bodies of the bulk, multi search, anomaly data and text structure calls are lines of JSON (`application/x-ndjson`), not one JSON array | the descriptions of these operations in the file |
| the two streamed inference calls answer with server-sent events that end with `[DONE]`, each event a JSON object | `x-pack/plugin/inference/src/main/java/org/elasticsearch/xpack/inference/rest/ServerSentEventsRestActionListener.java` of https://github.com/elastic/elasticsearch |
| the hot threads calls answer with plain text | the descriptions of these operations in the file |
| the vector tile calls answer with the bytes of a Mapbox vector tile (`application/vnd.mapbox-vector-tile`) | the descriptions of these operations in the file |
| the Prometheus remote write calls take a protobuf message (`application/x-protobuf`) | the descriptions of these operations in the file |
| 29 types take members under names the caller chooses, which the file leaves out: the field of a `terms`, geo, shape or decay query, the field of a sort, the suggesters of a search, the aggregations within a bucket, further index settings and the like | the behaviours `AdditionalProperty` and `AdditionalProperties` in `output/schema/schema.json` of the same commit |
| 25 types may be written as the value of their main property alone, as in `{"term": {"user.id": "kimchy"}}`: the value queries, scripts, field sorts, source filters, fields with a format and the like | `shortcutProperty` in `output/schema/schema.json` of the same commit |
| 36 types that only those members use, such as the suggesters, the field sort and the lookup of a `terms` query | their definitions in `output/schema/schema.json` of the same commit |
| 2,053 numbers are whole numbers (`integers` in `profile.json`), which the file states as `number`; a server that reads one refuses `5.0` in an address | the types `integer`, `long`, `short`, `byte`, `uint` and `ulong` in `output/schema/schema.json` of the same commit |
| a field value is a number, a text or a flag; the file states number and text twice | `FieldValue` in the file |

The profile also names calls and types: a `POST` that acts (search, bulk, count and the like) is called as the
function of its path, and types drop the file's `_global` and `_types` parts.
