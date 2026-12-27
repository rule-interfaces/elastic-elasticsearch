public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegionPolicy: Hashable, Sendable, JSON.Coded {
        public var allowedGeos: [String]?
        public var allowedRegions: [Elastic.Elasticsearch.InferenceCspRegion]?

        public init(allowedGeos: [String]? = nil, allowedRegions: [Elastic.Elasticsearch.InferenceCspRegion]? = nil) {
            self.allowedGeos = allowedGeos
            self.allowedRegions = allowedRegions
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDocumentExtractionInferenceResult: Hashable, Sendable, JSON.Coded {
        public var documentExtraction: [Elastic.Elasticsearch.InferenceDocumentExtractionResult]

        public init(documentExtraction: [Elastic.Elasticsearch.InferenceDocumentExtractionResult]) {
            self.documentExtraction = documentExtraction
        }
    }
}
