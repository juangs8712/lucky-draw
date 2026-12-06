part of 'announcement_cubit.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum FormStatus { initializing, empty, ready }
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AnnouncementState {
  final List<Widget> widgets;
  final List<String> links;
  final Widget? selectedWidget;
  final String? selectedLink;
  final int index;
  final FormStatus status;
  // -----------------------------------------------------
  AnnouncementState({
    this.widgets = const[],
    this.links = const[],
    this.selectedWidget,
    this.selectedLink,
    this.index = -1,
    this.status = FormStatus.initializing,
  });

  // -----------------------------------------------------
  AnnouncementState copyWith({
    List<Widget>? widgets,
    List<String>? links,
    Widget? selectedWidget,
    String? selectedLink,
    int? index,
    FormStatus? status,
  }) =>  AnnouncementState(
      widgets        : widgets        ?? this.widgets,
      links          : links          ?? this.links,
      selectedWidget : selectedWidget ?? this.selectedWidget,
      selectedLink   : selectedLink   ?? this.selectedLink  ,
      index          : index          ?? this.index,
      status         : status         ?? this.status,
    );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~