// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BookModelAdapter extends TypeAdapter<BookModel> {
  @override
  final int typeId = 0;

  @override
  BookModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BookModel(
      id: fields[0] as String,
      title: fields[1] as String,
      author: fields[2] as String,
      category: fields[3] as String,
      pdfUrl: fields[4] as String?,
      coverColor: fields[5] as String?,
      arabicTitle: fields[6] as String?,
      currentPage: fields[7] as int,
      totalPages: fields[8] as int,
      isRead: fields[9] as bool,
      isFavorite: fields[10] as bool,
      addedDate: fields[11] as DateTime,
      description: fields[12] as String?,
      moods: (fields[13] as List).cast<String>(),
      userRating: fields[14] as int?,
      notes: fields[15] as String?,
      language: fields[16] as String?,
      thumbnailUrl: fields[17] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, BookModel obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.author)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.pdfUrl)
      ..writeByte(5)
      ..write(obj.coverColor)
      ..writeByte(6)
      ..write(obj.arabicTitle)
      ..writeByte(7)
      ..write(obj.currentPage)
      ..writeByte(8)
      ..write(obj.totalPages)
      ..writeByte(9)
      ..write(obj.isRead)
      ..writeByte(10)
      ..write(obj.isFavorite)
      ..writeByte(11)
      ..write(obj.addedDate)
      ..writeByte(12)
      ..write(obj.description)
      ..writeByte(13)
      ..write(obj.moods)
      ..writeByte(14)
      ..write(obj.userRating)
      ..writeByte(15)
      ..write(obj.notes)
      ..writeByte(16)
      ..write(obj.language)
      ..writeByte(17)
      ..write(obj.thumbnailUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
