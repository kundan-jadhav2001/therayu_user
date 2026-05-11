import 'package:flutter/material.dart';
import 'package:therayu_user/components/cards/review_card.dart';
import 'package:therayu_user/components/loading_state/loading_reviews_state.dart';
import 'package:therayu_user/models/responses/doctor_profile_response_model.dart';

class DoctorReviewScreen extends StatelessWidget {
  final List<ReviewModel>? reviews;
  final bool isLoading;
  const DoctorReviewScreen({
    super.key,
    required this.reviews,
    this.isLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? LoadingReviewsState()
        : reviews == null
        ? Center(child: Text("No Doctor Data!"))
        : _buildReviewList(reviews!);
  }

  Widget _buildReviewList(List<ReviewModel> reviews) {
    return reviews.isEmpty
        ? Center(child: Text("No reviews yet!"))
        : ListView.builder(
            shrinkWrap: true,
            itemCount: reviews.length,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            itemBuilder: (context, index) {
              final review = reviews[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ReviewCard(review: review),
              );
            },
          );
  }
}
