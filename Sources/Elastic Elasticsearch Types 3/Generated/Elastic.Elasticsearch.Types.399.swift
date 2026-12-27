public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesClusterStateUpdate: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var computationTime: Elastic.Elasticsearch.Duration?
        public var computationTimeMillis: Int64?
        public var publicationTime: Elastic.Elasticsearch.Duration?
        public var publicationTimeMillis: Int64?
        public var contextConstructionTime: Elastic.Elasticsearch.Duration?
        public var contextConstructionTimeMillis: Int64?
        public var commitTime: Elastic.Elasticsearch.Duration?
        public var commitTimeMillis: Int64?
        public var completionTime: Elastic.Elasticsearch.Duration?
        public var completionTimeMillis: Int64?
        public var masterApplyTime: Elastic.Elasticsearch.Duration?
        public var masterApplyTimeMillis: Int64?
        public var notificationTime: Elastic.Elasticsearch.Duration?
        public var notificationTimeMillis: Int64?

        public init(
            count: Int64,
            computationTime: Elastic.Elasticsearch.Duration? = nil,
            computationTimeMillis: Int64? = nil,
            publicationTime: Elastic.Elasticsearch.Duration? = nil,
            publicationTimeMillis: Int64? = nil,
            contextConstructionTime: Elastic.Elasticsearch.Duration? = nil,
            contextConstructionTimeMillis: Int64? = nil,
            commitTime: Elastic.Elasticsearch.Duration? = nil,
            commitTimeMillis: Int64? = nil,
            completionTime: Elastic.Elasticsearch.Duration? = nil,
            completionTimeMillis: Int64? = nil,
            masterApplyTime: Elastic.Elasticsearch.Duration? = nil,
            masterApplyTimeMillis: Int64? = nil,
            notificationTime: Elastic.Elasticsearch.Duration? = nil,
            notificationTimeMillis: Int64? = nil
        ) {
            self.count = count
            self.computationTime = computationTime
            self.computationTimeMillis = computationTimeMillis
            self.publicationTime = publicationTime
            self.publicationTimeMillis = publicationTimeMillis
            self.contextConstructionTime = contextConstructionTime
            self.contextConstructionTimeMillis = contextConstructionTimeMillis
            self.commitTime = commitTime
            self.commitTimeMillis = commitTimeMillis
            self.completionTime = completionTime
            self.completionTimeMillis = completionTimeMillis
            self.masterApplyTime = masterApplyTime
            self.masterApplyTimeMillis = masterApplyTimeMillis
            self.notificationTime = notificationTime
            self.notificationTimeMillis = notificationTimeMillis
        }
    }
}
