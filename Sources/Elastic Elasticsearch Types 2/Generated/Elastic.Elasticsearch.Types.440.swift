public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherIndexResultRequestSummary: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var source: JSON
        public var docId: String?
        public var refresh: Elastic.Elasticsearch.WatcherIndexResultRequestSummary.Refresh?

        public init(index: String, source: JSON, docId: String? = nil, refresh: Elastic.Elasticsearch.WatcherIndexResultRequestSummary.Refresh? = nil) {
            self.index = index
            self.source = source
            self.docId = docId
            self.refresh = refresh
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexResultRequestSummary.Refresh {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "wait_for": .waitFor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .waitFor: "wait_for"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexResultRequestSummary {
    public enum Refresh: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor
        case other(String)
    }
}
