Elasticsearch::Model.client = Elasticsearch::Client.new(
  log: true,
  host: 'localhost:9200',
  transport_options: {
    request: { timeout: 5 }
  }
)