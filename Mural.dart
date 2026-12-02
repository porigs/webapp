import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import 'mural_model.dart';
export 'mural_model.dart';

class MuralWidget extends StatefulWidget {
  const MuralWidget({super.key});

  static String routeName = 'Mural';
  static String routePath = '/mural';

  @override
  State<MuralWidget> createState() => _MuralWidgetState();
}

class _MuralWidgetState extends State<MuralWidget> {
  late MuralModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MuralModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        floatingActionButton: Visibility(
          visible: currentJwtToken != null && currentJwtToken != '',
          child: FloatingActionButton(
            onPressed: () async {
              context.pushNamed(CreateNewWidget.routeName);
            },
            backgroundColor: FlutterFlowTheme.of(context).primary,
            elevation: 10,
            child: Icon(
              Icons.add_rounded,
              color: FlutterFlowTheme.of(context).info,
              size: 24,
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color(0xFF287443),
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30,
            borderWidth: 1,
            buttonSize: 60,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: FutureBuilder<List<MuralRow>>(
            future: MuralTable().querySingleRow(
              queryFn: (q) => q.eqOrNull(
                'id',
                FFAppState().muralSelecionado,
              ),
            ),
            builder: (context, snapshot) {
              // Customize what your widget looks like when it's loading.
              if (!snapshot.hasData) {
                return Center(
                  child: SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                );
              }
              List<MuralRow> textMuralRowList = snapshot.data!;

              final textMuralRow =
                  textMuralRowList.isNotEmpty ? textMuralRowList.first : null;

              return Text(
                valueOrDefault<String>(
                  textMuralRow?.nome,
                  'mural',
                ),
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily:
                          FlutterFlowTheme.of(context).headlineMediumFamily,
                      color: Colors.white,
                      fontSize: 22,
                      letterSpacing: 0.0,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).headlineMediumIsCustom,
                    ),
              );
            },
          ),
          actions: [],
          centerTitle: true,
          elevation: 2,
        ),
        body: SafeArea(
          left: true,
          top: true,
          right: true,
          bottom: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            children: [
              if (responsiveVisibility(
                context: context,
                desktop: false,
              ))
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(10, 0, 10, 0),
                    child: StreamBuilder<List<PanfletoRow>>(
                      stream: _model.mobileSupabaseStream ??= SupaFlow.client
                          .from("panfleto")
                          .stream(primaryKey: ['id', 'mural'])
                          .eqOrNull(
                            'mural',
                            FFAppState().muralSelecionado,
                          )
                          .order('created_at')
                          .map((list) =>
                              list.map((item) => PanfletoRow(item)).toList())
                        ..listen(
                            (List<PanfletoRow> mobilePanfletoRowList) async {
                          _model.gridView2 = await MuralTable().queryRows(
                            queryFn: (q) => q.eqOrNull(
                              'id',
                              FFAppState().muralSelecionado,
                            ),
                          );
                          if (mobilePanfletoRowList.isNotEmpty) {
                            safeSetState(() {});
                          } else {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return AlertDialog(
                                  title: Text('Mural vazio'),
                                  content: Text('Nenhum panfleto encontrado.'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok2'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }

                          safeSetState(() {});
                        }),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Center(
                            child: SizedBox(
                              width: 50,
                              height: 50,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                            ),
                          );
                        }
                        List<PanfletoRow> mobilePanfletoRowList =
                            snapshot.data!;

                        return InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.gridView = await MuralTable().queryRows(
                              queryFn: (q) => q.eqOrNull(
                                'id',
                                FFAppState().muralSelecionado,
                              ),
                            );
                            if (mobilePanfletoRowList.isNotEmpty) {
                              safeSetState(() {});
                            } else {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Mural vazio'),
                                    content:
                                        Text('Nenhum panfleto encontrado.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }

                            safeSetState(() {});
                          },
                          child: GridView.builder(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              15,
                              0,
                              15,
                            ),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15,
                              childAspectRatio: 1,
                            ),
                            scrollDirection: Axis.vertical,
                            itemCount: mobilePanfletoRowList.length,
                            itemBuilder: (context, mobileIndex) {
                              final mobilePanfletoRow =
                                  mobilePanfletoRowList[mobileIndex];
                              return Container(
                                width: 300,
                                height: 300,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: Image.network(
                                      '',
                                    ).image,
                                  ),
                                  borderRadius: BorderRadius.only(),
                                ),
                                child: Container(
                                  width: 300,
                                  height: 300,
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.only(),
                                        child: Image.network(
                                          mobilePanfletoRow.imagem!,
                                          width:
                                              MediaQuery.sizeOf(context).width,
                                          height:
                                              MediaQuery.sizeOf(context).height,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      Align(
                                        alignment: AlignmentDirectional(0, 0),
                                        child: FFButtonWidget(
                                          onPressed: () async {
                                            FFAppState().panfletoSelecionado =
                                                mobilePanfletoRow.id;
                                            safeSetState(() {});

                                            context.pushNamed(
                                                FolhetoWidget.routeName);
                                          },
                                          text: '',
                                          options: FFButtonOptions(
                                            width: 200,
                                            height: 300,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0, 0, 0, 0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0, 0, 0, 0),
                                            color: Color(0x1F4B9846),
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmallFamily,
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmallIsCustom,
                                                    ),
                                            elevation: 0,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          showLoadingIndicator: false,
                                        ),
                                      ),
                                      Align(
                                        alignment: AlignmentDirectional(0, 1),
                                        child: Text(
                                          mobilePanfletoRow.nome!,
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMediumFamily,
                                                color: Colors.black,
                                                fontSize: 20,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMediumIsCustom,
                                              ),
                                        ),
                                      ),
                                      if (FFAppState().nivelUsuario == 2)
                                        Align(
                                          alignment: AlignmentDirectional(
                                              -1.58, -1.29),
                                          child: Padding(
                                            padding: EdgeInsets.all(6),
                                            child: InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onLongPress: () async {
                                                await PanfletoTable().delete(
                                                  matchingRows: (rows) =>
                                                      rows.eqOrNull(
                                                    'id',
                                                    mobilePanfletoRow.id,
                                                  ),
                                                );
                                                FFAppState()
                                                        .panfletoSelecionado =
                                                    mobilePanfletoRow.id;
                                                safeSetState(() {});
                                              },
                                              child: FFButtonWidget(
                                                onPressed: () {
                                                  print('delete pressed ...');
                                                },
                                                text: '',
                                                icon: Icon(
                                                  Icons.delete,
                                                  size: 20,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.218,
                                                  height:
                                                      MediaQuery.sizeOf(context)
                                                              .height *
                                                          0.083,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 0),
                                                  iconAlignment:
                                                      IconAlignment.end,
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0, 0, 0, 0),
                                                  iconColor: Color(0xFFBE0B3C),
                                                  color: Color(0x004B9846),
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .override(
                                                            fontFamily:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmallFamily,
                                                            color: Colors.white,
                                                            letterSpacing: 0.0,
                                                            useGoogleFonts:
                                                                !FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmallIsCustom,
                                                          ),
                                                  elevation: 0,
                                                  borderRadius:
                                                      BorderRadius.circular(0),
                                                ),
                                                showLoadingIndicator: false,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
              if (responsiveVisibility(
                context: context,
                phone: false,
                tablet: false,
                tabletLandscape: false,
              ))
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(10, 20, 10, 0),
                    child: StreamBuilder<List<PanfletoRow>>(
                      stream: _model.pcSupabaseStream ??= SupaFlow.client
                          .from("panfleto")
                          .stream(primaryKey: ['id', 'mural'])
                          .eqOrNull(
                            'mural',
                            FFAppState().muralSelecionado,
                          )
                          .order('created_at')
                          .map((list) =>
                              list.map((item) => PanfletoRow(item)).toList()),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Center(
                            child: SizedBox(
                              width: 50,
                              height: 50,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                            ),
                          );
                        }
                        List<PanfletoRow> pcPanfletoRowList = snapshot.data!;

                        return InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.gridViewPc = await MuralTable().queryRows(
                              queryFn: (q) => q.eqOrNull(
                                'id',
                                FFAppState().muralSelecionado,
                              ),
                            );
                            if (pcPanfletoRowList.isNotEmpty) {
                              safeSetState(() {});
                            } else {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Mural vazio'),
                                    content:
                                        Text('Nenhum panfleto encontrado.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }

                            safeSetState(() {});
                          },
                          child: GridView.builder(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              15,
                              0,
                              15,
                            ),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 6,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 20,
                              childAspectRatio: 1,
                            ),
                            primary: false,
                            scrollDirection: Axis.vertical,
                            itemCount: pcPanfletoRowList.length,
                            itemBuilder: (context, pcIndex) {
                              final pcPanfletoRow = pcPanfletoRowList[pcIndex];
                              return Container(
                                width: MediaQuery.sizeOf(context).width * 0.2,
                                height: MediaQuery.sizeOf(context).height * 0.2,
                                constraints: BoxConstraints(
                                  minWidth:
                                      MediaQuery.sizeOf(context).width * 0,
                                  minHeight:
                                      MediaQuery.sizeOf(context).height * 0,
                                  maxWidth: 0,
                                  maxHeight: 0,
                                ),
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: Image.network(
                                      '',
                                    ).image,
                                  ),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(4),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.1,
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.2,
                                    child: Stack(
                                      children: [
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await Navigator.push(
                                              context,
                                              PageTransition(
                                                type: PageTransitionType.fade,
                                                child:
                                                    FlutterFlowExpandedImageView(
                                                  image: Image.network(
                                                    pcPanfletoRow.imagem!,
                                                    fit: BoxFit.contain,
                                                  ),
                                                  allowRotation: false,
                                                  tag: pcPanfletoRow.imagem!,
                                                  useHeroAnimation: true,
                                                ),
                                              ),
                                            );
                                          },
                                          child: Hero(
                                            tag: pcPanfletoRow.imagem!,
                                            transitionOnUserGestures: true,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.only(),
                                              child: Image.network(
                                                pcPanfletoRow.imagem!,
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                        .width,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                        .height,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: AlignmentDirectional(0, 0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              FFAppState().panfletoSelecionado =
                                                  pcPanfletoRow.id;
                                              safeSetState(() {});

                                              context.pushNamed(
                                                  FolhetoWidget.routeName);
                                            },
                                            text: '',
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                  .width,
                                              height: MediaQuery.sizeOf(context)
                                                  .height,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 0),
                                              color: Color(0x1F4B9846),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmallFamily,
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .titleSmallIsCustom,
                                                      ),
                                              elevation: 0,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            showLoadingIndicator: false,
                                          ),
                                        ),
                                        Align(
                                          alignment: AlignmentDirectional(0, 1),
                                          child: Text(
                                            pcPanfletoRow.nome!,
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: Colors.black,
                                                  fontSize: 20,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                        ),
                                        if (FFAppState().nivelUsuario == 2)
                                          Align(
                                            alignment: AlignmentDirectional(
                                                0.85, 0.95),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 7),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  await PanfletoTable().delete(
                                                    matchingRows: (rows) =>
                                                        rows.eqOrNull(
                                                      'id',
                                                      pcPanfletoRow.id,
                                                    ),
                                                  );
                                                  safeSetState(() {});
                                                },
                                                text: '',
                                                icon: Icon(
                                                  Icons.delete,
                                                  size: 20,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.031,
                                                  height:
                                                      MediaQuery.sizeOf(context)
                                                              .height *
                                                          0.053,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 0),
                                                  iconAlignment:
                                                      IconAlignment.end,
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0, 0, 0, 0),
                                                  iconColor: Color(0xFFBE0B3C),
                                                  color: Color(0x004B9846),
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .override(
                                                            fontFamily:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmallFamily,
                                                            color: Colors.white,
                                                            letterSpacing: 0.0,
                                                            useGoogleFonts:
                                                                !FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmallIsCustom,
                                                          ),
                                                  elevation: 0,
                                                  borderRadius:
                                                      BorderRadius.circular(0),
                                                ),
                                                showLoadingIndicator: false,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
