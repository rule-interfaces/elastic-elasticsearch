public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingSemanticTextProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingSemanticTextProperty.TypeValue
        public var meta: [String: String]?
        public var inferenceId: String?
        public var searchInferenceId: String?
        public var indexOptions: Elastic.Elasticsearch.MappingSemanticTextIndexOptions?
        public var chunkingSettings: Elastic.Elasticsearch.MappingSemanticTextProperty.ChunkingSettings?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?

        public init(
            meta: [String: String]? = nil,
            inferenceId: String? = nil,
            searchInferenceId: String? = nil,
            indexOptions: Elastic.Elasticsearch.MappingSemanticTextIndexOptions? = nil,
            chunkingSettings: Elastic.Elasticsearch.MappingSemanticTextProperty.ChunkingSettings? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil
        ) {
            self.meta = meta
            self.inferenceId = inferenceId
            self.searchInferenceId = searchInferenceId
            self.indexOptions = indexOptions
            self.chunkingSettings = chunkingSettings
            self.fields = fields
            self.type = .semanticText
        }

        private init(
            type: Elastic.Elasticsearch.MappingSemanticTextProperty.TypeValue,
            meta: [String: String]?,
            inferenceId: String?,
            searchInferenceId: String?,
            indexOptions: Elastic.Elasticsearch.MappingSemanticTextIndexOptions?,
            chunkingSettings: Elastic.Elasticsearch.MappingSemanticTextProperty.ChunkingSettings?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?
        ) {
            self.type = type
            self.meta = meta
            self.inferenceId = inferenceId
            self.searchInferenceId = searchInferenceId
            self.indexOptions = indexOptions
            self.chunkingSettings = chunkingSettings
            self.fields = fields
        }
    }
}

extension Elastic.Elasticsearch.MappingSemanticTextProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingSemanticTextProperty.ChunkingSettings {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["strategy", "max_chunk_size"]) {
                    return .mappingChunkingSettings(try Elastic.Elasticsearch.MappingChunkingSettings.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mappingChunkingSettings(let value): try Elastic.Elasticsearch.MappingChunkingSettings.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MappingSemanticTextProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case semanticText = "semantic_text"
    }
}

extension Elastic.Elasticsearch.MappingSemanticTextProperty {
    public enum ChunkingSettings: Hashable, Sendable, JSON.Coded {
        indirect case mappingChunkingSettings(Elastic.Elasticsearch.MappingChunkingSettings)
        indirect case text(String)
        case other(JSON)
    }
}
