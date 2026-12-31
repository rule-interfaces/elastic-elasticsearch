public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackInfoFeatures: Hashable, Sendable, JSON.Coded {
        public var aggregateMetric: Elastic.Elasticsearch.XpackInfoFeature
        public var analytics: Elastic.Elasticsearch.XpackInfoFeature
        public var ccr: Elastic.Elasticsearch.XpackInfoFeature
        public var columnar: Elastic.Elasticsearch.XpackInfoFeature
        public var dataStreams: Elastic.Elasticsearch.XpackInfoFeature
        public var dataTiers: Elastic.Elasticsearch.XpackInfoFeature
        public var enrich: Elastic.Elasticsearch.XpackInfoFeature
        public var enterpriseSearch: Elastic.Elasticsearch.XpackInfoFeature
        public var eql: Elastic.Elasticsearch.XpackInfoFeature
        public var esql: Elastic.Elasticsearch.XpackInfoFeature
        public var graph: Elastic.Elasticsearch.XpackInfoFeature
        public var gpuVectorIndexing: Elastic.Elasticsearch.XpackInfoFeature
        public var ilm: Elastic.Elasticsearch.XpackInfoFeature
        public var logstash: Elastic.Elasticsearch.XpackInfoFeature
        public var logsdb: Elastic.Elasticsearch.XpackInfoFeature
        public var logsdbColumnar: Elastic.Elasticsearch.XpackInfoFeature
        public var ml: Elastic.Elasticsearch.XpackInfoFeature
        public var monitoring: Elastic.Elasticsearch.XpackInfoFeature
        public var rollup: Elastic.Elasticsearch.XpackInfoFeature
        public var searchableSnapshots: Elastic.Elasticsearch.XpackInfoFeature
        public var security: Elastic.Elasticsearch.XpackInfoFeature
        public var slm: Elastic.Elasticsearch.XpackInfoFeature
        public var spatial: Elastic.Elasticsearch.XpackInfoFeature
        public var sql: Elastic.Elasticsearch.XpackInfoFeature
        public var transform: Elastic.Elasticsearch.XpackInfoFeature
        public var universalProfiling: Elastic.Elasticsearch.XpackInfoFeature
        public var votingOnly: Elastic.Elasticsearch.XpackInfoFeature
        public var watcher: Elastic.Elasticsearch.XpackInfoFeature
        public var archive: Elastic.Elasticsearch.XpackInfoFeature
        public var runtimeFields: Elastic.Elasticsearch.XpackInfoFeature?

        @inline(never)
        public init(
            aggregateMetric: Elastic.Elasticsearch.XpackInfoFeature,
            analytics: Elastic.Elasticsearch.XpackInfoFeature,
            ccr: Elastic.Elasticsearch.XpackInfoFeature,
            columnar: Elastic.Elasticsearch.XpackInfoFeature,
            dataStreams: Elastic.Elasticsearch.XpackInfoFeature,
            dataTiers: Elastic.Elasticsearch.XpackInfoFeature,
            enrich: Elastic.Elasticsearch.XpackInfoFeature,
            enterpriseSearch: Elastic.Elasticsearch.XpackInfoFeature,
            eql: Elastic.Elasticsearch.XpackInfoFeature,
            esql: Elastic.Elasticsearch.XpackInfoFeature,
            graph: Elastic.Elasticsearch.XpackInfoFeature,
            gpuVectorIndexing: Elastic.Elasticsearch.XpackInfoFeature,
            ilm: Elastic.Elasticsearch.XpackInfoFeature,
            logstash: Elastic.Elasticsearch.XpackInfoFeature,
            logsdb: Elastic.Elasticsearch.XpackInfoFeature,
            logsdbColumnar: Elastic.Elasticsearch.XpackInfoFeature,
            ml: Elastic.Elasticsearch.XpackInfoFeature,
            monitoring: Elastic.Elasticsearch.XpackInfoFeature,
            rollup: Elastic.Elasticsearch.XpackInfoFeature,
            searchableSnapshots: Elastic.Elasticsearch.XpackInfoFeature,
            security: Elastic.Elasticsearch.XpackInfoFeature,
            slm: Elastic.Elasticsearch.XpackInfoFeature,
            spatial: Elastic.Elasticsearch.XpackInfoFeature,
            sql: Elastic.Elasticsearch.XpackInfoFeature,
            transform: Elastic.Elasticsearch.XpackInfoFeature,
            universalProfiling: Elastic.Elasticsearch.XpackInfoFeature,
            votingOnly: Elastic.Elasticsearch.XpackInfoFeature,
            watcher: Elastic.Elasticsearch.XpackInfoFeature,
            archive: Elastic.Elasticsearch.XpackInfoFeature,
            runtimeFields: Elastic.Elasticsearch.XpackInfoFeature? = nil
        ) {
            self.aggregateMetric = aggregateMetric
            self.analytics = analytics
            self.ccr = ccr
            self.columnar = columnar
            self.dataStreams = dataStreams
            self.dataTiers = dataTiers
            self.enrich = enrich
            self.enterpriseSearch = enterpriseSearch
            self.eql = eql
            self.esql = esql
            self.graph = graph
            self.gpuVectorIndexing = gpuVectorIndexing
            self.ilm = ilm
            self.logstash = logstash
            self.logsdb = logsdb
            self.logsdbColumnar = logsdbColumnar
            self.ml = ml
            self.monitoring = monitoring
            self.rollup = rollup
            self.searchableSnapshots = searchableSnapshots
            self.security = security
            self.slm = slm
            self.spatial = spatial
            self.sql = sql
            self.transform = transform
            self.universalProfiling = universalProfiling
            self.votingOnly = votingOnly
            self.watcher = watcher
            self.archive = archive
            self.runtimeFields = runtimeFields
        }
    }
}
