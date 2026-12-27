public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynonymsSynonymsUpdateResult: Hashable, Sendable, JSON.Coded {
        public var result: Elastic.Elasticsearch.SynonymsSynonymsUpdateResult.Result
        public var reloadAnalyzersDetails: Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadResult?

        public init(result: Elastic.Elasticsearch.SynonymsSynonymsUpdateResult.Result, reloadAnalyzersDetails: Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadResult? = nil) {
            self.result = result
            self.reloadAnalyzersDetails = reloadAnalyzersDetails
        }
    }
}

extension Elastic.Elasticsearch.SynonymsSynonymsUpdateResult.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SynonymsSynonymsUpdateResult {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
