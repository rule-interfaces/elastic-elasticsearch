public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpInput: Hashable, Sendable, JSON.Coded {
        public var extract: [String]?
        public var request: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition?
        public var responseContentType: Elastic.Elasticsearch.WatcherHttpInput.ResponseContentType?

        public init(
            extract: [String]? = nil,
            request: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition? = nil,
            responseContentType: Elastic.Elasticsearch.WatcherHttpInput.ResponseContentType? = nil
        ) {
            self.extract = extract
            self.request = request
            self.responseContentType = responseContentType
        }
    }
}

extension Elastic.Elasticsearch.WatcherHttpInput.ResponseContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "yaml": .yaml
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .yaml: "yaml"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherHttpInput {
    public enum ResponseContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case yaml
        case text
        case other(String)
    }
}
