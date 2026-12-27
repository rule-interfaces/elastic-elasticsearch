public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceElasticsearchServiceSettings: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var numThreads: Int64
        public var adaptiveAllocations: Elastic.Elasticsearch.InferenceAdaptiveAllocations?
        public var deploymentId: String?
        public var numAllocations: Int64?
        public var longDocumentStrategy: String?
        public var maxChunksPerDoc: Int64?

        public init(
            modelId: String,
            numThreads: Int64,
            adaptiveAllocations: Elastic.Elasticsearch.InferenceAdaptiveAllocations? = nil,
            deploymentId: String? = nil,
            numAllocations: Int64? = nil,
            longDocumentStrategy: String? = nil,
            maxChunksPerDoc: Int64? = nil
        ) {
            self.modelId = modelId
            self.numThreads = numThreads
            self.adaptiveAllocations = adaptiveAllocations
            self.deploymentId = deploymentId
            self.numAllocations = numAllocations
            self.longDocumentStrategy = longDocumentStrategy
            self.maxChunksPerDoc = maxChunksPerDoc
        }
    }
}
