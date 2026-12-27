public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadata: Hashable, Sendable, JSON.Coded {
        public var heuristics: Elastic.Elasticsearch.InferenceEndpointMetadataHeuristics
        public var display: Elastic.Elasticsearch.InferenceEndpointMetadataDisplay
        public var modelIdentity: Elastic.Elasticsearch.InferenceEndpointMetadataModelIdentity?
        public var regions: [Elastic.Elasticsearch.InferenceEndpointMetadataRegion]?
        public var deniedByRegionPolicy: Bool?
        public var capabilities: Elastic.Elasticsearch.InferenceEndpointMetadataCapabilities?

        public init(
            heuristics: Elastic.Elasticsearch.InferenceEndpointMetadataHeuristics,
            display: Elastic.Elasticsearch.InferenceEndpointMetadataDisplay,
            modelIdentity: Elastic.Elasticsearch.InferenceEndpointMetadataModelIdentity? = nil,
            regions: [Elastic.Elasticsearch.InferenceEndpointMetadataRegion]? = nil,
            deniedByRegionPolicy: Bool? = nil,
            capabilities: Elastic.Elasticsearch.InferenceEndpointMetadataCapabilities? = nil
        ) {
            self.heuristics = heuristics
            self.display = display
            self.modelIdentity = modelIdentity
            self.regions = regions
            self.deniedByRegionPolicy = deniedByRegionPolicy
            self.capabilities = capabilities
        }
    }
}
