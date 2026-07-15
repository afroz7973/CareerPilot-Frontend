import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../data/job_model.dart';
import '../data/job_repository.dart';

// ================= EVENTS =================

abstract class JobEvent extends Equatable {
  const JobEvent();

  @override
  List<Object?> get props => [];
}

class JobsFetchRequested extends JobEvent {
  const JobsFetchRequested();
}

class JobApplyRequested extends JobEvent {
  final String jobId;

  const JobApplyRequested(this.jobId);

  @override
  List<Object?> get props => [jobId];
}

// ================= STATES =================

abstract class JobState extends Equatable {
  const JobState();

  @override
  List<Object?> get props => [];
}

class JobsInitial extends JobState {}

class JobsLoading extends JobState {}

class JobsLoaded extends JobState {
  final List<JobModel> jobs;

  const JobsLoaded(this.jobs);

  @override
  List<Object?> get props => [jobs];
}

class JobsError extends JobState {
  final String message;

  const JobsError(this.message);

  @override
  List<Object?> get props => [message];
}

class JobApplySuccess extends JobState {}

class JobApplyFailure extends JobState {
  final String message;

  const JobApplyFailure(this.message);

  @override
  List<Object?> get props => [message];
}

// ================= BLOC =================

class JobBloc extends Bloc<JobEvent, JobState> {
  final JobRepository _jobRepository;

  JobBloc(this._jobRepository) : super(JobsInitial()) {
    on<JobsFetchRequested>(_onFetchJobs);

    on<JobApplyRequested>(_onApplyJob);
  }

  Future<void> _onFetchJobs(
    JobsFetchRequested event,
    Emitter<JobState> emit,
  ) async {
    try {
      emit(JobsLoading());

      final jobs = await _jobRepository.getAllJobs();

      emit(JobsLoaded(jobs));
    } catch (e) {
      emit(JobsError(e.toString()));
    }
  }

  Future<void> _onApplyJob(
    JobApplyRequested event,
    Emitter<JobState> emit,
  ) async {
    try {
      await _jobRepository.applyToJob(event.jobId);

      emit(JobApplySuccess());
    } catch (e) {
      emit(JobApplyFailure(e.toString()));
    }
  }
}
