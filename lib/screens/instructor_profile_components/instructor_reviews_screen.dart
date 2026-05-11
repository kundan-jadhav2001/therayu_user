import 'package:flutter/material.dart';
import 'package:therayu_user/components/cards/review_card.dart';
import 'package:therayu_user/components/loading_state/loading_reviews_state.dart';
import 'package:therayu_user/models/review_model.dart';

class InstructorReviewsScreen extends StatelessWidget {
  final List<ReviewModel>? reviews;
  final bool isLoading;
  const InstructorReviewsScreen({
    super.key,
    this.reviews,
    this.isLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return LoadingReviewsState();
    }
    if (!isLoading && reviews == null) {
      return Center(child: Text("No Data Found!"));
    }
    return Center(child: Text("No Data Found!"));
    // return _buildReviewList(reviews!);
  }

  // Widget _buildReviewList(List<ReviewModel> reviews) {
  //   return ListView.builder(
  //     shrinkWrap: true,
  //     itemCount: reviews.length,
  //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
  //     itemBuilder: (context, index) {
  //       final review = reviews[index];
  //       return Padding(
  //         padding: const EdgeInsets.only(bottom: 16.0),
  //         child: ReviewCard(review: review),
  //       );
  //     },
  //   );
  // }
}
