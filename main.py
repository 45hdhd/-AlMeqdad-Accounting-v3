"""Entry point for Al-Meqdad Advertising Accounting System (Windows 10/11)."""

from __future__ import annotations

import sys

from PySide6.QtCore import Qt
from PySide6.QtWidgets import QApplication

from app.database.db_manager import DatabaseManager
from app.database.seed_data import load_demo_data
from app.services.accounting_service import AccountingService
from app.ui.login_dialog import LoginDialog
from app.ui.main_window import MainWindow
from app.ui.theme import NAVY_GOLD_QSS


def main() -> int:
    app = QApplication(sys.argv)
    app.setLayoutDirection(Qt.RightToLeft)
    app.setStyleSheet(NAVY_GOLD_QSS)

    db = DatabaseManager()
    if "--demo" in sys.argv:
        load_demo_data(db)

    svc = AccountingService(db)
    login = LoginDialog(svc)
    if login.exec() != LoginDialog.Accepted or not login.user:
        return 0

    win = MainWindow(db, svc, login.user)
    win.show()
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
