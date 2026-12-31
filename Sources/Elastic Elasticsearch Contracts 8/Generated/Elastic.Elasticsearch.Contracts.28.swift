public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8.Xpack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts8.Xpack.Usage.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Xpack.Usage.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts8.Xpack.Usage: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Xpack.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_xpack/usage"
        HTTP.Query.form(ElasticElasticsearchContracts8.Xpack.Usage.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Xpack.Usage {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Xpack.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts8.Xpack.Usage {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Xpack.Usage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var aggregateMetric: Elastic.Elasticsearch.XpackUsageBase
        public var analytics: Elastic.Elasticsearch.XpackUsageAnalytics
        public var archive: Elastic.Elasticsearch.XpackUsageArchive
        public var watcher: Elastic.Elasticsearch.XpackUsageWatcher
        public var ccr: Elastic.Elasticsearch.XpackUsageCcr
        public var dataTiers: Elastic.Elasticsearch.XpackUsageDataTiers
        public var eql: Elastic.Elasticsearch.XpackUsageEql
        public var esql: Elastic.Elasticsearch.XpackUsageEsql
        public var graph: Elastic.Elasticsearch.XpackUsageBase
        public var ilm: Elastic.Elasticsearch.XpackUsageIlm
        public var logstash: Elastic.Elasticsearch.XpackUsageBase
        public var ml: Elastic.Elasticsearch.XpackUsageMachineLearning
        public var monitoring: Elastic.Elasticsearch.XpackUsageMonitoring
        public var rollup: Elastic.Elasticsearch.XpackUsageBase
        public var spatial: Elastic.Elasticsearch.XpackUsageBase
        public var searchableSnapshots: Elastic.Elasticsearch.XpackUsageSearchableSnapshots
        public var security: Elastic.Elasticsearch.XpackUsageSecurity
        public var slm: Elastic.Elasticsearch.XpackUsageSlm
        public var sql: Elastic.Elasticsearch.XpackUsageSql
        public var transform: Elastic.Elasticsearch.XpackUsageBase
        public var votingOnly: Elastic.Elasticsearch.XpackUsageBase
        public var columnar: Elastic.Elasticsearch.XpackUsageIndexModeUsage?
        public var dataFrame: Elastic.Elasticsearch.XpackUsageBase?
        public var dataScience: Elastic.Elasticsearch.XpackUsageBase?
        public var dataLifecycle: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleUsage?
        public var dataStreams: Elastic.Elasticsearch.XpackUsageDataStreams?
        public var enrich: Elastic.Elasticsearch.XpackUsageBase?
        public var flattened: Elastic.Elasticsearch.XpackUsageFlattened?
        public var gpuVectorIndexing: Elastic.Elasticsearch.XpackUsageGpuVectorIndexing?
        public var healthApi: Elastic.Elasticsearch.XpackUsageHealthStatistics?
        public var logging: Elastic.Elasticsearch.XpackUsageLogging?
        public var logsdbColumnar: Elastic.Elasticsearch.XpackUsageIndexModeUsage?
        public var runtimeFields: Elastic.Elasticsearch.XpackUsageRuntimeFieldTypes?
        public var vectors: Elastic.Elasticsearch.XpackUsageVector?
        public var vectordbDocument: Elastic.Elasticsearch.XpackUsageVectorDbDocument?
        public var vectordbColumnar: Elastic.Elasticsearch.XpackUsageVectorDbColumnar?

        @inline(never)
        public init(
            aggregateMetric: Elastic.Elasticsearch.XpackUsageBase,
            analytics: Elastic.Elasticsearch.XpackUsageAnalytics,
            archive: Elastic.Elasticsearch.XpackUsageArchive,
            watcher: Elastic.Elasticsearch.XpackUsageWatcher,
            ccr: Elastic.Elasticsearch.XpackUsageCcr,
            dataTiers: Elastic.Elasticsearch.XpackUsageDataTiers,
            eql: Elastic.Elasticsearch.XpackUsageEql,
            esql: Elastic.Elasticsearch.XpackUsageEsql,
            graph: Elastic.Elasticsearch.XpackUsageBase,
            ilm: Elastic.Elasticsearch.XpackUsageIlm,
            logstash: Elastic.Elasticsearch.XpackUsageBase,
            ml: Elastic.Elasticsearch.XpackUsageMachineLearning,
            monitoring: Elastic.Elasticsearch.XpackUsageMonitoring,
            rollup: Elastic.Elasticsearch.XpackUsageBase,
            spatial: Elastic.Elasticsearch.XpackUsageBase,
            searchableSnapshots: Elastic.Elasticsearch.XpackUsageSearchableSnapshots,
            security: Elastic.Elasticsearch.XpackUsageSecurity,
            slm: Elastic.Elasticsearch.XpackUsageSlm,
            sql: Elastic.Elasticsearch.XpackUsageSql,
            transform: Elastic.Elasticsearch.XpackUsageBase,
            votingOnly: Elastic.Elasticsearch.XpackUsageBase,
            columnar: Elastic.Elasticsearch.XpackUsageIndexModeUsage? = nil,
            dataFrame: Elastic.Elasticsearch.XpackUsageBase? = nil,
            dataScience: Elastic.Elasticsearch.XpackUsageBase? = nil,
            dataLifecycle: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleUsage? = nil,
            dataStreams: Elastic.Elasticsearch.XpackUsageDataStreams? = nil,
            enrich: Elastic.Elasticsearch.XpackUsageBase? = nil,
            flattened: Elastic.Elasticsearch.XpackUsageFlattened? = nil,
            gpuVectorIndexing: Elastic.Elasticsearch.XpackUsageGpuVectorIndexing? = nil,
            healthApi: Elastic.Elasticsearch.XpackUsageHealthStatistics? = nil,
            logging: Elastic.Elasticsearch.XpackUsageLogging? = nil,
            logsdbColumnar: Elastic.Elasticsearch.XpackUsageIndexModeUsage? = nil,
            runtimeFields: Elastic.Elasticsearch.XpackUsageRuntimeFieldTypes? = nil,
            vectors: Elastic.Elasticsearch.XpackUsageVector? = nil,
            vectordbDocument: Elastic.Elasticsearch.XpackUsageVectorDbDocument? = nil,
            vectordbColumnar: Elastic.Elasticsearch.XpackUsageVectorDbColumnar? = nil
        ) {
            self.aggregateMetric = aggregateMetric
            self.analytics = analytics
            self.archive = archive
            self.watcher = watcher
            self.ccr = ccr
            self.dataTiers = dataTiers
            self.eql = eql
            self.esql = esql
            self.graph = graph
            self.ilm = ilm
            self.logstash = logstash
            self.ml = ml
            self.monitoring = monitoring
            self.rollup = rollup
            self.spatial = spatial
            self.searchableSnapshots = searchableSnapshots
            self.security = security
            self.slm = slm
            self.sql = sql
            self.transform = transform
            self.votingOnly = votingOnly
            self.columnar = columnar
            self.dataFrame = dataFrame
            self.dataScience = dataScience
            self.dataLifecycle = dataLifecycle
            self.dataStreams = dataStreams
            self.enrich = enrich
            self.flattened = flattened
            self.gpuVectorIndexing = gpuVectorIndexing
            self.healthApi = healthApi
            self.logging = logging
            self.logsdbColumnar = logsdbColumnar
            self.runtimeFields = runtimeFields
            self.vectors = vectors
            self.vectordbDocument = vectordbDocument
            self.vectordbColumnar = vectordbColumnar
        }
    }
}
