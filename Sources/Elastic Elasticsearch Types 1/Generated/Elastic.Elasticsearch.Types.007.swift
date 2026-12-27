public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorCause: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var reason: Elastic.Elasticsearch.ErrorCause.Reason?
        public var stackTrace: String?
        public var causedBy: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.ErrorCause>?
        public var rootCause: [Elastic.Elasticsearch.ErrorCause]?
        public var suppressed: [Elastic.Elasticsearch.ErrorCause]?
        @Rest
        public var additional: [String: JSON]

        public init(
            type: String,
            reason: Elastic.Elasticsearch.ErrorCause.Reason? = nil,
            stackTrace: String? = nil,
            causedBy: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.ErrorCause>? = nil,
            rootCause: [Elastic.Elasticsearch.ErrorCause]? = nil,
            suppressed: [Elastic.Elasticsearch.ErrorCause]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.type = type
            self.reason = reason
            self.stackTrace = stackTrace
            self.causedBy = causedBy
            self.rootCause = rootCause
            self.suppressed = suppressed
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.ErrorCause.Reason {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ErrorCause {
    public enum Reason: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
