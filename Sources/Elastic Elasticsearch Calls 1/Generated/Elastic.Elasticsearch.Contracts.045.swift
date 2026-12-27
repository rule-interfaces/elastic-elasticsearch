public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Tasks: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var tasks: Elastic.Elasticsearch.Path.Cat.Tasks { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Tasks {
    public func list(
        actions: [String]? = nil,
        detailed: Bool? = nil,
        nodes: [String]? = nil,
        parentTaskId: String? = nil,
        h: Elastic.Elasticsearch.CatTypesCatTasksColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        timeout: String? = nil,
        waitForCompletion: Bool? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTasksTasksRecord] {
        try await self.contract.cat.tasks.list(
            ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery(
                actions: actions,
                detailed: detailed,
                nodes: nodes,
                parentTaskId: parentTaskId,
                h: h,
                s: s,
                timeout: timeout,
                waitForCompletion: waitForCompletion,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
