public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformSettings: Hashable, Sendable, JSON.Coded {
        public var alignCheckpoints: Bool?
        public var datesAsEpochMillis: Bool?
        public var deduceMappings: Bool?
        public var docsPerSecond: Double?
        public var maxPageSearchSize: Int64?
        public var usePointInTime: Bool?
        public var numFailureRetries: Int64?
        public var unattended: Bool?
        public var indexerRequestTimeout: Elastic.Elasticsearch.TransformSettings.IndexerRequestTimeout?

        public init(
            alignCheckpoints: Bool? = nil,
            datesAsEpochMillis: Bool? = nil,
            deduceMappings: Bool? = nil,
            docsPerSecond: Double? = nil,
            maxPageSearchSize: Int64? = nil,
            usePointInTime: Bool? = nil,
            numFailureRetries: Int64? = nil,
            unattended: Bool? = nil,
            indexerRequestTimeout: Elastic.Elasticsearch.TransformSettings.IndexerRequestTimeout? = nil
        ) {
            self.alignCheckpoints = alignCheckpoints
            self.datesAsEpochMillis = datesAsEpochMillis
            self.deduceMappings = deduceMappings
            self.docsPerSecond = docsPerSecond
            self.maxPageSearchSize = maxPageSearchSize
            self.usePointInTime = usePointInTime
            self.numFailureRetries = numFailureRetries
            self.unattended = unattended
            self.indexerRequestTimeout = indexerRequestTimeout
        }
    }
}

extension Elastic.Elasticsearch.TransformSettings.IndexerRequestTimeout {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .any(try Elastic.Elasticsearch.Duration.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.Duration.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.TransformSettings {
    public enum IndexerRequestTimeout: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.Duration)
        indirect case text(String)
        case other(JSON)
    }
}
