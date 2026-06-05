/****************************************************************************
** Meta object code from reading C++ file 'esp32manager.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.11.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../header/esp32manager.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'esp32manager.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.11.1. It"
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
struct qt_meta_tag_ZN12Esp32ManagerE_t {};
} // unnamed namespace

template <> constexpr inline auto Esp32Manager::qt_create_metaobjectdata<qt_meta_tag_ZN12Esp32ManagerE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "Esp32Manager",
        "speedAngleChanged",
        "",
        "tachoAngleChanged",
        "isLeftSignalOnChanged",
        "isRightSignalOnChanged",
        "isDenCosOnChanged",
        "isDenPhaOnChanged",
        "isDenSmOnChanged",
        "checkSerialData",
        "sendCommand",
        "cmd",
        "speedAngle",
        "tachoAngle",
        "isLeftSignalOn",
        "isRightSignalOn",
        "isDenCosOn",
        "isDenPhaOn",
        "isDenSmOn"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'speedAngleChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'tachoAngleChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'isLeftSignalOnChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'isRightSignalOnChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'isDenCosOnChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'isDenPhaOnChanged'
        QtMocHelpers::SignalData<void()>(7, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'isDenSmOnChanged'
        QtMocHelpers::SignalData<void()>(8, 2, QMC::AccessPublic, QMetaType::Void),
        // Slot 'checkSerialData'
        QtMocHelpers::SlotData<void()>(9, 2, QMC::AccessPrivate, QMetaType::Void),
        // Method 'sendCommand'
        QtMocHelpers::MethodData<void(const QString &)>(10, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 11 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'speedAngle'
        QtMocHelpers::PropertyData<int>(12, QMetaType::Int, QMC::DefaultPropertyFlags, 0),
        // property 'tachoAngle'
        QtMocHelpers::PropertyData<int>(13, QMetaType::Int, QMC::DefaultPropertyFlags, 1),
        // property 'isLeftSignalOn'
        QtMocHelpers::PropertyData<bool>(14, QMetaType::Bool, QMC::DefaultPropertyFlags, 2),
        // property 'isRightSignalOn'
        QtMocHelpers::PropertyData<bool>(15, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'isDenCosOn'
        QtMocHelpers::PropertyData<bool>(16, QMetaType::Bool, QMC::DefaultPropertyFlags, 4),
        // property 'isDenPhaOn'
        QtMocHelpers::PropertyData<bool>(17, QMetaType::Bool, QMC::DefaultPropertyFlags, 5),
        // property 'isDenSmOn'
        QtMocHelpers::PropertyData<bool>(18, QMetaType::Bool, QMC::DefaultPropertyFlags, 6),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<Esp32Manager, qt_meta_tag_ZN12Esp32ManagerE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject Esp32Manager::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN12Esp32ManagerE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN12Esp32ManagerE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN12Esp32ManagerE_t>.metaTypes,
    nullptr
} };

void Esp32Manager::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<Esp32Manager *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->speedAngleChanged(); break;
        case 1: _t->tachoAngleChanged(); break;
        case 2: _t->isLeftSignalOnChanged(); break;
        case 3: _t->isRightSignalOnChanged(); break;
        case 4: _t->isDenCosOnChanged(); break;
        case 5: _t->isDenPhaOnChanged(); break;
        case 6: _t->isDenSmOnChanged(); break;
        case 7: _t->checkSerialData(); break;
        case 8: _t->sendCommand((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::speedAngleChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::tachoAngleChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::isLeftSignalOnChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::isRightSignalOnChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::isDenCosOnChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::isDenPhaOnChanged, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (Esp32Manager::*)()>(_a, &Esp32Manager::isDenSmOnChanged, 6))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<int*>(_v) = _t->speedAngle(); break;
        case 1: *reinterpret_cast<int*>(_v) = _t->tachoAngle(); break;
        case 2: *reinterpret_cast<bool*>(_v) = _t->isLeftSignalOn(); break;
        case 3: *reinterpret_cast<bool*>(_v) = _t->isRightSignalOn(); break;
        case 4: *reinterpret_cast<bool*>(_v) = _t->isDenCosOn(); break;
        case 5: *reinterpret_cast<bool*>(_v) = _t->isDenPhaOn(); break;
        case 6: *reinterpret_cast<bool*>(_v) = _t->isDenSmOn(); break;
        default: break;
        }
    }
}

const QMetaObject *Esp32Manager::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *Esp32Manager::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN12Esp32ManagerE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int Esp32Manager::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 9)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 9;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 9)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 9;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 7;
    }
    return _id;
}

// SIGNAL 0
void Esp32Manager::speedAngleChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void Esp32Manager::tachoAngleChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void Esp32Manager::isLeftSignalOnChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void Esp32Manager::isRightSignalOnChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void Esp32Manager::isDenCosOnChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void Esp32Manager::isDenPhaOnChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void Esp32Manager::isDenSmOnChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}
QT_WARNING_POP
