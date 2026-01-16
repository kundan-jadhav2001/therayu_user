import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/instructor/instructor_bloc.dart';
import 'package:therayu_user/blocs/instructor/instructor_event.dart';
import 'package:therayu_user/blocs/instructor/instructor_state.dart';
import 'package:therayu_user/components/cards/review_card.dart';
import 'package:therayu_user/utils/colors.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InstructorBloc, InstructorState>(
      buildWhen: (p, c) =>
          p.reviews != c.reviews ||
          p.isReviewsLoading != c.isReviewsLoading ||
          p.error != c.error,
      builder: (context, state) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_buildReviewsSection(context, state)],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReviewsSection(BuildContext context, InstructorState state) {
    // Error State
    if (state.error != null && !state.isReviewsLoading) {
      return _buildErrorState(context);
    }

    // Loading State
    if (state.isReviewsLoading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 20,
            width: 120,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(3, (index) => _buildReviewCardLoading()),
        ],
      );
    }

    final reviews = state.reviews;

    // Empty State
    if (reviews.isEmpty) {
      return _buildEmptyState();
    }

    // Success State
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...reviews.map(
          (review) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ReviewCard(review: review),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewCardLoading() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F1F1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 16,
                      width: 120,
                      decoration: BoxDecoration(
                        color: const Color(inactiveColor).withAlpha(40),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 14,
                      width: 80,
                      decoration: BoxDecoration(
                        color: const Color(inactiveColor).withAlpha(40),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 14,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 14,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 14,
            width: 200,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: [
            Icon(
              Icons.rate_review_outlined,
              size: 64,
              color: const Color(primaryColor).withAlpha(128),
            ),
            const SizedBox(height: 16),
            const Text(
              'No Reviews Yet',
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(primaryColor),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Be the first to review this instructor!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(primaryColor).withAlpha(179),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Failed to Load Reviews',
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(primaryColor),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Something went wrong while loading reviews',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xFF797373),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                context.read<InstructorBloc>().add(LoadInstructorDetails('1'));
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(secondaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              icon: const Icon(Icons.refresh, size: 20),
              label: const Text(
                'Retry',
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
