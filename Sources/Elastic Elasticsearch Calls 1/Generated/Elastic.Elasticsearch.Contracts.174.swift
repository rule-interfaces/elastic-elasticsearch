import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Forcemerge: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var forcemerge: Elastic.Elasticsearch.Path.Forcemerge { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Forcemerge {
    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flush: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        maxNumSegments: Int64? = nil,
        onlyExpungeDeletes: Bool? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesForcemergeForceMergeResponseBody {
        try await self.contract.forcemerge(
            ElasticElasticsearchContracts3.Forcemerge.RequestValues.CallAsFunctionQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flush: flush,
                ignoreUnavailable: ignoreUnavailable,
                maxNumSegments: maxNumSegments,
                onlyExpungeDeletes: onlyExpungeDeletes,
                waitForCompletion: waitForCompletion
            )
        )
    }
}
