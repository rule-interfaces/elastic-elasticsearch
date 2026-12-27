public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesRepositoryMeteringInformation: Hashable, Sendable, JSON.Coded {
        public var repositoryName: String
        public var repositoryType: String
        public var repositoryLocation: Elastic.Elasticsearch.NodesRepositoryLocation
        public var repositoryEphemeralId: String
        public var repositoryStartedAt: Int64
        public var archived: Bool
        public var requestCounts: Elastic.Elasticsearch.NodesRequestCounts
        public var repositoryStoppedAt: Int64?
        public var clusterVersion: Int64?

        public init(
            repositoryName: String,
            repositoryType: String,
            repositoryLocation: Elastic.Elasticsearch.NodesRepositoryLocation,
            repositoryEphemeralId: String,
            repositoryStartedAt: Int64,
            archived: Bool,
            requestCounts: Elastic.Elasticsearch.NodesRequestCounts,
            repositoryStoppedAt: Int64? = nil,
            clusterVersion: Int64? = nil
        ) {
            self.repositoryName = repositoryName
            self.repositoryType = repositoryType
            self.repositoryLocation = repositoryLocation
            self.repositoryEphemeralId = repositoryEphemeralId
            self.repositoryStartedAt = repositoryStartedAt
            self.archived = archived
            self.requestCounts = requestCounts
            self.repositoryStoppedAt = repositoryStoppedAt
            self.clusterVersion = clusterVersion
        }
    }
}
