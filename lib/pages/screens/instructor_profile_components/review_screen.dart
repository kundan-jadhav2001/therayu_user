import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/instructor/instructor_bloc.dart';
import 'package:therayu_user/blocs/instructor/instructor_event.dart';
import 'package:therayu_user/blocs/instructor/instructor_state.dart';
import 'package:therayu_user/models/review_model.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:intl/intl.dart';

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
              children: [
                _buildRatingSummary(state),
                const SizedBox(height: 24),
                _buildReviewsSection(context, state),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRatingSummary(InstructorState state) {
    if (state.isReviewsLoading) {
      return _buildRatingSummaryLoading();
    }

    final reviews = state.reviews;
    final averageRating = reviews.isEmpty
        ? 0.0
        : reviews.fold(0.0, (sum, review) => sum + review.rating) / reviews.length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(secondaryColor).withAlpha(26),
            const Color(primaryColor).withAlpha(13),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(secondaryColor).withAlpha(51),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Average Rating
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    averageRating.toStringAsFixed(1),
                    style: const TextStyle(
                      color: Color(primaryColor),
                      fontFamily: "PoppinsRegular",
                      fontWeight: FontWeight.w700,
                      fontSize: 36,
                      letterSpacing: 0,
                    ),
                  ),
                  _buildStarRating(averageRating, size: 20),
                  const SizedBox(height: 4),
                  Text(
                    "Based on ${reviews.length} review${reviews.length != 1 ? 's' : ''}",
                    style: TextStyle(
                      color: const Color(primaryColor).withAlpha(179),
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Rating Distribution
          _buildRatingDistribution(reviews),
        ],
      ),
    );
  }

  Widget _buildRatingSummaryLoading() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(inactiveColor).withAlpha(20),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            width: 60,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 20,
            width: 120,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 12,
            width: 150,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            5,
                (index) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                height: 6,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingDistribution(List<ReviewModel> reviews) {
    return Column(
      children: [
        _buildRatingBar(5, _getRatingCount(reviews, 5), reviews.length),
        const SizedBox(height: 4),
        _buildRatingBar(4, _getRatingCount(reviews, 4), reviews.length),
        const SizedBox(height: 4),
        _buildRatingBar(3, _getRatingCount(reviews, 3), reviews.length),
        const SizedBox(height: 4),
        _buildRatingBar(2, _getRatingCount(reviews, 2), reviews.length),
        const SizedBox(height: 4),
        _buildRatingBar(1, _getRatingCount(reviews, 1), reviews.length),
      ],
    );
  }

  Widget _buildRatingBar(int stars, int count, int total) {
    final percentage = total == 0 ? 0.0 : count / total;

    return Row(
      children: [
        Text(
          "$stars",
          style: const TextStyle(
            color: Color(primaryColor),
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(width: 4),
        const Icon(
          Icons.star,
          size: 14,
          color: Color(0xFFFFB800),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 6,
            decoration: BoxDecoration(
              color: const Color(primaryColor).withAlpha(26),
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB800),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 20,
          child: Text(
            "$count",
            style: TextStyle(
              color: const Color(primaryColor).withAlpha(179),
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  int _getRatingCount(List<ReviewModel> reviews, int stars) {
    return reviews.where((review) => review.rating.round() == stars).length;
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
        Text(
          "Reviews (${reviews.length})",
          style: const TextStyle(
            color: Color(primaryColor),
            fontFamily: "PoppinsRegular",
            fontWeight: FontWeight.w600,
            fontSize: 18,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 16),
        ...reviews.map((review) => Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: _buildReviewCard(review),
        )),
      ],
    );
  }

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 2),
            blurRadius: 8,
            spreadRadius: 0,
            color: const Color(0xFF000000).withAlpha(10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Image
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(secondaryColor).withAlpha(51),
                child: Text(
                  review.userName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Color(secondaryColor),
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                )
              ),
              const SizedBox(width: 12),

              // Name and Rating
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: const TextStyle(
                        color: Color(primaryColor),
                        fontFamily: "PoppinsRegular",
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        _buildStarRating(review.rating, size: 14),
                        const SizedBox(width: 8),
                        Text(
                          review.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Color(primaryColor),
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            letterSpacing: 0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Date
              Text(
                _formatDate(review.createdAt),
                style: TextStyle(
                  color: const Color(primaryColor).withAlpha(128),
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Review Text
          Text(
            review.comment,
            style: TextStyle(
              color: const Color(primaryColor).withAlpha(204),
              fontFamily: "PoppinsRegular",
              fontWeight: FontWeight.w400,
              fontSize: 14,
              letterSpacing: 0,
              height: 1.5,
            ),
          ),
        ],
      ),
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
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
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

  Widget _buildStarRating(double rating, {required double size}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index < rating.floor()) {
          return Icon(
            Icons.star,
            size: size,
            color: const Color(0xFFFFB800),
          );
        } else if (index < rating) {
          return Icon(
            Icons.star_half,
            size: size,
            color: const Color(0xFFFFB800),
          );
        } else {
          return Icon(
            Icons.star_border,
            size: size,
            color: const Color(0xFFFFB800),
          );
        }
      }),
    );
  }

  String _formatDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return '1 day ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks week${weeks > 1 ? 's' : ''} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else {
      return DateFormat('MMM dd, yyyy').format(dateTime);
    }
  }
}