public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettings: Hashable, Sendable, JSON.Coded {
        public var cluster: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsCluster
        public var node: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsNode
        public var http: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp
        public var transport: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransport
        public var path: Elastic.Elasticsearch.NodesInfoNodeInfoPath?
        public var repositories: Elastic.Elasticsearch.NodesInfoNodeInfoRepositories?
        public var discovery: Elastic.Elasticsearch.NodesInfoNodeInfoDiscover?
        public var action: Elastic.Elasticsearch.NodesInfoNodeInfoAction?
        public var client: Elastic.Elasticsearch.NodesInfoNodeInfoClient?
        public var bootstrap: Elastic.Elasticsearch.NodesInfoNodeInfoBootstrap?
        public var network: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsNetwork?
        public var xpack: Elastic.Elasticsearch.NodesInfoNodeInfoXpack?
        public var script: Elastic.Elasticsearch.NodesInfoNodeInfoScript?
        public var search: Elastic.Elasticsearch.NodesInfoNodeInfoSearch?
        public var ingest: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsIngest?

        @inline(never)
        public init(
            cluster: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsCluster,
            node: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsNode,
            http: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp,
            transport: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransport,
            path: Elastic.Elasticsearch.NodesInfoNodeInfoPath? = nil,
            repositories: Elastic.Elasticsearch.NodesInfoNodeInfoRepositories? = nil,
            discovery: Elastic.Elasticsearch.NodesInfoNodeInfoDiscover? = nil,
            action: Elastic.Elasticsearch.NodesInfoNodeInfoAction? = nil,
            client: Elastic.Elasticsearch.NodesInfoNodeInfoClient? = nil,
            bootstrap: Elastic.Elasticsearch.NodesInfoNodeInfoBootstrap? = nil,
            network: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsNetwork? = nil,
            xpack: Elastic.Elasticsearch.NodesInfoNodeInfoXpack? = nil,
            script: Elastic.Elasticsearch.NodesInfoNodeInfoScript? = nil,
            search: Elastic.Elasticsearch.NodesInfoNodeInfoSearch? = nil,
            ingest: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsIngest? = nil
        ) {
            self.cluster = cluster
            self.node = node
            self.http = http
            self.transport = transport
            self.path = path
            self.repositories = repositories
            self.discovery = discovery
            self.action = action
            self.client = client
            self.bootstrap = bootstrap
            self.network = network
            self.xpack = xpack
            self.script = script
            self.search = search
            self.ingest = ingest
        }
    }
}
