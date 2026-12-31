public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFailureStoreLifecycleTemplate: Hashable, Sendable, JSON.Coded {
        public var dataRetention: Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate.DataRetention?
        public var enabled: Bool?

        public init(dataRetention: Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate.DataRetention? = nil, enabled: Bool? = nil) {
            self.dataRetention = dataRetention
            self.enabled = enabled
        }
    }
}

extension Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate.DataRetention {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesDurationString(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesDurationString(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate {
    public enum DataRetention: Hashable, Sendable, JSON.Coded {
        indirect case typesDurationString(String)
        indirect case text(String)
        case other(JSON)
    }
}
