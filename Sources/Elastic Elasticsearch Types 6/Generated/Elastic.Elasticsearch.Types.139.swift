import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulateIngestIngestDocumentSimulation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String
        @Named("_source")
        public var source: [String: JSON]
        @Named("_version")
        public var version: Elastic.Elasticsearch.StringifiedVersionNumber
        public var executedPipelines: [String]
        public var ignoredFields: [[String: String]]?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var effectiveMapping: Elastic.Elasticsearch.MappingTypeMapping?
        @Rest
        public var additional: [String: String]

        public init(
            id: String,
            index: String,
            source: [String: JSON],
            version: Elastic.Elasticsearch.StringifiedVersionNumber,
            executedPipelines: [String],
            ignoredFields: [[String: String]]? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            effectiveMapping: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.index = index
            self.source = source
            self.version = version
            self.executedPipelines = executedPipelines
            self.ignoredFields = ignoredFields
            self.error = error
            self.effectiveMapping = effectiveMapping
            self.additional = additional
        }
    }
}
