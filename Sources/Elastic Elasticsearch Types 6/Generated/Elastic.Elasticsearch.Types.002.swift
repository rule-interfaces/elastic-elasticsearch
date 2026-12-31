public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch {
    public enum BulkLine: Hashable, Sendable, JSON.Coded {
        indirect case bulkOperation(Elastic.Elasticsearch.BulkOperation)
        indirect case bulkUpdate(Elastic.Elasticsearch.BulkUpdate)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.BulkLine {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .bulkOperation(try Elastic.Elasticsearch.BulkOperation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .bulkUpdate(try Elastic.Elasticsearch.BulkUpdate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bulkOperation(let value): try Elastic.Elasticsearch.BulkOperation.coder.json(value)
                case .bulkUpdate(let value): try Elastic.Elasticsearch.BulkUpdate.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
