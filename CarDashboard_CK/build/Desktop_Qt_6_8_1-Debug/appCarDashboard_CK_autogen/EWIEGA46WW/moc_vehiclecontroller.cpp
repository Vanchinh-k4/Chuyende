/****************************************************************************
** Meta object code from reading C++ file 'vehiclecontroller.h'
**
** Created by: The Qt Meta Object Compiler version 68 (Qt 6.8.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../vehiclecontroller.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'vehiclecontroller.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 68
#error "This file was generated using the moc from 6.8.1. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN17VehicleControllerE_t {};
} // unnamed namespace


#ifdef QT_MOC_HAS_STRINGDATA
static constexpr auto qt_meta_stringdata_ZN17VehicleControllerE = QtMocHelpers::stringData(
    "VehicleController",
    "QML.Element",
    "auto",
    "tachoAngleChanged",
    "",
    "speedAngleChanged",
    "tachoValueChanged",
    "speedValueChanged",
    "leftTurnActiveChanged",
    "rightTurnActiveChanged",
    "hazardActiveChanged",
    "hiBeamActiveChanged",
    "lowBeamActiveChanged",
    "fogLightActiveChanged",
    "oilActiveChanged",
    "batteryActiveChanged",
    "driveModeChanged",
    "callPopupVisibleChanged",
    "callerNameChanged",
    "callerNumberChanged",
    "callCountdownChanged",
    "missedCallCountChanged",
    "missedCallListChanged",
    "callHistoryListChanged",
    "contactListChanged",
    "callLedActiveChanged",
    "callActiveChanged",
    "callDurationChanged",
    "activeMessagesChanged",
    "unreadMsgCountChanged",
    "allMessagesChanged",
    "msgLedActiveChanged",
    "onCallCountdownTick",
    "onCallDurationTick",
    "onEspSerialReadyRead",
    "setTachoValue",
    "value",
    "maxValue",
    "setSpeedValue",
    "toggleLeftTurn",
    "toggleRightTurn",
    "toggleHazard",
    "toggleHiBeam",
    "toggleLowBeam",
    "toggleFogLight",
    "toggleOil",
    "toggleBattery",
    "setDriveMode",
    "mode",
    "simulateIncomingCall",
    "name",
    "number",
    "startOutgoingCall",
    "answerCall",
    "rejectCall",
    "endCall",
    "clearMissedCalls",
    "removeMissedCall",
    "index",
    "markMissedCallRead",
    "clearCallHistory",
    "removeCallHistory",
    "markCallHistoryRead",
    "simulateMessage",
    "sender",
    "content",
    "dismissMessage",
    "readMessageFromPopup",
    "markMessageRead",
    "markAllMessagesRead",
    "removeMessage",
    "tachoAngle",
    "speedAngle",
    "tachoValue",
    "speedValue",
    "leftTurnActive",
    "rightTurnActive",
    "hazardActive",
    "hiBeamActive",
    "lowBeamActive",
    "fogLightActive",
    "oilActive",
    "batteryActive",
    "driveMode",
    "callPopupVisible",
    "callerName",
    "callerNumber",
    "callCountdown",
    "missedCallCount",
    "missedCallList",
    "QVariantList",
    "callHistoryList",
    "contactList",
    "callLedActive",
    "callActive",
    "callDuration",
    "activeMessages",
    "unreadMsgCount",
    "allMessages",
    "msgLedActive"
);
#else  // !QT_MOC_HAS_STRINGDATA
#error "qtmochelpers.h not found or too old."
#endif // !QT_MOC_HAS_STRINGDATA

Q_CONSTINIT static const uint qt_meta_data_ZN17VehicleControllerE[] = {

 // content:
      12,       // revision
       0,       // classname
       1,   14, // classinfo
      59,   16, // methods
      28,  467, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      28,       // signalCount

 // classinfo: key, value
       1,    2,

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       3,    0,  370,    4, 0x06,   29 /* Public */,
       5,    0,  371,    4, 0x06,   30 /* Public */,
       6,    0,  372,    4, 0x06,   31 /* Public */,
       7,    0,  373,    4, 0x06,   32 /* Public */,
       8,    0,  374,    4, 0x06,   33 /* Public */,
       9,    0,  375,    4, 0x06,   34 /* Public */,
      10,    0,  376,    4, 0x06,   35 /* Public */,
      11,    0,  377,    4, 0x06,   36 /* Public */,
      12,    0,  378,    4, 0x06,   37 /* Public */,
      13,    0,  379,    4, 0x06,   38 /* Public */,
      14,    0,  380,    4, 0x06,   39 /* Public */,
      15,    0,  381,    4, 0x06,   40 /* Public */,
      16,    0,  382,    4, 0x06,   41 /* Public */,
      17,    0,  383,    4, 0x06,   42 /* Public */,
      18,    0,  384,    4, 0x06,   43 /* Public */,
      19,    0,  385,    4, 0x06,   44 /* Public */,
      20,    0,  386,    4, 0x06,   45 /* Public */,
      21,    0,  387,    4, 0x06,   46 /* Public */,
      22,    0,  388,    4, 0x06,   47 /* Public */,
      23,    0,  389,    4, 0x06,   48 /* Public */,
      24,    0,  390,    4, 0x06,   49 /* Public */,
      25,    0,  391,    4, 0x06,   50 /* Public */,
      26,    0,  392,    4, 0x06,   51 /* Public */,
      27,    0,  393,    4, 0x06,   52 /* Public */,
      28,    0,  394,    4, 0x06,   53 /* Public */,
      29,    0,  395,    4, 0x06,   54 /* Public */,
      30,    0,  396,    4, 0x06,   55 /* Public */,
      31,    0,  397,    4, 0x06,   56 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
      32,    0,  398,    4, 0x08,   57 /* Private */,
      33,    0,  399,    4, 0x08,   58 /* Private */,
      34,    0,  400,    4, 0x08,   59 /* Private */,

 // methods: name, argc, parameters, tag, flags, initial metatype offsets
      35,    2,  401,    4, 0x02,   60 /* Public */,
      38,    2,  406,    4, 0x02,   63 /* Public */,
      39,    0,  411,    4, 0x02,   66 /* Public */,
      40,    0,  412,    4, 0x02,   67 /* Public */,
      41,    0,  413,    4, 0x02,   68 /* Public */,
      42,    0,  414,    4, 0x02,   69 /* Public */,
      43,    0,  415,    4, 0x02,   70 /* Public */,
      44,    0,  416,    4, 0x02,   71 /* Public */,
      45,    0,  417,    4, 0x02,   72 /* Public */,
      46,    0,  418,    4, 0x02,   73 /* Public */,
      47,    1,  419,    4, 0x02,   74 /* Public */,
      49,    2,  422,    4, 0x02,   76 /* Public */,
      52,    2,  427,    4, 0x02,   79 /* Public */,
      53,    0,  432,    4, 0x02,   82 /* Public */,
      54,    0,  433,    4, 0x02,   83 /* Public */,
      55,    0,  434,    4, 0x02,   84 /* Public */,
      56,    0,  435,    4, 0x02,   85 /* Public */,
      57,    1,  436,    4, 0x02,   86 /* Public */,
      59,    1,  439,    4, 0x02,   88 /* Public */,
      60,    0,  442,    4, 0x02,   90 /* Public */,
      61,    1,  443,    4, 0x02,   91 /* Public */,
      62,    1,  446,    4, 0x02,   93 /* Public */,
      63,    2,  449,    4, 0x02,   95 /* Public */,
      66,    1,  454,    4, 0x02,   98 /* Public */,
      67,    1,  457,    4, 0x02,  100 /* Public */,
      68,    1,  460,    4, 0x02,  102 /* Public */,
      69,    0,  463,    4, 0x02,  104 /* Public */,
      70,    1,  464,    4, 0x02,  105 /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,

 // methods: parameters
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   36,   37,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   36,   37,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,   48,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   50,   51,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   50,   51,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   64,   65,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void, QMetaType::Int,   58,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,   58,

 // properties: name, type, flags, notifyId, revision
      71, QMetaType::Double, 0x00015001, uint(0), 0,
      72, QMetaType::Double, 0x00015001, uint(1), 0,
      73, QMetaType::Double, 0x00015001, uint(2), 0,
      74, QMetaType::Double, 0x00015001, uint(3), 0,
      75, QMetaType::Bool, 0x00015001, uint(4), 0,
      76, QMetaType::Bool, 0x00015001, uint(5), 0,
      77, QMetaType::Bool, 0x00015001, uint(6), 0,
      78, QMetaType::Bool, 0x00015001, uint(7), 0,
      79, QMetaType::Bool, 0x00015001, uint(8), 0,
      80, QMetaType::Bool, 0x00015001, uint(9), 0,
      81, QMetaType::Bool, 0x00015001, uint(10), 0,
      82, QMetaType::Bool, 0x00015001, uint(11), 0,
      83, QMetaType::Int, 0x00015001, uint(12), 0,
      84, QMetaType::Bool, 0x00015001, uint(13), 0,
      85, QMetaType::QString, 0x00015001, uint(14), 0,
      86, QMetaType::QString, 0x00015001, uint(15), 0,
      87, QMetaType::Int, 0x00015001, uint(16), 0,
      88, QMetaType::Int, 0x00015001, uint(17), 0,
      89, 0x80000000 | 90, 0x00015009, uint(18), 0,
      91, 0x80000000 | 90, 0x00015009, uint(19), 0,
      92, 0x80000000 | 90, 0x00015009, uint(20), 0,
      93, QMetaType::Bool, 0x00015001, uint(21), 0,
      94, QMetaType::Bool, 0x00015001, uint(22), 0,
      95, QMetaType::Int, 0x00015001, uint(23), 0,
      96, 0x80000000 | 90, 0x00015009, uint(24), 0,
      97, QMetaType::Int, 0x00015001, uint(25), 0,
      98, 0x80000000 | 90, 0x00015009, uint(26), 0,
      99, QMetaType::Bool, 0x00015001, uint(27), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject VehicleController::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_ZN17VehicleControllerE.offsetsAndSizes,
    qt_meta_data_ZN17VehicleControllerE,
    qt_static_metacall,
    nullptr,
    qt_metaTypeArray<
        // property 'tachoAngle'
        double,
        // property 'speedAngle'
        double,
        // property 'tachoValue'
        double,
        // property 'speedValue'
        double,
        // property 'leftTurnActive'
        bool,
        // property 'rightTurnActive'
        bool,
        // property 'hazardActive'
        bool,
        // property 'hiBeamActive'
        bool,
        // property 'lowBeamActive'
        bool,
        // property 'fogLightActive'
        bool,
        // property 'oilActive'
        bool,
        // property 'batteryActive'
        bool,
        // property 'driveMode'
        int,
        // property 'callPopupVisible'
        bool,
        // property 'callerName'
        QString,
        // property 'callerNumber'
        QString,
        // property 'callCountdown'
        int,
        // property 'missedCallCount'
        int,
        // property 'missedCallList'
        QVariantList,
        // property 'callHistoryList'
        QVariantList,
        // property 'contactList'
        QVariantList,
        // property 'callLedActive'
        bool,
        // property 'callActive'
        bool,
        // property 'callDuration'
        int,
        // property 'activeMessages'
        QVariantList,
        // property 'unreadMsgCount'
        int,
        // property 'allMessages'
        QVariantList,
        // property 'msgLedActive'
        bool,
        // Q_OBJECT / Q_GADGET
        VehicleController,
        // method 'tachoAngleChanged'
        void,
        // method 'speedAngleChanged'
        void,
        // method 'tachoValueChanged'
        void,
        // method 'speedValueChanged'
        void,
        // method 'leftTurnActiveChanged'
        void,
        // method 'rightTurnActiveChanged'
        void,
        // method 'hazardActiveChanged'
        void,
        // method 'hiBeamActiveChanged'
        void,
        // method 'lowBeamActiveChanged'
        void,
        // method 'fogLightActiveChanged'
        void,
        // method 'oilActiveChanged'
        void,
        // method 'batteryActiveChanged'
        void,
        // method 'driveModeChanged'
        void,
        // method 'callPopupVisibleChanged'
        void,
        // method 'callerNameChanged'
        void,
        // method 'callerNumberChanged'
        void,
        // method 'callCountdownChanged'
        void,
        // method 'missedCallCountChanged'
        void,
        // method 'missedCallListChanged'
        void,
        // method 'callHistoryListChanged'
        void,
        // method 'contactListChanged'
        void,
        // method 'callLedActiveChanged'
        void,
        // method 'callActiveChanged'
        void,
        // method 'callDurationChanged'
        void,
        // method 'activeMessagesChanged'
        void,
        // method 'unreadMsgCountChanged'
        void,
        // method 'allMessagesChanged'
        void,
        // method 'msgLedActiveChanged'
        void,
        // method 'onCallCountdownTick'
        void,
        // method 'onCallDurationTick'
        void,
        // method 'onEspSerialReadyRead'
        void,
        // method 'setTachoValue'
        void,
        int,
        int,
        // method 'setSpeedValue'
        void,
        int,
        int,
        // method 'toggleLeftTurn'
        void,
        // method 'toggleRightTurn'
        void,
        // method 'toggleHazard'
        void,
        // method 'toggleHiBeam'
        void,
        // method 'toggleLowBeam'
        void,
        // method 'toggleFogLight'
        void,
        // method 'toggleOil'
        void,
        // method 'toggleBattery'
        void,
        // method 'setDriveMode'
        void,
        int,
        // method 'simulateIncomingCall'
        void,
        const QString &,
        const QString &,
        // method 'startOutgoingCall'
        void,
        const QString &,
        const QString &,
        // method 'answerCall'
        void,
        // method 'rejectCall'
        void,
        // method 'endCall'
        void,
        // method 'clearMissedCalls'
        void,
        // method 'removeMissedCall'
        void,
        int,
        // method 'markMissedCallRead'
        void,
        int,
        // method 'clearCallHistory'
        void,
        // method 'removeCallHistory'
        void,
        int,
        // method 'markCallHistoryRead'
        void,
        int,
        // method 'simulateMessage'
        void,
        const QString &,
        const QString &,
        // method 'dismissMessage'
        void,
        int,
        // method 'readMessageFromPopup'
        void,
        int,
        // method 'markMessageRead'
        void,
        int,
        // method 'markAllMessagesRead'
        void,
        // method 'removeMessage'
        void,
        int
    >,
    nullptr
} };

void VehicleController::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<VehicleController *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->tachoAngleChanged(); break;
        case 1: _t->speedAngleChanged(); break;
        case 2: _t->tachoValueChanged(); break;
        case 3: _t->speedValueChanged(); break;
        case 4: _t->leftTurnActiveChanged(); break;
        case 5: _t->rightTurnActiveChanged(); break;
        case 6: _t->hazardActiveChanged(); break;
        case 7: _t->hiBeamActiveChanged(); break;
        case 8: _t->lowBeamActiveChanged(); break;
        case 9: _t->fogLightActiveChanged(); break;
        case 10: _t->oilActiveChanged(); break;
        case 11: _t->batteryActiveChanged(); break;
        case 12: _t->driveModeChanged(); break;
        case 13: _t->callPopupVisibleChanged(); break;
        case 14: _t->callerNameChanged(); break;
        case 15: _t->callerNumberChanged(); break;
        case 16: _t->callCountdownChanged(); break;
        case 17: _t->missedCallCountChanged(); break;
        case 18: _t->missedCallListChanged(); break;
        case 19: _t->callHistoryListChanged(); break;
        case 20: _t->contactListChanged(); break;
        case 21: _t->callLedActiveChanged(); break;
        case 22: _t->callActiveChanged(); break;
        case 23: _t->callDurationChanged(); break;
        case 24: _t->activeMessagesChanged(); break;
        case 25: _t->unreadMsgCountChanged(); break;
        case 26: _t->allMessagesChanged(); break;
        case 27: _t->msgLedActiveChanged(); break;
        case 28: _t->onCallCountdownTick(); break;
        case 29: _t->onCallDurationTick(); break;
        case 30: _t->onEspSerialReadyRead(); break;
        case 31: _t->setTachoValue((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2]))); break;
        case 32: _t->setSpeedValue((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2]))); break;
        case 33: _t->toggleLeftTurn(); break;
        case 34: _t->toggleRightTurn(); break;
        case 35: _t->toggleHazard(); break;
        case 36: _t->toggleHiBeam(); break;
        case 37: _t->toggleLowBeam(); break;
        case 38: _t->toggleFogLight(); break;
        case 39: _t->toggleOil(); break;
        case 40: _t->toggleBattery(); break;
        case 41: _t->setDriveMode((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 42: _t->simulateIncomingCall((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 43: _t->startOutgoingCall((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 44: _t->answerCall(); break;
        case 45: _t->rejectCall(); break;
        case 46: _t->endCall(); break;
        case 47: _t->clearMissedCalls(); break;
        case 48: _t->removeMissedCall((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 49: _t->markMissedCallRead((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 50: _t->clearCallHistory(); break;
        case 51: _t->removeCallHistory((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 52: _t->markCallHistoryRead((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 53: _t->simulateMessage((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 54: _t->dismissMessage((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 55: _t->readMessageFromPopup((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 56: _t->markMessageRead((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        case 57: _t->markAllMessagesRead(); break;
        case 58: _t->removeMessage((*reinterpret_cast< std::add_pointer_t<int>>(_a[1]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::tachoAngleChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::speedAngleChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::tachoValueChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::speedValueChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 3;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::leftTurnActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 4;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::rightTurnActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 5;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::hazardActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 6;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::hiBeamActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 7;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::lowBeamActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 8;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::fogLightActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 9;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::oilActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 10;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::batteryActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 11;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::driveModeChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 12;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callPopupVisibleChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 13;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callerNameChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 14;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callerNumberChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 15;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callCountdownChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 16;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::missedCallCountChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 17;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::missedCallListChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 18;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callHistoryListChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 19;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::contactListChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 20;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callLedActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 21;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 22;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::callDurationChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 23;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::activeMessagesChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 24;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::unreadMsgCountChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 25;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::allMessagesChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 26;
                return;
            }
        }
        {
            using _q_method_type = void (VehicleController::*)();
            if (_q_method_type _q_method = &VehicleController::msgLedActiveChanged; *reinterpret_cast<_q_method_type *>(_a[1]) == _q_method) {
                *result = 27;
                return;
            }
        }
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< double*>(_v) = _t->tachoAngle(); break;
        case 1: *reinterpret_cast< double*>(_v) = _t->speedAngle(); break;
        case 2: *reinterpret_cast< double*>(_v) = _t->tachoValue(); break;
        case 3: *reinterpret_cast< double*>(_v) = _t->speedValue(); break;
        case 4: *reinterpret_cast< bool*>(_v) = _t->leftTurnActive(); break;
        case 5: *reinterpret_cast< bool*>(_v) = _t->rightTurnActive(); break;
        case 6: *reinterpret_cast< bool*>(_v) = _t->hazardActive(); break;
        case 7: *reinterpret_cast< bool*>(_v) = _t->hiBeamActive(); break;
        case 8: *reinterpret_cast< bool*>(_v) = _t->lowBeamActive(); break;
        case 9: *reinterpret_cast< bool*>(_v) = _t->fogLightActive(); break;
        case 10: *reinterpret_cast< bool*>(_v) = _t->oilActive(); break;
        case 11: *reinterpret_cast< bool*>(_v) = _t->batteryActive(); break;
        case 12: *reinterpret_cast< int*>(_v) = _t->driveMode(); break;
        case 13: *reinterpret_cast< bool*>(_v) = _t->callPopupVisible(); break;
        case 14: *reinterpret_cast< QString*>(_v) = _t->callerName(); break;
        case 15: *reinterpret_cast< QString*>(_v) = _t->callerNumber(); break;
        case 16: *reinterpret_cast< int*>(_v) = _t->callCountdown(); break;
        case 17: *reinterpret_cast< int*>(_v) = _t->missedCallCount(); break;
        case 18: *reinterpret_cast< QVariantList*>(_v) = _t->missedCallList(); break;
        case 19: *reinterpret_cast< QVariantList*>(_v) = _t->callHistoryList(); break;
        case 20: *reinterpret_cast< QVariantList*>(_v) = _t->contactList(); break;
        case 21: *reinterpret_cast< bool*>(_v) = _t->callLedActive(); break;
        case 22: *reinterpret_cast< bool*>(_v) = _t->callActive(); break;
        case 23: *reinterpret_cast< int*>(_v) = _t->callDuration(); break;
        case 24: *reinterpret_cast< QVariantList*>(_v) = _t->activeMessages(); break;
        case 25: *reinterpret_cast< int*>(_v) = _t->unreadMsgCount(); break;
        case 26: *reinterpret_cast< QVariantList*>(_v) = _t->allMessages(); break;
        case 27: *reinterpret_cast< bool*>(_v) = _t->msgLedActive(); break;
        default: break;
        }
    }
}

const QMetaObject *VehicleController::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *VehicleController::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_ZN17VehicleControllerE.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int VehicleController::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 59)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 59;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 59)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 59;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 28;
    }
    return _id;
}

// SIGNAL 0
void VehicleController::tachoAngleChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void VehicleController::speedAngleChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void VehicleController::tachoValueChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void VehicleController::speedValueChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void VehicleController::leftTurnActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void VehicleController::rightTurnActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void VehicleController::hazardActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void VehicleController::hiBeamActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void VehicleController::lowBeamActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}

// SIGNAL 9
void VehicleController::fogLightActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}

// SIGNAL 10
void VehicleController::oilActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 10, nullptr);
}

// SIGNAL 11
void VehicleController::batteryActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 11, nullptr);
}

// SIGNAL 12
void VehicleController::driveModeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 12, nullptr);
}

// SIGNAL 13
void VehicleController::callPopupVisibleChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 13, nullptr);
}

// SIGNAL 14
void VehicleController::callerNameChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 14, nullptr);
}

// SIGNAL 15
void VehicleController::callerNumberChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 15, nullptr);
}

// SIGNAL 16
void VehicleController::callCountdownChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 16, nullptr);
}

// SIGNAL 17
void VehicleController::missedCallCountChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 17, nullptr);
}

// SIGNAL 18
void VehicleController::missedCallListChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 18, nullptr);
}

// SIGNAL 19
void VehicleController::callHistoryListChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 19, nullptr);
}

// SIGNAL 20
void VehicleController::contactListChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 20, nullptr);
}

// SIGNAL 21
void VehicleController::callLedActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 21, nullptr);
}

// SIGNAL 22
void VehicleController::callActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 22, nullptr);
}

// SIGNAL 23
void VehicleController::callDurationChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 23, nullptr);
}

// SIGNAL 24
void VehicleController::activeMessagesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 24, nullptr);
}

// SIGNAL 25
void VehicleController::unreadMsgCountChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 25, nullptr);
}

// SIGNAL 26
void VehicleController::allMessagesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 26, nullptr);
}

// SIGNAL 27
void VehicleController::msgLedActiveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 27, nullptr);
}
QT_WARNING_POP
