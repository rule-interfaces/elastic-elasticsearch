public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceJinaAITaskSettings: Hashable, Sendable, JSON.Coded {
        public var returnDocuments: Bool?
        public var inputType: Elastic.Elasticsearch.InferenceJinaAITaskSettings.InputType?
        public var lateChunking: Bool?
        public var topN: Int64?

        public init(returnDocuments: Bool? = nil, inputType: Elastic.Elasticsearch.InferenceJinaAITaskSettings.InputType? = nil, lateChunking: Bool? = nil, topN: Int64? = nil) {
            self.returnDocuments = returnDocuments
            self.inputType = inputType
            self.lateChunking = lateChunking
            self.topN = topN
        }
    }
}

extension Elastic.Elasticsearch.InferenceJinaAITaskSettings.InputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classification": .classification
            case "clustering": .clustering
            case "ingest": .ingest
            case "search": .search
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classification: "classification"
        case .clustering: "clustering"
        case .ingest: "ingest"
        case .search: "search"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceJinaAITaskSettings {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classification
        case clustering
        case ingest
        case search
        case other(String)
    }
}
