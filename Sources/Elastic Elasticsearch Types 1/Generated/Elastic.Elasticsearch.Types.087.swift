public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCohereTaskSettings: Hashable, Sendable, JSON.Coded {
        public var inputType: Elastic.Elasticsearch.InferenceCohereTaskSettings.InputType
        public var returnDocuments: Bool?
        public var topN: Int64?
        public var truncate: Elastic.Elasticsearch.InferenceCohereTaskSettings.Truncate?

        public init(
            inputType: Elastic.Elasticsearch.InferenceCohereTaskSettings.InputType,
            returnDocuments: Bool? = nil,
            topN: Int64? = nil,
            truncate: Elastic.Elasticsearch.InferenceCohereTaskSettings.Truncate? = nil
        ) {
            self.inputType = inputType
            self.returnDocuments = returnDocuments
            self.topN = topN
            self.truncate = truncate
        }
    }
}

extension Elastic.Elasticsearch.InferenceCohereTaskSettings.InputType {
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

extension Elastic.Elasticsearch.InferenceCohereTaskSettings.Truncate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "END": .end
            case "NONE": .none
            case "START": .start
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .end: "END"
        case .none: "NONE"
        case .start: "START"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceCohereTaskSettings {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classification
        case clustering
        case ingest
        case search
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceCohereTaskSettings {
    public enum Truncate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case end
        case none
        case start
        case other(String)
    }
}
