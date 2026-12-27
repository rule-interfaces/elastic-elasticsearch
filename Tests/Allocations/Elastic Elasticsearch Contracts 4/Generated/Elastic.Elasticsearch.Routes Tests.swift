#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts4.Inference.ChatCompletion.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.ChatCompletion.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.ChatCompletion.Stream.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ChatCompletion.Stream.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.Completion.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.Completion.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.Completion.Stream.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.Completion.Stream.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.Decision.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.Decision.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.RegionPolicy.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.RegionPolicy.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.RegionPolicy.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.RegionPolicy.Replace.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.RegionPolicy.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.RegionPolicy.Delete.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.DocumentExtraction.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.DocumentExtraction.Run.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.EmbeddingValue.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.EmbeddingValue.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.All.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.All.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.Rerank.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.Rerank.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.SparseEmbedding.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.SparseEmbedding.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.TextEmbedding.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.TextEmbedding.Run.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.Update.ReplaceInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.Update.ReplaceInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.Update.ReplaceTaskType.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.Update.ReplaceTaskType.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.GetInferenceId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.GetInferenceId.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.InferenceId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.InferenceId.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceInferenceId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceInferenceId.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.DeleteInferenceId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.DeleteInferenceId.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.GetTaskType.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.GetTaskType.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.TaskType.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.TaskType.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.DeleteTaskType.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.DeleteTaskType.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Inference.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAi21InferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAi21InferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAlibabacloudInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAlibabacloudInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAmazonbedrockInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAmazonbedrockInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAmazonsagemakerInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAmazonsagemakerInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAnthropicInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAnthropicInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAzureaistudioInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAzureaistudioInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAzureopenaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAzureopenaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeCohereInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeCohereInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeContextualaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeContextualaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeCustomInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeCustomInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeDeepseekInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeDeepseekInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeElasticsearchInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeElasticsearchInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeElserInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeElserInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeFireworksaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeFireworksaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGoogleaistudioInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGoogleaistudioInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGooglevertexaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGooglevertexaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGroqInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGroqInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeHuggingfaceInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeHuggingfaceInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeJinaaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeJinaaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeLlamaInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeLlamaInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeMistralInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeMistralInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeNvidiaInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeNvidiaInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeOpenaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeOpenaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeOpenshiftaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeOpenshiftaiInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeVoyageaiInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeVoyageaiInferenceId.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeWatsonxInferenceId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeWatsonxInferenceId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Ingest.Geoip.Database.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Geoip.Database.GetId.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Geoip.Database.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Geoip.Database.Replace.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Geoip.Database.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Geoip.Database.Delete.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Geoip.Database.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Geoip.Database.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Geoip.Stats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Geoip.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.IpLocation.Database.GetId.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.GetId.route)
            }
            Self.record("ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Replace.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Delete.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Query.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.GetId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.GetId.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Id.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Id.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.GetId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.GetId.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.Replace.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.Delete.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Pipeline.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Pipeline.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Processor.Grok.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Processor.Grok.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Simulate.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Simulate.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Simulate.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Simulate.Query.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Simulate.GetIndex.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Simulate.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts4.Ingest.Simulate.Index.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts4.Ingest.Simulate.Index.route) }
            Self.record("ElasticElasticsearchContracts4.KnnEval.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.KnnEval.Get.route) }
            Self.record("ElasticElasticsearchContracts4.KnnEval.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.KnnEval.Run.route) }
            Self.record("ElasticElasticsearchContracts4.License.BasicStatus.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.BasicStatus.Get.route) }
            Self.record("ElasticElasticsearchContracts4.License.TrialStatus.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.TrialStatus.Get.route) }
            Self.record("ElasticElasticsearchContracts4.License.StartBasic.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.StartBasic.Run.route) }
            Self.record("ElasticElasticsearchContracts4.License.StartTrial.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.StartTrial.Run.route) }
            Self.record("ElasticElasticsearchContracts4.License.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.Get.route) }
            Self.record("ElasticElasticsearchContracts4.License.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.Create.route) }
            Self.record("ElasticElasticsearchContracts4.License.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.Replace.route) }
            Self.record("ElasticElasticsearchContracts4.License.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.License.Delete.route) }
            Self.record("ElasticElasticsearchContracts4.Logstash.Pipeline.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Logstash.Pipeline.GetId.route) }
            Self.record("ElasticElasticsearchContracts4.Logstash.Pipeline.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Logstash.Pipeline.Replace.route) }
            Self.record("ElasticElasticsearchContracts4.Logstash.Pipeline.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Logstash.Pipeline.Delete.route) }
            Self.record("ElasticElasticsearchContracts4.Logstash.Pipeline.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Logstash.Pipeline.Get.route) }
            Self.record("ElasticElasticsearchContracts4.Mget.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Mget.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts4.Mget.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts4.Mget.Query.route) }
            Self.record("ElasticElasticsearchContracts4.Mget.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Mget.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts4.Mget.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts4.Mget.Index.route) }
        }
    }
#endif
