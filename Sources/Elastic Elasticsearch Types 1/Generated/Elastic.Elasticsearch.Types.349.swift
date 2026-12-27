public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataRegion: Hashable, Sendable, JSON.Coded {
        public var csp: String?
        public var region: String?
        public var geo: String?
        public var regionDisplayName: String?

        public init(csp: String? = nil, region: String? = nil, geo: String? = nil, regionDisplayName: String? = nil) {
            self.csp = csp
            self.region = region
            self.geo = geo
            self.regionDisplayName = regionDisplayName
        }
    }
}
