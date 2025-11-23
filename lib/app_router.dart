import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/activity_detail_page.dart';
import 'pages/session_qty_page.dart';
import 'pages/home_page.dart';
import 'pages/activity_list_page.dart';
import 'pages/date_select_page.dart';
import 'pages/checkout_page.dart';
import 'pages/booking_complete_page.dart';

import 'models/activity.dart'; 


final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/activities',
      name: 'activities',
      builder: (context, state) => const ActivityListPage(),
    ),
    GoRoute(
      path: '/activity/:id',
      name: 'activity_detail',
      builder: (context, state) {
        // 목록 화면에서 넘겨준 Activity 객체
        final activity = state.extra as Activity;

        return ActivityDetailPage(activity: activity);
      },
    ),

    GoRoute(
      path: '/activity/:id/people',
      name: 'activity_people',
      builder: (context, state) {
        final idStr = state.pathParameters['id']!;
        final id = int.tryParse(idStr) ?? 0;
        return SessionQtyPage(activityId: id);
      },
    ),
    GoRoute(
      path: '/activity/:id/date',
      name: 'activity_date',
      builder: (context, state) {
        final idStr = state.pathParameters['id']!;
        final id = int.tryParse(idStr) ?? 0;

        final countStr = state.uri.queryParameters['count']!;
        final count = int.tryParse(countStr) ?? 1;

        return DateSelectPage(activityId: id, count: count);
      },
    ),
    
    GoRoute(
      path: '/checkout',
      name: 'checkout',
      builder: (context, state) {
        final activityIdStr = state.uri.queryParameters['activityId'] ?? '0';
        final countStr      = state.uri.queryParameters['count'] ?? '1';
        final dateStr       = state.uri.queryParameters['date'];

        final activityId = int.tryParse(activityIdStr) ?? 0;
        final count      = int.tryParse(countStr) ?? 1;
        DateTime? date;
        if (dateStr != null) {
          date = DateTime.tryParse(dateStr);
        }

        return CheckoutPage(
          activityId: activityId,
          count: count,
          date: date,
        );
      },
    ),

    GoRoute(
      path: '/booking-complete',
      name: 'booking_complete',
      builder: (context, state) {
        final activityId =
            int.tryParse(state.uri.queryParameters['activityId'] ?? '0') ?? 0;
        final count =
            int.tryParse(state.uri.queryParameters['count'] ?? '1') ?? 1;

        final dateStr = state.uri.queryParameters['date'];
        DateTime? date;
        if (dateStr != null && dateStr.isNotEmpty) {
          date = DateTime.tryParse(dateStr);
        }

        return BookingCompletePage(
          activityId: activityId,
          count: count,
          date: date,
        );
      },
    ),
  ],
);
