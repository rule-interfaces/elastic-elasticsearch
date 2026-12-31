public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexRoutingAllocationDisk: Hashable, Sendable, JSON.Coded {
        public var thresholdEnabled: Elastic.Elasticsearch.IndicesIndexRoutingAllocationDisk.ThresholdEnabled?

        public init(thresholdEnabled: Elastic.Elasticsearch.IndicesIndexRoutingAllocationDisk.ThresholdEnabled? = nil) {
            self.thresholdEnabled = thresholdEnabled
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingAllocationDisk.ThresholdEnabled {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingAllocationDisk {
    public enum ThresholdEnabled: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
