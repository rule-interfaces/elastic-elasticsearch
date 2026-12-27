public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherDataEmailAttachment: Hashable, Sendable, JSON.Coded {
        public var format: Elastic.Elasticsearch.WatcherDataEmailAttachment.Format?

        public init(format: Elastic.Elasticsearch.WatcherDataEmailAttachment.Format? = nil) {
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.WatcherDataEmailAttachment.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "yaml": .yaml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .yaml: "yaml"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherDataEmailAttachment {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case yaml
        case other(String)
    }
}
