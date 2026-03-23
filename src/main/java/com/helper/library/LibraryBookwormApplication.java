package com.helper.library;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import java.awt.*;
import java.net.URI;

@SpringBootApplication
public class LibraryBookwormApplication {

	public static void main(String[] args) {
		SpringApplication.run(LibraryBookwormApplication.class, args);
		setupSystemTray();
		openBrowser();
	}

	private static void openBrowser() {
		try {
			Desktop.getDesktop().browse(new URI("http://localhost:8080"));
		} catch (Exception ignored) {}
	}

	private static void setupSystemTray() {
		if (!SystemTray.isSupported()) return;
		try {
			Image icon = Toolkit.getDefaultToolkit()
					.createImage(LibraryBookwormApplication.class.getResource("/static/bookworm.png"));

			PopupMenu popup = new PopupMenu();
			MenuItem exitItem = new MenuItem("종료");
			exitItem.addActionListener(e -> System.exit(0));
			popup.add(exitItem);

			TrayIcon trayIcon = new TrayIcon(icon, "도서관 책벌레", popup);
			trayIcon.setImageAutoSize(true);
			SystemTray.getSystemTray().add(trayIcon);
			trayIcon.displayMessage("도서관 책벌레 실행 중", "브라우저 창을 닫으면 자동으로 종료됩니다.", TrayIcon.MessageType.INFO);
		} catch (Exception ignored) {}
	}

}
