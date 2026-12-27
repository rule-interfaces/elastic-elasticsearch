import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch.Path.Cluster {
    public struct VotingConfigExclusions: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var votingConfigExclusions: Elastic.Elasticsearch.Path.Cluster.VotingConfigExclusions { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.VotingConfigExclusions {
    public func create(
        nodeNames: Elastic.Elasticsearch.NamesForm? = nil,
        nodeIds: Elastic.Elasticsearch.IdsForm? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.cluster.votingConfigExclusions.create(
            ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request.CreateQuery(nodeNames: nodeNames, nodeIds: nodeIds, masterTimeout: masterTimeout, timeout: timeout)
        )
    }

    public func delete(masterTimeout: String? = nil, waitForRemoval: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.cluster.votingConfigExclusions.delete(
            ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Request.DeleteQuery(masterTimeout: masterTimeout, waitForRemoval: waitForRemoval)
        )
    }
}
