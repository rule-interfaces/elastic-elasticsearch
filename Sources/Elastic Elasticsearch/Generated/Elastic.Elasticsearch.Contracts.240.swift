public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct ForgetFollower: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var forgetFollower: Elastic.Elasticsearch.Path.Item.Ccr.ForgetFollower { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.ForgetFollower {
    public func callAsFunction(
        timeout: String? = nil,
        followerCluster: String? = nil,
        followerIndex: String? = nil,
        followerIndexUuid: String? = nil,
        leaderRemoteCluster: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.ForgetFollower.Reply.CallAsFunction {
        try await self.contract.ccr.forgetFollower(
            index: self.index,
            ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunction(
                followerCluster: followerCluster,
                followerIndex: followerIndex,
                followerIndexUuid: followerIndexUuid,
                leaderRemoteCluster: leaderRemoteCluster
            )
        )
    }
}
