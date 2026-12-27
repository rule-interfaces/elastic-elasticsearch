public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestJsonProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var addToRoot: Bool?
        public var addToRootConflictStrategy: Elastic.Elasticsearch.IngestJsonProcessor.AddToRootConflictStrategy?
        public var allowDuplicateKeys: Bool?
        public var targetField: String?

        public init(
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            addToRoot: Bool? = nil,
            addToRootConflictStrategy: Elastic.Elasticsearch.IngestJsonProcessor.AddToRootConflictStrategy? = nil,
            allowDuplicateKeys: Bool? = nil,
            targetField: String? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.addToRoot = addToRoot
            self.addToRootConflictStrategy = addToRootConflictStrategy
            self.allowDuplicateKeys = allowDuplicateKeys
            self.targetField = targetField
        }
    }
}

extension Elastic.Elasticsearch.IngestJsonProcessor.AddToRootConflictStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "replace": .replace
            case "merge": .merge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replace: "replace"
        case .merge: "merge"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestJsonProcessor {
    public enum AddToRootConflictStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case merge
        case other(String)
    }
}
