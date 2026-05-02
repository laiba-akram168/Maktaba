import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/surah.dart';
import '../entities/ayah.dart';

abstract class QuranRepository {
  Future<Either<Failure, List<Surah>>> getSurahList();
  Future<Either<Failure, Surah>> getSurahDetail(int surahNumber);
  Future<Either<Failure, Ayah>> getAyah(int surahNumber, int ayahNumber);
}
