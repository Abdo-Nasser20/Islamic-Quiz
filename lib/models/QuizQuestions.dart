class QuizQuestion{
 final String text;
 final List<String> answers;
  QuizQuestion( this.text,  this.answers);
  List<String> get Shuffledanswers{
    final shuffledlist=List.of(answers);
    shuffledlist.shuffle();
    return shuffledlist;
  }
}