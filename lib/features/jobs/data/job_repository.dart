import '../data/job_model.dart';
import '../../../core/api/api_client.dart';

class JobRepository {
  final ApiClient _apiClient;

  JobRepository(this._apiClient);

  Future<List<JobModel>> getAllJobs() async {
    final response = await _apiClient.get('/jobs');

    final List data = response.data;

    return data.map((job) => JobModel.fromJson(job)).toList();
  }

  Future<void> applyToJob(String jobId) async {
    await _apiClient.post('/applications/$jobId');
  }
}
