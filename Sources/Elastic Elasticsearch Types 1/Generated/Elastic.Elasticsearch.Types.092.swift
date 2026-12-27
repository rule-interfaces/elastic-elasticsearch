public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceNvidiaTaskSettings: Hashable, Sendable, JSON.Coded {
        public var inputType: Elastic.Elasticsearch.InferenceNvidiaTaskSettings.InputType?
        public var truncate: Elastic.Elasticsearch.InferenceNvidiaTaskSettings.Truncate?

        public init(inputType: Elastic.Elasticsearch.InferenceNvidiaTaskSettings.InputType? = nil, truncate: Elastic.Elasticsearch.InferenceNvidiaTaskSettings.Truncate? = nil) {
            self.inputType = inputType
            self.truncate = truncate
        }
    }
}

extension Elastic.Elasticsearch.InferenceNvidiaTaskSettings.InputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ingest": .ingest
            case "search": .search
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ingest: "ingest"
        case .search: "search"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceNvidiaTaskSettings.Truncate {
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

extension Elastic.Elasticsearch.InferenceNvidiaTaskSettings {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ingest
        case search
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceNvidiaTaskSettings {
    public enum Truncate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case end
        case none
        case start
        case other(String)
    }
}
