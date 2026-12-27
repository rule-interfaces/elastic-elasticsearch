public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorCustomSchedulingConfigurationOverrides: Hashable, Sendable, JSON.Coded {
        public var maxCrawlDepth: Int64?
        public var sitemapDiscoveryDisabled: Bool?
        public var domainAllowlist: [String]?
        public var sitemapUrls: [String]?
        public var seedUrls: [String]?

        public init(maxCrawlDepth: Int64? = nil, sitemapDiscoveryDisabled: Bool? = nil, domainAllowlist: [String]? = nil, sitemapUrls: [String]? = nil, seedUrls: [String]? = nil) {
            self.maxCrawlDepth = maxCrawlDepth
            self.sitemapDiscoveryDisabled = sitemapDiscoveryDisabled
            self.domainAllowlist = domainAllowlist
            self.sitemapUrls = sitemapUrls
            self.seedUrls = seedUrls
        }
    }
}
