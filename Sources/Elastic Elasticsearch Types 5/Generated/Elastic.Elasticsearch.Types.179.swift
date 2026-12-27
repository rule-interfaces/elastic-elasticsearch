public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestInferenceProcessor: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var targetField: String?
        public var fieldMap: [String: JSON]?
        public var inferenceConfig: Elastic.Elasticsearch.IngestInferenceConfig?
        public var inputOutput: Elastic.Elasticsearch.IngestInferenceProcessor.InputOutput?
        public var ignoreMissing: Bool?

        public init(
            modelId: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            targetField: String? = nil,
            fieldMap: [String: JSON]? = nil,
            inferenceConfig: Elastic.Elasticsearch.IngestInferenceConfig? = nil,
            inputOutput: Elastic.Elasticsearch.IngestInferenceProcessor.InputOutput? = nil,
            ignoreMissing: Bool? = nil
        ) {
            self.modelId = modelId
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.targetField = targetField
            self.fieldMap = fieldMap
            self.inferenceConfig = inferenceConfig
            self.inputOutput = inputOutput
            self.ignoreMissing = ignoreMissing
        }
    }
}

extension Elastic.Elasticsearch.IngestInferenceProcessor.InputOutput {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["input_field", "output_field"]) { return .ingestInputConfig(try Elastic.Elasticsearch.IngestInputConfig.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.IngestInputConfig.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ingestInputConfig(let value): try Elastic.Elasticsearch.IngestInputConfig.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.IngestInputConfig.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IngestInferenceProcessor {
    public enum InputOutput: Hashable, Sendable, JSON.Coded {
        indirect case ingestInputConfig(Elastic.Elasticsearch.IngestInputConfig)
        indirect case list([Elastic.Elasticsearch.IngestInputConfig])
        case other(JSON)
    }
}
