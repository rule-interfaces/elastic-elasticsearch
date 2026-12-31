public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cluster {
    public struct Reroute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var reroute: Elastic.Elasticsearch.Path.Cluster.Reroute { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.Reroute {
    public func callAsFunction(
        dryRun: Bool? = nil,
        explain: Bool? = nil,
        metric: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery.Metric? = nil,
        retryFailed: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        commands: [Elastic.Elasticsearch.ClusterRerouteCommand]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Reroute.Reply.CallAsFunction {
        try await self.contract.cluster.reroute(
            ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery(
                dryRun: dryRun,
                explain: explain,
                metric: metric,
                retryFailed: retryFailed,
                masterTimeout: masterTimeout,
                timeout: timeout
            ),
            ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunction(commands: commands)
        )
    }
}
